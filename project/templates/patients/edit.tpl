{include file="layouts/header.tpl"}

<!-- Breadcrumb -->
<nav aria-label="breadcrumb" class="mt-3 mb-4">
  <ol class="breadcrumb bg-white shadow-sm px-3 py-2 rounded">
    <li class="breadcrumb-item">
      <a href="/" class="text-decoration-none text-success">
        <i class="fa-solid fa-house me-1 text-success"></i> Dashboard
      </a>
    </li>
    <li class="breadcrumb-item">
      <a href="/patients" class="text-decoration-none text-success">
         <i class="fa-solid fa-users me-1 text-success"></i> Patients
      </a>
    </li>
    <li class="breadcrumb-item active text-secondary fw-bold" aria-current="page">
     Edit {$patient.first_name} {$patient.last_name}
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

<div class="card">
  <div class="card-header">
    <h3 class="card-title">Edit Patient</h3>
  </div>
  <div class="card-body">
    <form action="" method="POST" enctype="multipart/form-data">
      <div class="mb-3">
        <label>First Name</label>
        <input type="text" name="first_name" class="form-control" 
               value="{$old.first_name|default:$patient.first_name}">
        {if isset($errors.first_name)}
          <small class="text-danger">{$errors.first_name}</small>
        {/if}
      </div>

      <div class="mb-3">
        <label>Last Name</label>
        <input type="text" name="last_name" class="form-control" 
               value="{$old.last_name|default:$patient.last_name}">
        {if isset($errors.last_name)}
          <small class="text-danger">{$errors.last_name}</small>
        {/if}
      </div>

      <div class="mb-3">
        <label>Date of Birth</label>
        <input type="date" name="dob" class="form-control" 
               value="{$old.dob|default:$patient.dob}">
        {if isset($errors.dob)}
          <small class="text-danger">{$errors.dob}</small>
        {/if}
      </div>

      <div class="mb-3">
        <label>Gender</label>
        <select name="gender" class="form-control">
          <option value="">Select</option>
          <option value="Male" {if ($old.gender|default:$patient.gender) == 'Male'}selected{/if}>Male</option>
          <option value="Female" {if ($old.gender|default:$patient.gender) == 'Female'}selected{/if}>Female</option>
        </select>
        {if isset($errors.gender)}
          <small class="text-danger">{$errors.gender}</small>
        {/if}
      </div>

      <div class="mb-3">
        <label>Photo</label>
        {if $patient.photo}
          <img src="{$patient.photo}" alt="Patient Photo" width="80" class="mb-2"/>
        {/if}
        <input type="file" name="photo" class="form-control">
        {if isset($errors.photo)}
          <small class="text-danger">{$errors.photo}</small>
        {/if}
      </div>

      <button type="submit" class="btn btn-success">Update</button>
    </form>
  </div>
</div>

{include file="layouts/footer.tpl"}
