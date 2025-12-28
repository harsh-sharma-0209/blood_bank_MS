<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.*" %>

<%
String blood = request.getParameter("blood");
String units = request.getParameter("units");

if(blood != null){
    try{
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO blood_stock(blood_group,units) VALUES(?,?)"
        );

        ps.setString(1, blood);
        ps.setString(2, units);

        ps.executeUpdate();
        out.println("Blood Stock Added");

        ps.close();
        con.close();
    }catch(Exception e){
        out.println(e);
    }
}
%>

<form method="post">
Blood Group: <input type="text" name="blood"><br>
Units: <input type="text" name="units"><br>
<input type="submit" value="Add Blood">
</form>