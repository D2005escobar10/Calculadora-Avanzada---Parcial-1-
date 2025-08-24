package com.descobar.sitioweb.CalculadoraAvanzada.model;

public class CalculationResult {
    private final boolean success;
    private final String message;
    private final Double value;
    private final String expression;

    private CalculationResult(boolean success, String message, Double value, String expression) {
        this.success = success;
        this.message = message;
        this.value = value;
        this.expression = expression;
    }

    public static CalculationResult ok(Double value, String expression) {
        return new CalculationResult(true, null, value, expression);
    }

    public static CalculationResult error(String message) {
        return new CalculationResult(false, message, null, null);
    }

    public boolean isSuccess() { return success; }
    public String getMessage() { return message; }
    public Double getValue() { return value; }
    public String getExpression() { return expression; }

    // Alias para compatibilidad con código que usa estos nombres
    public boolean isOk() { return isSuccess(); }
    public String getError() { return getMessage(); }
}
