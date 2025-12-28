<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.*" %>

<table border="1">
<tr>
    <th>Blood Group</th>
    <th>Units</th>
</tr>

<%
try{
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM blood_stock");

    while(rs.next()){
%>
<tr>
    <td><%= rs.getString("blood_group") %></td>
    <td><%= rs.getString("units") %></td>
</tr>
<%
    }
    rs.close();
    st.close();
    con.close();
}catch(Exception e){
    out.println(e);
}
%>
</table>