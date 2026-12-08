<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="java.math.BigDecimal"%>
<%@page import="db.JDBC"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    int id;

    try {
        id = Integer.parseInt(request.getParameter("id"));
        if (id <= 0) throw new NumberFormatException();
    } catch (Exception e) {
        response.sendRedirect("view.jsp");
        return;
    }

    String namaBarang = "";
    String kategori = "";
    BigDecimal harga = BigDecimal.ZERO;
    int stok = 0;

    try (
        Connection conn = JDBC.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM barang WHERE id = ?")
    ) {
        ps.setInt(1, id);
        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                namaBarang = rs.getString("nama_barang");
                kategori = rs.getString("kategori");
                harga = rs.getBigDecimal("harga");
                stok = rs.getInt("stok");
            } else {
                response.sendRedirect("view.jsp");
                return;
            }
        }
    } catch (SQLException e) {
        application.log("Gagal mengambil data barang", e);
        response.sendError(500, "Gagal mengambil data barang.");
        return;
    }
%>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Barang</title>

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

        .btn-update{
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 12px;
            padding: 11px 18px;
        }

        .btn-update:hover{
            color: white;
            box-shadow: 0 10px 20px rgba(217,119,6,0.2);
        }

        .btn-cancel{
            border-radius: 12px;
            padding: 11px 18px;
            font-weight: 600;
        }

        .readonly-box{
            background: #f1f5f9;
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
                    <h2 class="title mb-2">Edit Barang</h2>
                    <p class="subtitle mb-4">Perbarui data barang yang dipilih.</p>

                    <form action="<%= request.getContextPath() %>/BarangServlet" method="POST">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="id" value="<%= id %>">

                        <div class="mb-3">
                            <label class="form-label">ID Barang</label>
                            <input type="text" class="form-control readonly-box" value="<%= id %>" readonly>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Nama Barang</label>
                            <input type="text" name="nama_barang" class="form-control"
                                   value="<%= escapeHtml(namaBarang) %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Kategori</label>
                            <input type="text" name="kategori" class="form-control"
                                   value="<%= escapeHtml(kategori) %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Harga</label>
                            <input type="number" name="harga" class="form-control"
                                   value="<%= harga.toPlainString() %>" min="0" step="0.01" required>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Stok</label>
                            <input type="number" name="stok" class="form-control"
                                   value="<%= stok %>" min="0" required>
                        </div>

                        <div class="d-flex gap-2 flex-wrap">
                            <button type="submit" class="btn btn-update">Update Barang</button>
                            <a href="view.jsp" class="btn btn-outline-secondary btn-cancel">Batal</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

</body>
</html>