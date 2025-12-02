<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>DB Test</title></head>
<body>
    <h2>Database Connection Test</h2>
    <%
        try {
            // 1. Test Driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("<p style='color:green'>✅ MySQL Driver Found!</p>");

            // 2. Test Connection (CHANGE PASSWORD HERE IF NEEDED)
            // Make sure "vcube_alumni" matches your actual database name
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/vcube_alumni", "root", "root");
            
            if(con != null) {
                out.println("<p style='color:green'>✅ Connection Successful!</p>");
                con.close();
            }
        } catch (ClassNotFoundException e) {
            out.println("<h3 style='color:red'>❌ Error: MySQL Driver Missing</h3>");
            out.println("<p>Did you paste mysql-connector-j-8.x.jar into WEB-INF/lib?</p>");
            out.println("<pre>" + e + "</pre>");
        } catch (SQLException e) {
            out.println("<h3 style='color:red'>❌ Error: Database Connection Failed</h3>");
            out.println("<p>Check your Database Name, User, or Password.</p>");
            out.println("<pre>" + e + "</pre>");
        } catch (Exception e) {
            out.println("<h3 style='color:red'>❌ Unknown Error</h3>");
            out.println("<pre>" + e + "</pre>");
        }
    %>
</body>
</html>