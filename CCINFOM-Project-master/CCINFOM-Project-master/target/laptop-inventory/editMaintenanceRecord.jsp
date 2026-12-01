<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Edit Maintenance Record";
    String activePage = "maintenance";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <h1 class="h3 mb-3">Edit Maintenance Record</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <form action="EditMaintenance" method="post" class="row g-3">
                    <input type="hidden" name="maintenance_id" value="<%= esc(request.getAttribute("maintenance_id")) %>">
                    <div class="col-md-6">
                        <label for="device_id" class="form-label">Device ID</label>
                        <input type="number" class="form-control" id="device_id" name="device_id" min="1" step="1" required value="<%= esc(request.getAttribute("device_id")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="date_checked" class="form-label">Date checked</label>
                        <input type="date" class="form-control" id="date_checked" name="date_checked" required value="<%= esc(request.getAttribute("date_checked")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="issue_category" class="form-label">Issue category</label>
                        <select class="form-select" id="issue_category" name="issue_category" required>
                            <option value="">Choose…</option>
                            <option value="Hardware" <%= "Hardware".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Hardware</option>
                            <option value="Software" <%= "Software".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Software</option>
                            <option value="Battery" <%= "Battery".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Battery</option>
                            <option value="Display" <%= "Display".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Display</option>
                            <option value="Network" <%= "Network".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Network</option>
                            <option value="Physical Damage" <%= "Physical Damage".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Physical Damage</option>
                            <option value="Other" <%= "Other".equals(esc(request.getAttribute("issue_category"))) ? "selected" : "" %>>Other</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="status" class="form-label">Maintenance status</label>
                        <select class="form-select" id="status" name="status" required>
                            <option value="">Choose…</option>
                            <option value="Pending" <%= "Pending".equals(esc(request.getAttribute("status"))) ? "selected" : "" %>>Pending</option>
                            <option value="In Progress" <%= "In Progress".equals(esc(request.getAttribute("status"))) ? "selected" : "" %>>In Progress</option>
                            <option value="Resolved" <%= "Resolved".equals(esc(request.getAttribute("status"))) ? "selected" : "" %>>Resolved</option>
                            <option value="Unrepairable" <%= "Unrepairable".equals(esc(request.getAttribute("status"))) ? "selected" : "" %>>Unrepairable</option>
                        </select>
                    </div>
                    <div class="col-12">
                        <label for="problem_des" class="form-label">Problem description</label>
                        <textarea class="form-control" id="problem_des" name="problem_des" rows="2" maxlength="255" required><%= esc(request.getAttribute("problem_des")) %></textarea>
                    </div>
                    <div class="col-md-6">
                        <label for="date_resolved" class="form-label">Date resolved</label>
                        <input type="date" class="form-control" id="date_resolved" name="date_resolved" value="<%= esc(request.getAttribute("date_resolved")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="tech_service_provider" class="form-label">Technician / service provider</label>
                        <input type="text" class="form-control" id="tech_service_provider" name="tech_service_provider" maxlength="100" value="<%= esc(request.getAttribute("tech_service_provider")) %>">
                    </div>
                    <div class="col-12">
                        <label for="remarks" class="form-label">Remarks</label>
                        <textarea class="form-control" id="remarks" name="remarks" rows="2" maxlength="100"><%= esc(request.getAttribute("remarks")) %></textarea>
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save changes</button>
                        <a href="ViewMaintenance" class="btn btn-outline-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
