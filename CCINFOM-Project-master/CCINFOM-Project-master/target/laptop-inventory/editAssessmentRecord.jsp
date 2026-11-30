<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Edit Assessment";
    String activePage = "assessments";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>

<div class="row justify-content-center">
    <div class="col-lg-8">
        <h1 class="h3 mb-3">Edit Assessment</h1>
        <div class="card shadow-sm">
            <div class="card-body">
                <form action="EditAssessment" method="post" class="row g-3">
                    <input type="hidden" name="assess_id" value="<%= esc(request.getAttribute("assess_id")) %>">
                    <div class="col-md-6">
                        <label for="device_id" class="form-label">Device ID</label>
                        <input type="number" class="form-control" id="device_id" name="device_id" min="1" step="1" required value="<%= esc(request.getAttribute("device_id")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="newAssess_date" class="form-label">New assessment date</label>
                        <input type="date" class="form-control" id="newAssess_date" name="newAssess_date" required value="<%= esc(request.getAttribute("newAssess_date")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="required_ram_cap" class="form-label">Required RAM (GB)</label>
                        <input type="number" class="form-control" id="required_ram_cap" name="required_ram_cap" min="1" step="1" required value="<%= esc(request.getAttribute("required_ram_cap")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="required_storage" class="form-label">Required storage (GB)</label>
                        <input type="number" class="form-control" id="required_storage" name="required_storage" min="1" step="1" required value="<%= esc(request.getAttribute("required_storage")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="required_processor" class="form-label">Required processor</label>
                        <input type="text" class="form-control" id="required_processor" name="required_processor" maxlength="60" required value="<%= esc(request.getAttribute("required_processor")) %>">
                    </div>
                    <div class="col-md-6">
                        <label for="required_os" class="form-label">Required operating system</label>
                        <input type="text" class="form-control" id="required_os" name="required_os" maxlength="60" required value="<%= esc(request.getAttribute("required_os")) %>">
                    </div>
                    <div class="col-12">
                        <button type="submit" class="btn btn-primary">Save changes</button>
                        <a href="ViewAssessment" class="btn btn-outline-secondary">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
