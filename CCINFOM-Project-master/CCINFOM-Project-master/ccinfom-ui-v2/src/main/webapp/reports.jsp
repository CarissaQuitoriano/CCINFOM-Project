<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%
    String pageTitle = "Reports";
    String activePage = "reports";
%>
<%@ include file="/WEB-INF/jspf/header.jspf" %>
<%!
    @SuppressWarnings("unchecked")
    private static List<Map<String, Object>> rowsOf(jakarta.servlet.http.HttpServletRequest request, String name) {
        Object rows = request.getAttribute(name);
        return rows == null ? Collections.emptyList() : (List<Map<String, Object>>) rows;
    }
%>
<%
    // A report servlet sets "tab" to branch, devices, or compliance.
    String tab = (String) request.getAttribute("tab");
    if (tab == null) tab = "branch";
%>
<h1 class="h3 mb-3">Reports</h1>
<ul class="nav nav-tabs mb-3" role="tablist">
    <li class="nav-item" role="presentation">
        <button class="nav-link <%= "branch".equals(tab) ? "active" : "" %>" id="branch-tab" data-bs-toggle="tab" data-bs-target="#branch"
                type="button" role="tab" aria-controls="branch" aria-selected="<%= "branch".equals(tab) %>">Branch Report</button>
    </li>
    <li class="nav-item" role="presentation">
        <button class="nav-link <%= "devices".equals(tab) ? "active" : "" %>" id="devices-tab" data-bs-toggle="tab" data-bs-target="#devices"
                type="button" role="tab" aria-controls="devices" aria-selected="<%= "devices".equals(tab) %>">Device Report</button>
    </li>
    <li class="nav-item" role="presentation">
        <button class="nav-link <%= "compliance".equals(tab) ? "active" : "" %>" id="compliance-tab" data-bs-toggle="tab" data-bs-target="#compliance"
                type="button" role="tab" aria-controls="compliance" aria-selected="<%= "compliance".equals(tab) %>">Compliance Summary</button>
    </li>
</ul>
<div class="tab-content">
<div class="tab-pane fade <%= "branch".equals(tab) ? "show active" : "" %>" id="branch" role="tabpanel" aria-labelledby="branch-tab" tabindex="0">
    <% boolean branchReady = hasServlet(application, "/BranchReport"); %>
    <% if (!branchReady) { %>
        <div class="alert alert-warning" role="status">Design preview: this report needs the BranchReport servlet.</div>
    <% } %>
    <form action="BranchReport" method="get" class="row g-3 align-items-end mb-4">
        <div class="col-sm-6 col-lg-3">
            <label for="branch-month" class="form-label">Month</label>
            <select id="branch-month" name="month" class="form-select" required>
                <option value="">Choose…</option>
            <option value="1" <%= "1".equals(request.getParameter("month")) ? "selected" : "" %>>January</option>
            <option value="2" <%= "2".equals(request.getParameter("month")) ? "selected" : "" %>>February</option>
            <option value="3" <%= "3".equals(request.getParameter("month")) ? "selected" : "" %>>March</option>
            <option value="4" <%= "4".equals(request.getParameter("month")) ? "selected" : "" %>>April</option>
            <option value="5" <%= "5".equals(request.getParameter("month")) ? "selected" : "" %>>May</option>
            <option value="6" <%= "6".equals(request.getParameter("month")) ? "selected" : "" %>>June</option>
            <option value="7" <%= "7".equals(request.getParameter("month")) ? "selected" : "" %>>July</option>
            <option value="8" <%= "8".equals(request.getParameter("month")) ? "selected" : "" %>>August</option>
            <option value="9" <%= "9".equals(request.getParameter("month")) ? "selected" : "" %>>September</option>
            <option value="10" <%= "10".equals(request.getParameter("month")) ? "selected" : "" %>>October</option>
            <option value="11" <%= "11".equals(request.getParameter("month")) ? "selected" : "" %>>November</option>
            <option value="12" <%= "12".equals(request.getParameter("month")) ? "selected" : "" %>>December</option>
            </select>
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="branch-year" class="form-label">Year</label>
            <input type="number" id="branch-year" name="year" class="form-control" min="2000" max="2100"
                   value="<%= request.getParameter("year") == null ? String.valueOf(java.time.Year.now()) : esc(request.getParameter("year")) %>" required>
        </div>

        <div class="col-auto">
            <button type="submit" class="btn btn-primary" <%= branchReady ? "" : "disabled" %>>Generate</button>
        </div>
    </form>
<div class="table-responsive">
    <table class="table table-striped">
        <thead><tr><th scope="col">Region</th><th scope="col">Schools that received devices</th><th scope="col">Maintenance records</th></tr></thead>
        <tbody>
        <% for (Map<String, Object> row : rowsOf(request, "branchRows")) { %>
            <tr><td><%= esc(row.get("region")) %></td><td><%= esc(row.get("schools_received")) %></td><td><%= esc(row.get("maintenance_records")) %></td></tr>
        <% } %>
        <% if (rowsOf(request, "branchRows").isEmpty()) { %>
            <tr><td colspan="3" class="text-center text-body-secondary">No report data to show.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</div>
<div class="tab-pane fade <%= "devices".equals(tab) ? "show active" : "" %>" id="devices" role="tabpanel" aria-labelledby="devices-tab" tabindex="0">
    <% boolean devicesReady = hasServlet(application, "/DeviceReport"); %>
    <% if (!devicesReady) { %>
        <div class="alert alert-warning" role="status">Design preview: this report needs the DeviceReport servlet.</div>
    <% } %>
    <form action="DeviceReport" method="get" class="row g-3 align-items-end mb-4">
        <div class="col-sm-6 col-lg-3">
            <label for="devices-month" class="form-label">Month</label>
            <select id="devices-month" name="month" class="form-select" required>
                <option value="">Choose…</option>
            <option value="1" <%= "1".equals(request.getParameter("month")) ? "selected" : "" %>>January</option>
            <option value="2" <%= "2".equals(request.getParameter("month")) ? "selected" : "" %>>February</option>
            <option value="3" <%= "3".equals(request.getParameter("month")) ? "selected" : "" %>>March</option>
            <option value="4" <%= "4".equals(request.getParameter("month")) ? "selected" : "" %>>April</option>
            <option value="5" <%= "5".equals(request.getParameter("month")) ? "selected" : "" %>>May</option>
            <option value="6" <%= "6".equals(request.getParameter("month")) ? "selected" : "" %>>June</option>
            <option value="7" <%= "7".equals(request.getParameter("month")) ? "selected" : "" %>>July</option>
            <option value="8" <%= "8".equals(request.getParameter("month")) ? "selected" : "" %>>August</option>
            <option value="9" <%= "9".equals(request.getParameter("month")) ? "selected" : "" %>>September</option>
            <option value="10" <%= "10".equals(request.getParameter("month")) ? "selected" : "" %>>October</option>
            <option value="11" <%= "11".equals(request.getParameter("month")) ? "selected" : "" %>>November</option>
            <option value="12" <%= "12".equals(request.getParameter("month")) ? "selected" : "" %>>December</option>
            </select>
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="devices-year" class="form-label">Year</label>
            <input type="number" id="devices-year" name="year" class="form-control" min="2000" max="2100"
                   value="<%= request.getParameter("year") == null ? String.valueOf(java.time.Year.now()) : esc(request.getParameter("year")) %>" required>
        </div>

        <div class="col-auto">
            <button type="submit" class="btn btn-primary" <%= devicesReady ? "" : "disabled" %>>Generate</button>
        </div>
    </form>
<h2 class="h5">Total per school</h2>
<div class="table-responsive">
    <table class="table table-striped">
        <thead><tr><th scope="col">School</th><th scope="col">Devices received</th></tr></thead>
        <tbody>
        <% for (Map<String, Object> row : rowsOf(request, "schoolRows")) { %>
            <tr><td><%= esc(row.get("school_name")) %></td><td><%= esc(row.get("devices_received")) %></td></tr>
        <% } %>
        <% if (rowsOf(request, "schoolRows").isEmpty()) { %>
            <tr><td colspan="2" class="text-center text-body-secondary">No report data to show.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
<h2 class="h5 mt-4">Devices received per day</h2>
<div class="table-responsive">
    <table class="table table-striped">
        <thead><tr><th scope="col">Date received</th><th scope="col">Device ID</th><th scope="col">Serial no.</th><th scope="col">Brand</th><th scope="col">School</th></tr></thead>
        <tbody>
        <% for (Map<String, Object> row : rowsOf(request, "dailyRows")) { %>
            <tr><td><%= esc(row.get("date_received")) %></td><td><%= esc(row.get("device_id")) %></td><td><%= esc(row.get("serial_number")) %></td><td><%= esc(row.get("brand")) %></td><td><%= esc(row.get("school_name")) %></td></tr>
        <% } %>
        <% if (rowsOf(request, "dailyRows").isEmpty()) { %>
            <tr><td colspan="5" class="text-center text-body-secondary">No report data to show.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</div>
<div class="tab-pane fade <%= "compliance".equals(tab) ? "show active" : "" %>" id="compliance" role="tabpanel" aria-labelledby="compliance-tab" tabindex="0">
    <% boolean complianceReady = hasServlet(application, "/ComplianceReport"); %>
    <% if (!complianceReady) { %>
        <div class="alert alert-warning" role="status">Design preview: this report needs the ComplianceReport servlet.</div>
    <% } %>
    <form action="ComplianceReport" method="get" class="row g-3 align-items-end mb-4">
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-month" class="form-label">Month</label>
            <select id="compliance-month" name="month" class="form-select" required>
                <option value="">Choose…</option>
            <option value="1" <%= "1".equals(request.getParameter("month")) ? "selected" : "" %>>January</option>
            <option value="2" <%= "2".equals(request.getParameter("month")) ? "selected" : "" %>>February</option>
            <option value="3" <%= "3".equals(request.getParameter("month")) ? "selected" : "" %>>March</option>
            <option value="4" <%= "4".equals(request.getParameter("month")) ? "selected" : "" %>>April</option>
            <option value="5" <%= "5".equals(request.getParameter("month")) ? "selected" : "" %>>May</option>
            <option value="6" <%= "6".equals(request.getParameter("month")) ? "selected" : "" %>>June</option>
            <option value="7" <%= "7".equals(request.getParameter("month")) ? "selected" : "" %>>July</option>
            <option value="8" <%= "8".equals(request.getParameter("month")) ? "selected" : "" %>>August</option>
            <option value="9" <%= "9".equals(request.getParameter("month")) ? "selected" : "" %>>September</option>
            <option value="10" <%= "10".equals(request.getParameter("month")) ? "selected" : "" %>>October</option>
            <option value="11" <%= "11".equals(request.getParameter("month")) ? "selected" : "" %>>November</option>
            <option value="12" <%= "12".equals(request.getParameter("month")) ? "selected" : "" %>>December</option>
            </select>
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-year" class="form-label">Year</label>
            <input type="number" id="compliance-year" name="year" class="form-control" min="2000" max="2100"
                   value="<%= request.getParameter("year") == null ? String.valueOf(java.time.Year.now()) : esc(request.getParameter("year")) %>" required>
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-school_id" class="form-label">School ID (optional)</label>
            <input type="number" class="form-control" id="compliance-school_id" name="school_id" min="1">
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-region" class="form-label">Region (optional)</label>
            <input type="text" class="form-control" id="compliance-region" name="region" maxlength="45">
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-assessment_result" class="form-label">Result</label>
            <select class="form-select" id="compliance-assessment_result" name="assessment_result">
                <option value="">All</option>
                <option value="Pass">Pass</option>
                <option value="Fail">Fail</option>
            </select>
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-prevAssess_date" class="form-label">Previous assessment date (optional)</label>
            <input type="date" class="form-control" id="compliance-prevAssess_date" name="prevAssess_date">
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-newAssess_date" class="form-label">New assessment date (optional)</label>
            <input type="date" class="form-control" id="compliance-newAssess_date" name="newAssess_date">
        </div>
        <div class="col-sm-6 col-lg-3">
            <label for="compliance-group_by" class="form-label">Group by</label>
            <select id="compliance-group_by" name="group_by" class="form-select">
                <option value="school">School</option>
                <option value="region">Region</option>
            </select>
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-primary" <%= complianceReady ? "" : "disabled" %>>Generate</button>
        </div>
    </form>
<div class="table-responsive">
    <table class="table table-striped">
        <thead><tr><th scope="col">School or region</th><th scope="col">Pass</th><th scope="col">Fail</th></tr></thead>
        <tbody>
        <% for (Map<String, Object> row : rowsOf(request, "complianceRows")) { %>
            <tr><td><%= esc(row.get("group_name")) %></td><td><%= esc(row.get("pass_count")) %></td><td><%= esc(row.get("fail_count")) %></td></tr>
        <% } %>
        <% if (rowsOf(request, "complianceRows").isEmpty()) { %>
            <tr><td colspan="3" class="text-center text-body-secondary">No report data to show.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</div>
</div>

<%@ include file="/WEB-INF/jspf/footer.jspf" %>
