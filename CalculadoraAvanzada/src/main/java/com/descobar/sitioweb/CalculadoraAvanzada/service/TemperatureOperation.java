package com.descobar.sitioweb.CalculadoraAvanzada.service;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import java.util.Map;

public class TemperatureOperation implements Operation {
    @Override public boolean supports(String category) { return "temp".equalsIgnoreCase(category); }

    @Override
    public CalculationResult process(String operation, Map<String, String> params) {
        double t = CalculatorService.parseRequiredDouble(params, "t");
        return switch (operation) {
            case "c2f" -> CalculationResult.ok((t * 9/5) + 32, t + " °C → °F");
            case "f2c" -> CalculationResult.ok((t - 32) * 5/9, t + " °F → °C");
            case "c2k" -> {
                double k = t + 273.15;
                if (k < 0) throw new IllegalArgumentException("Temperatura por debajo del cero absoluto.");
                yield CalculationResult.ok(k, t + " °C → K");
            }
            case "k2c" -> {
                if (t < 0) throw new IllegalArgumentException("Temperatura Kelvin no puede ser negativa.");
                yield CalculationResult.ok(t - 273.15, t + " K → °C");
            }
            default -> throw new IllegalArgumentException("Conversión de temperatura no válida: " + operation);
        };
    }
}
