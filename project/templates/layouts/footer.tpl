  </div> <!-- /.content-wrapper -->

  <!-- Footer -->
  <footer class="main-footer text-center">
    <strong>  Patient Management System</strong>
  </footer>
</div>

<!-- Scripts -->
<script src="assets/adminlte/plugins/jquery/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="assets/adminlte/js/adminlte.min.js"></script>
<script>
$(document).ready(function() {
    $('#patientsTable').DataTable({
        dom: 'Bfrtip',
        buttons: [
            {
                extend: 'excelHtml5',
                text: '<i class="fa-solid fa-file-excel me-1"></i> Excel',
                className: 'btn btn-success btn-sm me-1 custom-btn-excel'
            },
            {
                extend: 'pdfHtml5',
                text: '<i class="fa-solid fa-file-pdf me-1"></i> PDF',
                className: 'btn btn-danger btn-sm me-1 custom-btn-pdf',
                orientation: 'portrait',
                pageSize: 'A4',
                exportOptions: {
                    columns: ':not(:last-child)'
                }
            },
            {
                extend: 'print',
                text: '<i class="fa-solid fa-print me-1"></i> Print',
                className: 'btn btn-primary btn-sm me-1 custom-btn-print'
            }
        ],
        responsive: true
    });
});
</script>



</body>

</html>

<style>
.skip-links {
  display: none !important;
}
/* Excel button */
.custom-btn-excel {
    background: linear-gradient(45deg, #28a745, #218838) !important;
    border: none !important;
    color: #fff !important;
    font-weight: 500 !important;
}

.custom-btn-excel:hover {
    background: linear-gradient(45deg, #218838, #28a745) !important;
    color: #fff !important;
}

/* PDF button */
.custom-btn-pdf {
    background: linear-gradient(45deg, #dc3545, #c82333) !important;
    border: none !important;
    color: #fff !important;
    font-weight: 500 !important;
}

.custom-btn-pdf:hover {
    background: linear-gradient(45deg, #c82333, #dc3545) !important;
    color: #fff !important;
}

/* Print button */
.custom-btn-print {
    background: linear-gradient(45deg, #007bff, #0056b3) !important;
    border: none !important;
    color: #fff !important;
    font-weight: 500 !important;
}

.custom-btn-print:hover {
    background: linear-gradient(45deg, #0056b3, #007bff) !important;
    color: #fff !important;
}

</style>