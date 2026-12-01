<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Edit School";
    String activePage = "schools";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <h1 class="h3 mb-3">Edit School</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <form action="EditSchool" method="post" class="row g-3">
                    <input type="hidden" name="school_id" value="<%= esc(request.getAttribute("school_id")) %>">
                    <div class="col-12">
                        <label for="school_name" class="form-label">School name</label>
                        <input type="text" class="form-control" id="school_name" name="school_name" maxlength="60" value="<%= esc(request.getAttribute("school_name")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="location" class="form-label">Location</label>
                        <input type="text" class="form-control" id="location" name="location" maxlength="60" value="<%= esc(request.getAttribute("location")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="region" class="form-label">Region</label>
                        <input type="text" class="form-control" id="region" name="region" maxlength="45" value="<%= esc(request.getAttribute("region")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="quantity_devices" class="form-label">Quantity of devices</label>
                        <input type="number" class="form-control" id="quantity_devices" name="quantity_devices" min="0" step="1" value="<%= esc(request.getAttribute("quantity_devices")) %>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="date_received" class="form-label">Date received</label>
                        <input type="date" class="form-control" id="date_received" name="date_received" value="<%= esc(request.getAttribute("date_received")) %>" required>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save changes</button>
                        <a href="ViewSchool" class="btn btn-outline-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
