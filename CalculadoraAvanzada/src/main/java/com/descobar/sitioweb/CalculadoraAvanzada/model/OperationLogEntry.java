package com.descobar.sitioweb.CalculadoraAvanzada.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public final class OperationLogEntry {
    private final LocalDateTime timestamp;
    private final String category;        // arit | trig | temp
    private final String expression;      // p.ej. "10 + 5" o "sin(30°)"
    private final String resultOrError;   // valor numérico o "ERROR: ... "
    private final boolean success;

    // Constructor completo (todos los campos)
    public OperationLogEntry(LocalDateTime timestamp, String category,
                             String expression, String resultOrError, boolean success) {
        this.timestamp = timestamp;
        this.category = category;
        this.expression = expression;
        this.resultOrError = resultOrError;
        this.success = success;
    }

    // Fábricas convenientes
    public static OperationLogEntry ok(String category, String expression, double value) {
        return new OperationLogEntry(LocalDateTime.now(), category, expression, String.valueOf(value), true);
    }

    public static OperationLogEntry error(String category, String expression, String errorMsg) {
        return new OperationLogEntry(LocalDateTime.now(), category, expression, "ERROR: " + errorMsg, false);
    }

    // Getters
    public LocalDateTime getTimestamp() { return timestamp; }
    public String getCategory() { return category; }
    public String getExpression() { return expression; }
    public String getResultOrError() { return resultOrError; }
    public boolean isSuccess() { return success; }

    // (Opcional) formateo listo para JSP
    public String getTimestampFormatted() {
        return timestamp.format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
    }
}
