
<%@ page import="java.sql.*" %>

<html>
<body>

<%
    String id = request.getParameter("empid");
    String name = request.getParameter("empname");
    String dept = request.getParameter("department");
    String salary = request.getParameter("salary");
    String email = request.getParameter("email");

    Connection con = null;
    Statement st = null;

    try {

        // Step 1: Load Driver
        Class.forName("oracle.jdbc.driver.OracleDriver");

        // Step 2: Establish Connection
        con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE",
            "system",
            "password"
        );

        // Step 3: Create Statement
        st = con.createStatement();

        // Step 4: Write SQL Query
        String sql = "INSERT INTO Navitha VALUES("
                     + id + ", '"
                     + name + "', '"
                     + dept + "', "
                     + salary + ", '"
                     + email + "')";

        // Step 5: Execute Query
        int res = st.executeUpdate(sql);

        if(res > 0) {
            out.println("<h2>Employee Details Inserted Successfully!</h2>");
            out.println("Welcome " + name);
        }

    }
    catch(Exception e) {
        out.println("<h3>Error: " + e.getMessage() + "</h3>");
    }
    finally {
        try {
            if(st != null)
                st.close();

            if(con != null)
                con.close();
        }
        catch(Exception e) {
            out.println(e.getMessage());
        }
    }
%>

</body>
</html>
