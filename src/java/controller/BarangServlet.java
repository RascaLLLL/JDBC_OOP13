
package controller;

import db.JDBC;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BarangServlet")
public class BarangServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        String namaBarang =
                request.getParameter("nama_barang");

        String kategori =
                request.getParameter("kategori");

        BigDecimal harga;
        int stok;

        // Validasi input
        try {

            if (namaBarang == null || kategori == null) {
                throw new IllegalArgumentException();
            }

            namaBarang = namaBarang.trim();
            kategori = kategori.trim();

            if (namaBarang.isEmpty() || kategori.isEmpty()
                    || namaBarang.length() > 100
                    || kategori.length() > 100) {

                throw new IllegalArgumentException();
            }

            harga = new BigDecimal(
                    request.getParameter("harga"));

            stok = Integer.parseInt(
                    request.getParameter("stok"));

            if (harga.signum() < 0
                    || harga.scale() > 2
                    || harga.compareTo(
                        new BigDecimal("9999999999.99")) > 0
                    || stok < 0) {

                throw new IllegalArgumentException();
            }

        } catch (IllegalArgumentException
                | NullPointerException e) {

            response.sendError(
                    400, "Data barang tidak valid.");

            return;
        }

        // Proses tambah dan edit barang
        try (Connection conn = JDBC.getConnection()) {

            if ("add".equals(action)) {

                String sql =
                        "INSERT INTO barang "
                        + "(nama_barang, kategori, harga, stok) "
                        + "VALUES (?, ?, ?, ?)";

                try (PreparedStatement ps =
                        conn.prepareStatement(sql)) {

                    ps.setString(1, namaBarang);
                    ps.setString(2, kategori);
                    ps.setBigDecimal(3, harga);
                    ps.setInt(4, stok);

                    ps.executeUpdate();
                }

                response.sendRedirect(
                        request.getContextPath()
                        + "/product/view.jsp?status=added");

            } else if ("edit".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("id"));

                if (id <= 0) {
                    response.sendError(400, "ID tidak valid.");
                    return;
                }

                String sql =
                        "UPDATE barang SET "
                        + "nama_barang = ?, "
                        + "kategori = ?, "
                        + "harga = ?, "
                        + "stok = ? "
                        + "WHERE id = ?";

                try (PreparedStatement ps =
                        conn.prepareStatement(sql)) {

                    ps.setString(1, namaBarang);
                    ps.setString(2, kategori);
                    ps.setBigDecimal(3, harga);
                    ps.setInt(4, stok);
                    ps.setInt(5, id);

                    int hasil = ps.executeUpdate();

                    if (hasil == 0) {
                        response.sendError(
                                404,
                                "Barang tidak ditemukan.");
                        return;
                    }
                }

                response.sendRedirect(
                        request.getContextPath()
                        + "/product/view.jsp?status=updated");

            } else {

                response.sendError(
                        400, "Action tidak valid.");
            }

        } catch (NumberFormatException e) {

            response.sendError(
                    400, "ID barang tidak valid.");

        } catch (SQLException e) {

            throw new ServletException(
                    "Gagal memproses data barang.", e);
        }
    }
}
