<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tambah Barang</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background: linear-gradient(135deg, #f8fafc, #eef4ff);
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
        }

        .navbar-custom{
            background: #ffffff;
            box-shadow: 0 8px 24px rgba(0,0,0,0.06);
        }

        .brand-text{
            font-weight: 700;
            color: #0f172a !important;
        }

        .form-card{
            background: #ffffff;
            border: none;
            border-radius: 24px;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
        }

        .title{
            font-weight: 800;
            color: #0f172a;
        }

        .subtitle{
            color: #64748b;
        }

        .form-label{
            font-weight: 600;
            color: #334155;
        }

        .form-control{
            border-radius: 14px;
            padding: 12px 14px;
            border: 1px solid #cbd5e1;
            box-shadow: none;
        }

        .form-control:focus{
            border-color: #60a5fa;
            box-shadow: 0 0 0 0.2rem rgba(96,165,250,0.15);
        }

        .btn-save{
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 12px;
            padding: 11px 18px;
        }

        .btn-save:hover{
            color: white;
            box-shadow: 0 10px 20px rgba(37,99,235,0.2);
        }

        .btn-cancel{
            border-radius: 12px;
            padding: 11px 18px;
            font-weight: 600;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-custom py-3">
        <div class="container">
            <a class="navbar-brand brand-text" href="../index.jsp">Inventory Barang</a>
        </div>
    </nav>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-7 col-md-9">
                <div class="form-card p-4 p-md-5">
                    <h2 class="title mb-2">Tambah Barang</h2>
                    <p class="subtitle mb-4">Isi data barang baru ke dalam sistem.</p>

                    <form action="<%= request.getContextPath() %>/BarangServlet" method="POST">
                        <input type="hidden" name="action" value="add">

                        <div class="mb-3">
                            <label class="form-label">Nama Barang</label>
                            <input type="text" name="nama_barang" class="form-control" placeholder="Contoh: Headset Gaming" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Kategori</label>
                            <input type="text" name="kategori" class="form-control" placeholder="Contoh: Elektronik" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Harga</label>
                            <input type="number" name="harga" class="form-control" placeholder="Contoh: 250000" min="0" step="0.01" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Stok</label>
                            <input type="number" name="stok" class="form-control" placeholder="Contoh: 10" min="0" required>
                        </div>

                        <div class="d-flex gap-2 flex-wrap">
                            <button type="submit" class="btn btn-save">Simpan Barang</button>
                            <a href="view.jsp" class="btn btn-outline-secondary btn-cancel">Batal</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

</body>
</html>