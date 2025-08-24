package com.descobar.sitioweb.CalculadoraAvanzada.service;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import java.util.Map;

public class TrigonometricOperation implements Operation {
    @Override public boolean supports(String category) { return "trig".equalsIgnoreCase(category); }

    @Override
    public CalculationResult process(String operation, Map<String, String> params) {
        double angleDeg = CalculatorService.parseRequiredDouble(params, "x");
        double rad = Math.toRadians(angleDeg);
        return switch (operation) {
            case "sin" -> CalculationResult.ok(Math.sin(rad), "sin(" + angleDeg + "°)");
            case "cos" -> CalculationResult.ok(Math.cos(rad), "cos(" + angleDeg + "°)");
            case "tan" -> {
                double t = Math.tan(rad);
                if (Double.isInfinite(t) || Math.abs(Math.cos(rad)) < 1e-15)
                    throw new IllegalArgumentException("Tangente no definida para ese ángulo.");
                yield CalculationResult.ok(t, "tan(" + angleDeg + "°)");
            }
            case "cot" -> {
                double t = Math.tan(rad);
                if (Math.abs(t) < 1e-15)
                    throw new IllegalArgumentException("Cotangente no definida (tan=0).");
                yield CalculationResult.ok(1.0 / t, "cot(" + angleDeg + "°)");
            }
            default -> throw new IllegalArgumentException("Operación trigonométrica no válida: " + operation);
        };
    }
}

