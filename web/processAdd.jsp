<%@ page import="java.sql.*, com.tokoku.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Ambil parameter dari form
    String nama = request.getParameter("nama");
    String hargaStr = request.getParameter("harga");
    
    Connection conn = null;
    PreparedStatement pstmt = null;
    String message = "";
    String messageType = "";
    
    try {
        // Validasi input
        if (nama == null || nama.trim().isEmpty() || hargaStr == null || hargaStr.trim().isEmpty()) {
            message = "Nama dan harga produk harus diisi!";
            messageType = "error";
        } else {
            int harga = Integer.parseInt(hargaStr);
            
            // Dapatkan koneksi database
            conn = DBConnection.getConnection();
            
            // Buat query insert
            String sql = "INSERT INTO produk (nama, harga) VALUES (?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, nama);
            pstmt.setInt(2, harga);
            
            // Eksekusi query
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                message = "Produk berhasil ditambahkan!";
                messageType = "success";
            } else {
                message = "Gagal menambahkan produk!";
                messageType = "error";
            }
        }
    } catch (NumberFormatException e) {
        message = "Harga harus berupa angka!";
        messageType = "error";
    } catch (SQLException e) {
        message = "Error database: " + e.getMessage();
        messageType = "error";
        e.printStackTrace();
    } catch (Exception e) {
        message = "Error: " + e.getMessage();
        messageType = "error";
        e.printStackTrace();
    } finally {
        // Tutup resources
        try {
            if (pstmt != null) pstmt.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        // Redirect kembali ke form dengan pesan
        response.sendRedirect("add.jsp?message=" + 
            java.net.URLEncoder.encode(message, "UTF-8") + 
            "&messageType=" + messageType);
    }
%>