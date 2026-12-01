package com.laptopinventory.model;

import java.time.LocalDate;

public class Assessment {

    private int assessId;
    private LocalDate prevAssessDate;
    private LocalDate newAssessDate;
    private int deviceId;
    private int requiredRamCap;
    private int requiredStorage;
    private String requiredProcessor;
    private String requiredOs;
    private String assessmentResult;

    public Assessment(
            int assessId,
            LocalDate prevAssessDate,
            LocalDate newAssessDate,
            int deviceId,
            int requiredRamCap,
            int requiredStorage,
            String requiredProcessor,
            String requiredOs,
            String assessmentResult
    ) {
        this.assessId = assessId;
        this.prevAssessDate = prevAssessDate;
        this.newAssessDate = newAssessDate;
        this.deviceId = deviceId;
        this.requiredRamCap = requiredRamCap;
        this.requiredStorage = requiredStorage;
        this.requiredProcessor = requiredProcessor;
        this.requiredOs = requiredOs;
        this.assessmentResult = assessmentResult;
    }

    public int getAssessId() {
        return assessId;
    }

    public void setAssessId(int assessId) {
        this.assessId = assessId;
    }

    public LocalDate getPrevAssessDate() {
        return prevAssessDate;
    }

    public void setPrevAssessDate(LocalDate prevAssessDate) {
        this.prevAssessDate = prevAssessDate;
    }

    public LocalDate getNewAssessDate() {
        return newAssessDate;
    }

    public void setNewAssessDate(LocalDate newAssessDate) {
        this.newAssessDate = newAssessDate;
    }

    public int getDeviceId() {
        return deviceId;
    }

    public void setDeviceId(int deviceId) {
        this.deviceId = deviceId;
    }

    public int getRequiredRamCap() {
        return requiredRamCap;
    }

    public void setRequiredRamCap(int requiredRamCap) {
        this.requiredRamCap = requiredRamCap;
    }

    public int getRequiredStorage() {
        return requiredStorage;
    }

    public void setRequiredStorage(int requiredStorage) {
        this.requiredStorage = requiredStorage;
    }

    public String getRequiredProcessor() {
        return requiredProcessor;
    }

    public void setRequiredProcessor(String requiredProcessor) {
        this.requiredProcessor = requiredProcessor;
    }

    public String getRequiredOs() {
        return requiredOs;
    }

    public void setRequiredOs(String requiredOs) {
        this.requiredOs = requiredOs;
    }

    public String getAssessmentResult() {
        return assessmentResult;
    }

    public void setAssessmentResult(String assessmentResult) {
        this.assessmentResult = assessmentResult;
    }
}
