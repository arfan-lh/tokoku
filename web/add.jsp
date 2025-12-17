<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tambah Produk - TokoKu</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f5f5;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        
        header {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            padding: 1.5rem;
            text-align: center;
            margin-bottom: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        header h1 {
            font-size: 2rem;
            margin-bottom: 0.5rem;
        }
        
        header a {
            color: white;
            text-decoration: none;
            font-size: 0.9rem;
            opacity: 0.9;
        }
        
        header a:hover {
            text-decoration: underline;
        }
        
        .form-container {
            background: white;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #333;
            font-weight: 600;
        }
        
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: border 0.3s ease;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #28a745;
            box-shadow: 0 0 0 2px rgba(40, 167, 69, 0.2);
        }
        
        .btn {
            display: inline-block;
            background: #28a745;
            color: white;
            padding: 12px 24px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            border: none;
            cursor: pointer;
            transition: background 0.3s ease;
            font-size: 1rem;
        }
        
        .btn:hover {
            background: #218838;
        }
        
        .btn-back {
            background: #6c757d;
            margin-left: 10px;
        }
        
        .btn-back:hover {
            background: #5a6268;
        }
        
        .message {
            padding: 1rem;
            margin-bottom: 1rem;
            border-radius: 5px;
            text-align: center;
        }
        
        .message.success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        footer {
            text-align: center;
            margin-top: 2rem;
            padding: 1rem;
            color: #666;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            .form-container {
                padding: 1.5rem;
            }
            
            .btn {
                width: 100%;
                margin-bottom: 10px;
            }
            
            .btn-back {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>➕ Tambah Produk Baru</h1>
            <a href="index.jsp">← Kembali ke Beranda</a>
        </header>
        
        <%
            String message = request.getParameter("message");
            String messageType = request.getParameter("messageType");
            
            if (message != null) {
        %>
            <div class="message <%= messageType %>">
                <%= message %>
            </div>
        <%
            }
        %>
        
        <div class="form-container">
            <form action="processAdd.jsp" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label for="nama">Nama Produk</label>
                    <input type="text" id="nama" name="nama" required 
                           placeholder="Masukkan nama produk (min. 3 karakter)">
                </div>
                
                <div class="form-group">
                    <label for="harga">Harga Produk (Rp)</label>
                    <input type="number" id="harga" name="harga" required 
                           min="100" placeholder="Masukkan harga produk">
                </div>
                
                <div>
                    <button type="submit" class="btn">Simpan Produk</button>
                    <a href="list.jsp" class="btn btn-back">Lihat Daftar Produk</a>
                </div>
            </form>
        </div>
        
        <footer>
            <p>Sistem Manajemen Produk TokoKu</p>
        </footer>
    </div>
    
    <script>
        function validateForm() {
            const nama = document.getElementById('nama').value.trim();
            const harga = document.getElementById('harga').value;
            
            if (nama.length < 3) {
                alert('Nama produk harus minimal 3 karakter');
                return false;
            }
            
            if (harga < 100) {
                alert('Harga produk minimal Rp 100');
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>