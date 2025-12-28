<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.*" %>

<%
String name = request.getParameter("name");
String age = request.getParameter("age");
String gender = request.getParameter("gender");
String blood = request.getParameter("blood");
String phone = request.getParameter("phone");

if(name != null){
    try{
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "INSERT INTO donor(name,age,gender,blood_group,phone) VALUES(?,?,?,?,?)"
        );

        ps.setString(1, name);
        ps.setString(2, age);
        ps.setString(3, gender);
        ps.setString(4, blood);
        ps.setString(5, phone);

        ps.executeUpdate();
        out.println("Donor Added Successfully");

        ps.close();
        con.close();
    }catch(Exception e){
        out.println(e);
    }
}
%>

<form method="post">
Name: <input type="text" name="name"><br>
Age: <input type="text" name="age"><br>
Gender: <input type="text" name="gender"><br>
Blood Group: <input type="text" name="blood"><br>
Phone: <input type="text" name="phone"><br>
<input type="submit" value="Add Donor">
</form>