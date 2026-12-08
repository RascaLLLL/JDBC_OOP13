<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventory Barang</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background: linear-gradient(135deg, #f8fafc, #eef4ff);
            min-height: 100vh;
            font-family: 'Segoe UI', sans-serif;
        }

        .navbar-custom{
            background: rgba(255,255,255,0.85);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.06);
        }

        .brand-text{
            font-weight: 700;
            color: #0f172a !important;
            letter-spacing: 0.4px;
        }

        .hero-card{
            background: #ffffff;
            border: none;
            border-radius: 28px;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
            padding: 48px 32px;
        }

        .badge-soft{
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            padding: 10px 16px;
            border-radius: 999px;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .hero-title{
            font-size: 2.5rem;
            font-weight: 800;
            color: #0f172a;
        }

        .hero-desc{
            color: #64748b;
            font-size: 1.05rem;
            max-width: 650px;
            margin: 0 auto;
        }

        .btn-main{
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none;
            color: white;
            font-weight: 600;
            padding: 14px 28px;
            border-radius: 14px;
            transition: 0.2s ease;
            text-decoration: none;
            display: inline-block;
        }

        .btn-main:hover{
            transform: translateY(-2px);
            color: white;
            box-shadow: 0 12px 24px rgba(37, 99, 235, 0.25);
        }

        .mini-card{
            background: #ffffff;
            border-radius: 20px;
            padding: 20px;
            box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
            height: 100%;
        }

        .mini-card h5{
            font-weight: 700;
            color: #0f172a;
        }

        .mini-card p{
            color: #64748b;
            margin-bottom: 0;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-custom py-3">
        <div class="container">
            <a class="navbar-brand brand-text" href="index.jsp">Inventory Barang</a>
            <span class="text-secondary fw-semibold">TP Modul 13</span>
        </div>
    </nav>

    <div class="container py-5">
        <div class="hero-card text-center">
            <div class="badge-soft mb-3">Java Servlet & JDBC</div>
            <h1 class="hero-title mb-3">Sistem Pengelolaan Barang</h1>
            <p class="hero-desc mb-4">
                Kelola data barang dengan tampilan sederhana, modern, dan mudah digunakan.
                Cocok untuk tugas praktikum Java Web dengan JSP, Servlet, dan MySQL.
            </p>

            <a href="product/view.jsp" class="btn-main">Masuk ke Daftar Barang</a>
        </div>

        <div class="row g-4 mt-4">
            <div class="col-md-4">
                <div class="mini-card">
                    <h5>View Data</h5>
                    <p>Menampilkan seluruh barang yang tersimpan di database.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="mini-card">
                    <h5>Add Barang</h5>
                    <p>Tambah data barang baru dengan form input yang rapi.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="mini-card">
                    <h5>Edit Barang</h5>
                    <p>Ubah data barang dengan proses yang cepat dan jelas.</p>
                </div>
            </div>
        </div>
    </div>

</body>
</html>