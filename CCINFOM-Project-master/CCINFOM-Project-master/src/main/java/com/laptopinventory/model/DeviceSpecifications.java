package com.laptopinventory.model;

public class DeviceSpecifications {

    private int deviceId;
    private int ramCap;
    private int storage;
    private String processor;
    private String os;

    public DeviceSpecifications(
            int deviceId,
            int ramCap,
            int storage,
            String processor,
            String os
    ) {
        this.deviceId = deviceId;
        this.ramCap = ramCap;
        this.storage = storage;
        this.processor = processor;
        this.os = os;
    }

    public int getDeviceId() {
        return deviceId;
    }

    public int getRamCap() {
        return ramCap;
    }

    public int getStorage() {
        return storage;
    }

    public String getProcessor() {
        return processor;
    }

    public String getOs() {
        return os;
    }
}
