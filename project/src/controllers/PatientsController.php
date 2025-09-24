<?php

require_once __DIR__ . '/../helpers/Loggable.php';
require_once __DIR__ . '/../helpers/Flash.php';
require_once __DIR__ . '/../models/Patient.php';

use Respect\Validation\Validator as v;

class PatientsController
{
    use Loggable, Flash;

    private $smarty;
    //injecting the smarty instance (dependency injection)
    public function __construct($smarty)
    {
        $this->smarty = $smarty;
    }

    // List all patients
    public function index()
    {
        try {
            $patients = Patient::orderBy('id', 'desc')->get()->toArray();

            $this->smarty->assign('flash', $this->getAllFlash());
            $this->smarty->assign('patients', $patients);
            $this->smarty->display('patients/index.tpl');
        } catch (\Exception $e) {
            $this->logError($e);
        }
    }

    // Create new patient
    public function create()
    {
        try {
            $errors = [];
            $old = [];

            if ($_SERVER['REQUEST_METHOD'] === 'POST') {
                $firstName = trim($_POST['first_name'] ?? '');
                $lastName  = trim($_POST['last_name'] ?? '');
                $dob       = $_POST['dob'] ?? '';
                $gender    = $_POST['gender'] ?? '';

                $old = compact('firstName', 'lastName', 'dob', 'gender');

                // Validate fields
                try { v::stringType()->notEmpty()->length(1,50)->setName('First Name')->assert($firstName); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['first_name'] = $ex->getFullMessage(); }

                try { v::stringType()->notEmpty()->length(1,50)->setName('Last Name')->assert($lastName); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['last_name'] = $ex->getFullMessage(); }

                try { v::date('Y-m-d')->setName('Date of Birth')->assert($dob); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['dob'] = $ex->getFullMessage(); }

                try { v::in(['Male','Female'])->setName('Gender')->assert($gender); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['gender'] = $ex->getFullMessage(); }

                // Photo upload
                $photoPath = null;
                $uploadDir = __DIR__ . '/../../public/uploads/';
                if (!file_exists($uploadDir)) mkdir($uploadDir, 0755, true);

                if (isset($_FILES['photo']) && $_FILES['photo']['error'] === 0) {
                    $allowedTypes = ['image/jpeg','image/png','image/gif'];
                    if (!in_array($_FILES['photo']['type'], $allowedTypes)) {
                        $errors['photo'] = "Photo must be JPEG, PNG, or GIF.";
                    } elseif ($_FILES['photo']['size'] > 2*1024*1024) {
                        $errors['photo'] = "Photo must be smaller than 2MB.";
                    } else {
                        $ext = pathinfo($_FILES['photo']['name'], PATHINFO_EXTENSION);
                        $filename = uniqid() . '.' . $ext;
                        $targetFile = $uploadDir . $filename;
                        if (move_uploaded_file($_FILES['photo']['tmp_name'], $targetFile)) {
                            $photoPath = 'uploads/' . $filename;
                        }
                    }
                }

                if (empty($errors)) {
                    Patient::create([
                        'first_name' => $firstName,
                        'last_name'  => $lastName,
                        'dob'        => $dob,
                        'gender'     => $gender,
                        'photo'      => $photoPath
                    ]);

                    $this->setFlash('success', 'Patient created successfully!');
                    header("Location: /patients");
                    exit;
                }

                $this->smarty->assign('errors', $errors);
                $this->smarty->assign('old', $old);
            }

            $this->smarty->assign('flash', $this->getAllFlash());
            $this->smarty->display('patients/create.tpl');

        } catch (\Exception $e) {
            $this->logError($e);
        }
    }

    // Edit patient
    public function edit($id)
    {
        try {
            $patient = Patient::find($id);
            if (!$patient) {
                $this->setFlash('error', 'Patient not found.');
                header("Location: /patients");
                exit;
            }

            $errors = [];
            $old = [];

            if ($_SERVER['REQUEST_METHOD'] === 'POST') {
                $firstName = trim($_POST['first_name'] ?? '');
                $lastName  = trim($_POST['last_name'] ?? '');
                $dob       = $_POST['dob'] ?? '';
                $gender    = $_POST['gender'] ?? '';

                $old = compact('firstName','lastName','dob','gender');

                // Validation
                try { v::stringType()->notEmpty()->length(1,50)->setName('First Name')->assert($firstName); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['first_name'] = $ex->getFullMessage(); }

                try { v::stringType()->notEmpty()->length(1,50)->setName('Last Name')->assert($lastName); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['last_name'] = $ex->getFullMessage(); }

                try { v::date('Y-m-d')->setName('Date of Birth')->assert($dob); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['dob'] = $ex->getFullMessage(); }

                try { v::in(['Male','Female'])->setName('Gender')->assert($gender); } 
                catch (\Respect\Validation\Exceptions\ValidationException $ex) { $errors['gender'] = $ex->getFullMessage(); }

                // Photo upload
                $photoPath = $patient->photo;
                $uploadDir = __DIR__ . '/../../public/uploads/';
                if (!file_exists($uploadDir)) mkdir($uploadDir, 0755, true);

                if (isset($_FILES['photo']) && $_FILES['photo']['error'] === 0) {
                    $allowedTypes = ['image/jpeg','image/png','image/gif'];
                    if (!in_array($_FILES['photo']['type'], $allowedTypes)) {
                        $errors['photo'] = "Photo must be JPEG, PNG, or GIF.";
                    } elseif ($_FILES['photo']['size'] > 2*1024*1024) {
                        $errors['photo'] = "Photo must be smaller than 2MB.";
                    } else {
                        $ext = pathinfo($_FILES['photo']['name'], PATHINFO_EXTENSION);
                        $filename = uniqid() . '.' . $ext;
                        $targetFile = $uploadDir . $filename;
                        if (move_uploaded_file($_FILES['photo']['tmp_name'], $targetFile)) {
                            if (!empty($patient->photo) && file_exists(__DIR__ . '/../../public/' . $patient->photo)) {
                                unlink(__DIR__ . '/../../public/' . $patient->photo);
                            }
                            $photoPath = 'uploads/' . $filename;
                        }
                    }
                }

                if (empty($errors)) {
                    $patient->update([
                        'first_name' => $firstName,
                        'last_name'  => $lastName,
                        'dob'        => $dob,
                        'gender'     => $gender,
                        'photo'      => $photoPath
                    ]);

                    $this->setFlash('success', 'Patient updated successfully!');
                    header("Location: /patients");
                    exit;
                }

                $this->smarty->assign('errors', $errors);
                $this->smarty->assign('old', $old);
            }

            $this->smarty->assign('flash', $this->getAllFlash());
            $this->smarty->assign('patient', $patient->toArray());
            $this->smarty->display('patients/edit.tpl');

        } catch (\Exception $e) {
            $this->logError($e);
        }
    }

    // Delete patient
    public function delete($id)
    {
        try {
            $patient = Patient::find($id);
            if (!$patient) {
                $this->setFlash('error', 'Patient not found.');
                header("Location: /patients");
                exit;
            }

            // Remove photo
            if (!empty($patient->photo) && file_exists(__DIR__ . '/../../public/' . $patient->photo)) {
                unlink(__DIR__ . '/../../public/' . $patient->photo);
            }

            $patient->delete();

            $this->setFlash('success', 'Patient deleted successfully!');
            header("Location: /patients");
            exit;

        } catch (\Exception $e) {
            $this->logError($e);
        }
    }
}
