<%@ page import="java.sql.*, com.tokoku.util.DBConnection" %>
<%
int id = Integer.parseInt(request.getParameter("id"));

Connection conn = DBConnection.getConnection();
PreparedStatement ps = conn.prepareStatement(
    "DELETE FROM produk WHERE id=?"
);
ps.setInt(1, id);
ps.executeUpdate();
ps.close();

response.sendRedirect("list.jsp");
%>
