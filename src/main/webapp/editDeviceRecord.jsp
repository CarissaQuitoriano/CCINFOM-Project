<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Device</title>
</head>
<body>

    <h2>Edit School Record</h2>

    <form action="EditDevice" method="post">

        <input type="hidden" name="device_id"
               value="<%= request.getAttribute("device_id") %>">

        <label> Serial Number: </label>
        <input type="text" name="serial_number"
               value="<%= request.getAttribute("serial_number") %>">

        <br><br>

        <label>Type of Device:</label>
        <input type="text" name="type_device"
               value="<%= request.getAttribute("type_device") %>">

        <br><br>

        <label>Brand:</label>
        <input type="text" name="brand"
               value="<%= request.getAttribute("brand") %>">

        <br><br>

        <label>RAM Capacity:</label>
                <input type="number" name="ram_cap"
                       value="<%= request.getAttribute("ram_cap") %>">

        <br><br>

        <label>Storage:</label>
                <input type="number" name="storage"
                       value="<%= request.getAttribute("storage") %>">

        <br><br>

        <label>Processor:</label>
        <input type="text" name="processor"
               value="<%= request.getAttribute("processor") %>">

        <br><br>

        <label>OS:</label>
        <input type="text" name="os"
               value="<%= request.getAttribute("os") %>">

        <br><br>

        <label>Date Bought:</label>
        <input type="date" name="date_bought"
               value="<%= request.getAttribute("date_bought") %>">

        <br><br>

        <label>Warranty Date:</label>
        <input type="date" name="warranty_date"
               value="<%= request.getAttribute("warranty_date") %>">

        <br><br>

        <label>Date Received:</label>
        <input type="date" name="date_received"
               value="<%= request.getAttribute("date_received") %>">

        <br><br>

        <label>School ID:</label>
        <input type="number" name="school_id"
               value="<%= request.getAttribute("school_id") %>">

        <br><br>

        <button type="submit">Save Changes</button>

    </form>

</body>
</html>