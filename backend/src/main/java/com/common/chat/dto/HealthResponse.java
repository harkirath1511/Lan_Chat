package com.common.chat.dto;

import java.time.Instant;

public class HealthResponse {
    private String status;
    private String version;
    private Instant timestamp;

    public HealthResponse() {
    }

    public HealthResponse(String status, String version) {
        this.status = status;
        this.version = version;
        this.timestamp = Instant.now();
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getVersion() {
        return version;
    }

    public void setVersion(String version) {
        this.version = version;
    }

    public Instant getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Instant timestamp) {
        this.timestamp = timestamp;
    }
}
