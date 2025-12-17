<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TokoKu - Manajemen Produk</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f5f5f5;
            color: #333;
            line-height: 1.6;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        header {
            background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
            color: white;
            padding: 2rem 0;
            text-align: center;
            margin-bottom: 2rem;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }
        
        header h1 {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }
        
        header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .menu {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            justify-content: center;
            margin-top: 2rem;
        }
        
        .menu-card {
            background: white;
            border-radius: 10px;
            padding: 2rem;
            width: 300px;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
        }
        
        .menu-card h2 {
            color: #2575fc;
            margin-bottom: 1rem;
        }
        
        .menu-card p {
            color: #666;
            margin-bottom: 1.5rem;
        }
        
        .btn {
            display: inline-block;
            background: #2575fc;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: background 0.3s ease;
        }
        
        .btn:hover {
            background: #1a68e8;
        }
        
        .btn-add {
            background: #28a745;
        }
        
        .btn-add:hover {
            background: #218838;
        }
        
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 2rem;
        }
        
        .feature {
            background: white;
            padding: 1.5rem;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }
        
        .feature h3 {
            color: #2575fc;
            margin-bottom: 0.5rem;
        }
        
        footer {
            text-align: center;
            margin-top: 3rem;
            padding: 1rem;
            color: #666;
            border-top: 1px solid #eee;
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }
            
            header h1 {
                font-size: 2rem;
            }
            
            .menu-card {
                width: 100%;
                max-width: 300px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <h1>🏪 TokoKu</h1>
            <p>Sistem Manajemen Produk Sederhana</p>
        </header>
        
        <div class="menu">
            <div class="menu-card">
                <h2>📋 Daftar Produk</h2>
                <p>Lihat semua produk yang tersedia di toko kami</p>
                <a href="list.jsp" class="btn">Lihat Produk</a>
            </div>
            
            <div class="menu-card">
                <h2>➕ Tambah Produk</h2>
                <p>Tambah produk baru ke dalam sistem</p>
                <a href="add.jsp" class="btn btn-add">Tambah Produk Baru</a>
            </div>
        </div>
        
        <div class="features">
            <div class="feature">
                <h3>📊 Mudah Digunakan</h3>
                <p>Antarmuka sederhana untuk mengelola data produk</p>
            </div>
            <div class="feature">
                <h3>💾 Database MySQL</h3>
                <p>Menggunakan JDBC untuk koneksi database yang handal</p>
            </div>
            <div class="feature">
                <h3>⚡ Cepat & Responsif</h3>
                <p>Perform optimal dengan teknologi JSP</p>
            </div>
        </div>
        
        <footer>
            <p>Aplikasi Web TokoKu &copy; 2023 - Dibuat dengan JSP & JDBC</p>
        </footer>
    </div>
</body>
</html>