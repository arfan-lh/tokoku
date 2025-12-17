<%@ page import="java.sql.*, com.tokoku.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Daftar Produk - TokoKu</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: #f5f5f5;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            padding: 20px;
        }

        header {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 25px;
            text-align: center;
        }

        header a {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        .controls {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .btn {
            background: #2575fc;
            color: white;
            padding: 10px 18px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
            border: none;
            cursor: pointer;
        }

        .btn:hover {
            opacity: 0.9;
        }

        .btn-add {
            background: #28a745;
        }

        .btn-delete {
            background: #dc3545;
        }

        .table-container {
            background: white;
            border-radius: 10px;
            overflow-x: auto;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: linear-gradient(135deg, #2575fc, #6a11cb);
            color: white;
        }

        th, td {
            padding: 15px;
            border-bottom: 1px solid #eee;
        }

        tbody tr:hover {
            background: #f8f9fa;
        }

        .id {
            font-weight: bold;
            color: #6c757d;
        }

        .price {
            color: #28a745;
            font-weight: bold;
        }

        .no-data {
            text-align: center;
            padding: 30px;
            color: #666;
        }

        footer {
            text-align: center;
            margin-top: 20px;
            color: #666;
            font-size: 14px;
        }

        @media (max-width: 768px) {
            th, td {
                font-size: 13px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>

<div class="container">

    <header>
        <h1>📋 Daftar Produk TokoKu</h1>
        <a href="index.jsp">← Kembali ke Beranda</a>
    </header>

    <div class="controls">
        <a href="add.jsp" class="btn btn-add">➕ Tambah Produk</a>
        <a href="list.jsp" class="btn">🔄 Refresh</a>
    </div>

    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th width="10%">ID</th>
                    <th width="50%">Nama Produk</th>
                    <th width="20%">Harga</th>
                    <th width="20%">Aksi</th>
                </tr>
            </thead>

            <tbody>
            <%
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;

                try {
                    conn = DBConnection.getConnection();
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM produk ORDER BY id DESC");

                    if (!rs.isBeforeFirst()) {
            %>
                <tr>
                    <td colspan="4" class="no-data">
                        📭 Belum ada produk <br><br>
                        <a href="add.jsp" class="btn btn-add">
                            ➕ Tambah Produk Pertama
                        </a>
                    </td>
                </tr>
            <%
                    } else {
                        while (rs.next()) {
                            int id = rs.getInt("id");
                            String nama = rs.getString("nama");
                            int harga = rs.getInt("harga");
            %>
                <tr>
                    <td class="id"><%= id %></td>
                    <td><%= nama %></td>
                    <td class="price">Rp <%= String.format("%,d", harga) %></td>
                    <td>
                        <a href="edit.jsp?id=<%= id %>" class="btn">
                            ✏️ Edit
                        </a>
                        <a href="delete.jsp?id=<%= id %>" 
                           class="btn btn-delete"
                           onclick="return confirm('Yakin hapus produk ini?')">
                            🗑 Delete
                        </a>
                    </td>
                </tr>
            <%
                        }
                    }
                } catch (Exception e) {
            %>
                <tr>
                    <td colspan="4" class="no-data">
                        ❌ Error: <%= e.getMessage() %>
                    </td>
                </tr>
            <%
                } finally {
                    try {
                        if (rs != null) rs.close();
                        if (stmt != null) stmt.close();
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
            </tbody>
        </table>
    </div>

    <footer>
        <p>Sistem Manajemen Produk TokoKu</p>
    </footer>

</div>

</body>
</html>
