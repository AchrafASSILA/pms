{include file="layouts/header.tpl"}
<div class="container-fluid mt-4">
  <!-- Breadcrumb -->
  <nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb bg-white shadow-sm px-3 py-2 rounded text-success">
      <li class="breadcrumb-item active text-success"><i class="fa-solid fa-chart-line me-2 text-success"></i> Dashboard</li>
    </ol>
  </nav>

  <!-- Stats Cards -->
  <div class="row">
    <div class="col-md-4">
      <div class="card shadow-sm text-center">
        <div class="card-body">
          <i class="fa-solid fa-users fa-2x text-primary mb-2"></i>
          <h5 class="card-title">Total Patients</h5>
          <p class="card-text fs-4 fw-bold">{$stats.total}</p>
        </div>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card shadow-sm text-center">
        <div class="card-body">
          <i class="fa-solid fa-mars fa-2x text-info mb-2"></i>
          <h5 class="card-title">Male Patients</h5>
          <p class="card-text fs-4 fw-bold">{$stats.male}</p>
        </div>
      </div>
    </div>

    <div class="col-md-4">
      <div class="card shadow-sm text-center">
        <div class="card-body">
          <i class="fa-solid fa-venus fa-2x text-danger mb-2"></i>
          <h5 class="card-title">Female Patients</h5>
          <p class="card-text fs-4 fw-bold">{$stats.female}</p>
        </div>
      </div>
    </div>
  </div>
</div>

{include file="layouts/footer.tpl"}
