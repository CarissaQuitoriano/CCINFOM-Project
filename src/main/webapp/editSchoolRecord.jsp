<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit School</title>
</head>
<body>

    <h2>Edit School Record</h2>

    <form action="EditSchool" method="post">

        <input type="hidden" name="school_id"
               value="<%= request.getAttribute("school_id") %>">

        <label>School Name:</label>
        <input type="text" name="school_name"
               value="<%= request.getAttribute("school_name") %>">

        <br><br>

        <label>Location:</label>
        <input type="text" name="location"
               value="<%= request.getAttribute("location") %>">

        <br><br>

        <label>Region:</label>
        <input type="text" name="region"
               value="<%= request.getAttribute("region") %>">

        <br><br>

        <label>Quantity of Devices:</label>
        <input type="number" name="quantity_devices"
               value="<%= request.getAttribute("quantity_devices") %>">

        <br><br>

        <label>Date Received:</label>
        <input type="date" name="date_received"
               value="<%= request.getAttribute("date_received") %>">

        <br><br>

        <button type="submit">Save Changes</button>

    </form>

</body>
</html>
