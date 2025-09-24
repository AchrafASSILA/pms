<?php


require_once __DIR__ . '/../models/Patient.php';
require_once __DIR__ . '/../helpers/Loggable.php';
class DashboardController
{
    use Loggable;
    private $smarty;

    public function __construct($smarty)
    {
        $this->smarty = $smarty;
    }

    public function index()
    {
        try {
            $totalPatients  = Patient::count();
            $malePatients   = Patient::where('gender', 'Male')->count();
            $femalePatients = Patient::where('gender', 'Female')->count();

            $stats = [
                'total'  => $totalPatients,
                'male'   => $malePatients,
                'female' => $femalePatients
            ];

            $this->smarty->assign('stats', $stats);
            $this->smarty->display('dashboard.tpl');

        } catch (\Exception $e) {
            $this->logError($e);
        }
    }
}
