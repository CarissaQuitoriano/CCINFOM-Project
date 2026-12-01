package com.laptopinventory.model;

import java.time.LocalDate;

public class MaintenanceRecord {

    private int maintenanceId;
    private int deviceId;
    private LocalDate dateChecked;
    private String problemDes;
    private String issueCategory;
    private String status;
    private LocalDate dateResolved;
    private String techServiceProvider;
    private String remarks;

    public MaintenanceRecord(
            int maintenanceId,
            int deviceId,
            LocalDate dateChecked,
            String problemDes,
            String issueCategory,
            String status,
            LocalDate dateResolved,
            String techServiceProvider,
            String remarks) {

        this.maintenanceId = maintenanceId;
        this.deviceId = deviceId;
        this.dateChecked = dateChecked;
        this.problemDes = problemDes;
        this.issueCategory = issueCategory;
        this.status = status;
        this.dateResolved = dateResolved;
        this.techServiceProvider = techServiceProvider;
        this.remarks = remarks;
    }

    public int getMaintenanceId() {
        return maintenanceId;
    }

    public int getDeviceId() {
        return deviceId;
    }

    public LocalDate getDateChecked() {
        return dateChecked;
    }

    public String getProblemDes() {
        return problemDes;
    }

    public String getIssueCategory() {
        return issueCategory;
    }

    public String getStatus() {
        return status;
    }

    public LocalDate getDateResolved() {
        return dateResolved;
    }

    public String getTechServiceProvider() {
        return techServiceProvider;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setMaintenanceId(int maintenanceId) {
        this.maintenanceId = maintenanceId;
    }

    public void setDeviceId(int deviceId) {
        this.deviceId = deviceId;
    }

    public void setDateChecked(LocalDate dateChecked) {
        this.dateChecked = dateChecked;
    }

    public void setProblemDes(String problemDes) {
        this.problemDes = problemDes;
    }

    public void setIssueCategory(String issueCategory) {
        this.issueCategory = issueCategory;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setDateResolved(LocalDate dateResolved) {
        this.dateResolved = dateResolved;
    }

    public void setTechServiceProvider(String techServiceProvider) {
        this.techServiceProvider = techServiceProvider;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }
}
