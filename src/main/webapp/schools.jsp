<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>School Records</title>
</head>
<body>

    <h2>Registered Schools</h2>

    <%
        String error = request.getParameter("error");

        if ("hasDevices".equals(error)) {
    %>

        <p style="color: red;">
            Cannot delete this school because it has registered devices.
        </p>

    <%
        }
    %>

    <table border="1">

        <tr>
            <th>School ID</th>
            <th>School Name</th>
            <th>Location</th>
            <th>Region</th>
            <th>Quantity of Devices</th>
            <th>Date Received</th>
        </tr>

        <%
            List<Map<String, Object>> schools =
                (List<Map<String, Object>>) request.getAttribute("schools");

            for (Map<String, Object> school : schools) {
        %>

        <tr>
            <td><%= school.get("school_id") %></td>
            <td><%= school.get("school_name") %></td>
            <td><%= school.get("location") %></td>
            <td><%= school.get("region") %></td>
            <td><%= school.get("quantity_devices") %></td>
            <td><%= school.get("date_received") %></td>


        <td>

            <form action="EditSchool" method="get">
                <input type="hidden" name="school_id"
                       value="<%= school.get("school_id") %>">

                <button type="submit">Edit</button>
            </form>

            <form action="DeleteSchool" method="post"
                  onsubmit="return confirm('Delete this school?');">

                <input type="hidden" name="school_id"
                       value="<%= school.get("school_id") %>">

                <button type="submit">Delete</button>
            </form>

        </td>
        </tr>

        <%
            }
        %>

    </table>

</body>
</html>