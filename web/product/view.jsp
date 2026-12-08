<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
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

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Barang</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background: #f8fafc;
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

        .page-title{
            font-weight: 800;
            color: #0f172a;
        }

        .page-subtitle{
            color: #64748b;
        }

        .content-card{
            background: #ffffff;
            border: none;
            border-radius: 24px;
            box-shadow: 0 18px 45px rgba(15, 23, 42, 0.08);
            overflow: hidden;
        }

        .btn-main{
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 12px;
            padding: 10px 18px;
            text-decoration: none;
        }

        .btn-main:hover{
            color: white;
            box-shadow: 0 10px 20px rgba(37,99,235,0.2);
        }

        .btn-edit{
            background: #f8fafc;
            border: 1px solid #cbd5e1;
            color: #0f172a;
            font-weight: 600;
            border-radius: 10px;
            padding: 6px 14px;
            text-decoration: none;
        }

        .btn-edit:hover{
            background: #e2e8f0;
            color: #0f172a;
        }

        .table thead th{
            background: #eff6ff;
            color: #1e3a8a;
            font-weight: 700;
            border-bottom: none;
        }

        .table td, .table th{
            vertical-align: middle;
            padding: 16px 14px;
        }

        .price-badge{
            background: #dcfce7;
            color: #166534;
            padding: 6px 12px;
            border-radius: 999px;
            font-weight: 700;
            font-size: 0.9rem;
        }

        .stock-badge{
            background: #ede9fe;
            color: #5b21b6;
            padding: 6px 12px;
            border-radius: 999px;
            font-weight: 700;
            font-size: 0.9rem;
        }

        .footer-btn{
            border-radius: 12px;
            padding: 10px 18px;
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

        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3 mb-4">
            <div>
                <h2 class="page-title mb-1">Daftar Barang</h2>
                <p class="page-subtitle mb-0">Lihat, tambah, dan edit data barang dengan mudah.</p>
            </div>

            <a href="add.jsp" class="btn-main">+ Tambah Barang</a>
        </div>

        <% if ("added".equals(request.getParameter("status"))) { %>
            <div class="alert alert-success rounded-4 shadow-sm">Barang berhasil ditambahkan.</div>
        <% } else if ("updated".equals(request.getParameter("status"))) { %>
            <div class="alert alert-success rounded-4 shadow-sm">Barang berhasil diperbarui.</div>
        <% } %>

        <div class="content-card">
            <div class="table-responsive p-3">
                <table class="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nama Barang</th>
                            <th>Kategori</th>
                            <th>Harga</th>
                            <th>Stok</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        String sql = "SELECT * FROM barang ORDER BY id ASC";

                        try (
                            Connection conn = JDBC.getConnection();
                            PreparedStatement ps = conn.prepareStatement(sql);
                            ResultSet rs = ps.executeQuery()
                        ) {
                            boolean adaData = false;

                            while (rs.next()) {
                                adaData = true;
                    %>
                        <tr>
                            <td><strong><%= rs.getInt("id") %></strong></td>
                            <td><%= escapeHtml(rs.getString("nama_barang")) %></td>
                            <td><%= escapeHtml(rs.getString("kategori")) %></td>
                            <td>
                                <span class="price-badge">
                                    Rp <%= String.format(new java.util.Locale("id", "ID"), "%,.0f", rs.getBigDecimal("harga")) %>
                                </span>
                            </td>
                            <td>
                                <span class="stock-badge"><%= rs.getInt("stok") %> unit</span>
                            </td>
                            <td class="text-center">
                                <a href="edit.jsp?id=<%= rs.getInt("id") %>" class="btn-edit">Edit</a>
                            </td>
                        </tr>
                    <%
                            }

                            if (!adaData) {
                    %>
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">
                                Belum ada data barang.
                            </td>
                        </tr>
                    <%
                            }
                        } catch (SQLException e) {
                            application.log("Gagal membaca data barang", e);
                    %>
                        <tr>
                            <td colspan="6" class="text-center text-danger py-4">
                                Gagal mengambil data dari database.
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <a href="../index.jsp" class="btn btn-outline-secondary footer-btn mt-4">
            ← Kembali ke Beranda
        </a>
    </div>

</body>
</html>