<%@ page import="java.sql.*, com.tokoku.util.DBConnection" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
String nama = request.getParameter("nama");
int harga = Integer.parseInt(request.getParameter("harga"));

Connection conn = DBConnection.getConnection();
PreparedStatement ps = conn.prepareStatement(
    "UPDATE produk SET nama=?, harga=? WHERE id=?"
);
ps.setString(1, nama);
ps.setInt(2, harga);
ps.setInt(3, id);

ps.executeUpdate();
ps.close();

response.sendRedirect("list.jsp");
%>
