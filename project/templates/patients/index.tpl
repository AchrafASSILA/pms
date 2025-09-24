{include file="layouts/header.tpl"}

<!-- Breadcrumb -->
<nav aria-label="breadcrumb" class="mt-3 mb-4">
  <ol class="breadcrumb bg-white shadow-sm px-3 py-2 rounded">
    <li class="breadcrumb-item">
      <a href="/" class="text-decoration-none">
        <i class="fa-solid fa-house me-1 text-primary"></i> Dashboard
      </a>
    </li>
    <li class="breadcrumb-item active text-secondary fw-bold" aria-current="page">
      <i class="fa-solid fa-users me-1 text-secondary"></i> Patients
    </li>
  </ol>
</nav>

<!-- Flash Messages -->
{if isset($flash)}
  {foreach $flash as $type => $message}
    <div class="alert alert-{$type} alert-dismissible fade show" role="alert">
      {$message}
      <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
  {/foreach}
{/if}
<!-- Table Card -->
<div class="card">
    <div class="card-header d-flex justify-content-between align-items-center">
        <h3 class="card-title">Patients List</h3>
        <a href="/patients/create" class="btn btn-primary btn-sm">+ Add Patient</a>
    </div>
    <div class="card-body">
        <table id="patientsTable" class="table table-bordered table-striped table-hover nowrap" style="width:100%">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Photo</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>DOB</th>
                    <th>Gender</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                {foreach $patients as $patient}
                    <tr>
                        <td>{$patient.id}</td>
                        <td>
                            {if $patient.photo}
                                <img src="/{$patient.photo}" alt="{$patient.first_name}" class="img-thumbnail" width="50">
                            {else}
                                <img src="https://t4.ftcdn.net/jpg/01/86/29/31/360_F_186293166_P4yk3uXQBDapbDFlR17ivpM6B1ux0fHG.jpg" alt="No Photo"
                                    class="img-thumbnail">
                            {/if}
                        </td>
                        <td>{$patient.first_name}</td>
                        <td>{$patient.last_name}</td>
                        <td>{$patient.dob}</td>
                     
                        <td>{$patient.gender}</td>
                        <td>
                            <a href="/patients/edit/{$patient.id}" class="btn btn-sm btn-warning"><i
                                    class="fa-solid fa-pen"></i></a>
                            <a href="/patients/delete/{$patient.id}" class="btn btn-sm btn-danger"
                                onclick="return confirm('Delete this patient?')"><i class="fa-solid fa-trash"></i></a>
                        </td>
                    </tr>
                {/foreach}
            </tbody>
        </table>

    </div>
</div>

{include file="layouts/footer.tpl"}