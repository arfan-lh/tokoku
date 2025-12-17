<%@ page import="java.sql.*" %>
<%@ page import="com.tokoku.util.DBConnection" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    // Ambil parameter id
    String idParam = request.getParameter("id");

    if (idParam == null) {
%>
        <h3>ID produk tidak ditemukan</h3>
        <a href="list.jsp">Kembali</a>
<%
        return;
    }

    int id = Integer.parseInt(idParam);

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    conn = DBConnection.getConnection();
    ps = conn.prepareStatement("SELECT * FROM produk WHERE id = ?");
    ps.setInt(1, id);
    rs = ps.executeQuery();

    if (!rs.next()) {
%>
        <h3>Data produk tidak ditemukan</h3>
        <a href="list.jsp">Kembali</a>
<%
        return;
    }

    String nama = rs.getString("nama");
    int harga = rs.getInt("harga");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Produk - TokoKu</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma;
}
body {
    background: #f5f5f5;
}
.container {
    max-width: 800px;
    margin: 40px auto;
    padding: 20px;
}
header {
    background: linear-gradient(135deg, #28a745, #20c997);
    color: white;
    padding: 1.5rem;
    text-align: center;
    border-radius: 10px;
    margin-bottom: 2rem;
}
header a {
    color: white;
    text-decoration: none;
    font-size: 0.9rem;
}
.form-container {
    background: white;
    padding: 2rem;
    border-radius: 10px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
}
.form-group {
    margin-bottom: 1.5rem;
}
label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
}
input {
    width: 100%;
    padding: 10px;
    border-radius: 5px;
    border: 1px solid #ddd;
}
.btn {
    background: #28a745;
    color: white;
    padding: 12px 24px;
    border: none;
    border-radius: 5px;
    font-weight: bold;
    cursor: pointer;
}
.btn-back {
    background: #6c757d;
    text-decoration: none;
    color: white;
    padding: 12px 24px;
    border-radius: 5px;
    margin-left: 10px;
}
</style>
</head>

<body>

<div class="container">

<header>
    <h1>✏️ Edit Produk</h1>
    <a href="list.jsp">← Kembali ke List</a>
</header>

<div class="form-container">
<form action="update.jsp" method="post">

    <!-- hidden id -->
    <input type="hidden" name="id" value="<%= id %>">

    <div class="form-group">
        <label>Nama Produk</label>
        <input type="text" name="nama" value="<%= nama %>" required>
    </div>

    <div class="form-group">
        <label>Harga Produk</label>
        <input type="number" name="harga" value="<%= harga %>" required>
    </div>

    <button type="submit" class="btn">Update Produk</button>
    <a href="list.jsp" class="btn-back">Batal</a>

</form>
</div>

</div>

</body>
</html>

<%
    rs.close();
    ps.close();
    conn.close();
%>
