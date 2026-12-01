<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Edit Device";
    String activePage = "devices";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <h1 class="h3 mb-3">Edit Device</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <form action="EditDevice" method="post" class="row g-3">
                    <input type="hidden" name="device_id" value="<%= esc(request.getAttribute("device_id")) %>">
                    <div class="col-md-6">
                        <label for="serial_number" class="form-label">Serial number</label>
                        <input type="text" class="form-control" id="serial_number" name="serial_number" maxlength="100" value="<%= esc(request.getAttribute("serial_number")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="type_device" class="form-label">Type of device</label>
                        <input type="text" class="form-control" id="type_device" name="type_device" maxlength="60" value="<%= esc(request.getAttribute("type_device")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="brand" class="form-label">Brand</label>
                        <input type="text" class="form-control" id="brand" name="brand" maxlength="45" value="<%= esc(request.getAttribute("brand")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="school_id" class="form-label">School ID</label>
                        <input type="number" class="form-control" id="school_id" name="school_id" min="1" step="1" value="<%= esc(request.getAttribute("school_id")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="ram_cap" class="form-label">RAM capacity (GB)</label>
                        <input type="number" class="form-control" id="ram_cap" name="ram_cap" min="1" step="1" value="<%= esc(request.getAttribute("ram_cap")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="storage" class="form-label">Storage (GB)</label>
                        <input type="number" class="form-control" id="storage" name="storage" min="1" step="1" value="<%= esc(request.getAttribute("storage")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="processor" class="form-label">Processor</label>
                        <input type="text" class="form-control" id="processor" name="processor" maxlength="45" value="<%= esc(request.getAttribute("processor")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="os" class="form-label">Operating system</label>
                        <input type="text" class="form-control" id="os" name="os" maxlength="45" value="<%= esc(request.getAttribute("os")) %>" required>
                    </div>
                    <div class="col-md-4">
                        <label for="date_bought" class="form-label">Date bought</label>
                        <input type="date" class="form-control" id="date_bought" name="date_bought" value="<%= esc(request.getAttribute("date_bought")) %>" required>
                    </div>
                    <div class="col-md-4">
                        <label for="warranty_date" class="form-label">Warranty expiry</label>
                        <input type="date" class="form-control" id="warranty_date" name="warranty_date" value="<%= esc(request.getAttribute("warranty_date")) %>" required>
                    </div>
                    <div class="col-md-4">
                        <label for="date_received" class="form-label">Date received</label>
                        <input type="date" class="form-control" id="date_received" name="date_received" value="<%= esc(request.getAttribute("date_received")) %>" required>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save changes</button>
                        <a href="ViewDevice" class="btn btn-outline-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
