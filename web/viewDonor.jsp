<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.*" %>

<table border="1">
<tr>
    <th>Name</th>
    <th>Age</th>
    <th>Gender</th>
    <th>Blood Group</th>
    <th>Phone</th>
</tr>

<%
try{
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM donor");

    while(rs.next()){
%>
<tr>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("age") %></td>
    <td><%= rs.getString("gender") %></td>
    <td><%= rs.getString("blood_group") %></td>
    <td><%= rs.getString("phone") %></td>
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