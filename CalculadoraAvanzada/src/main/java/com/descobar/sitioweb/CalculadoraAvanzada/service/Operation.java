package com.descobar.sitioweb.CalculadoraAvanzada.service;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import java.util.Map;

public interface Operation {
    boolean supports(String category);
    CalculationResult process(String operation, Map<String, String> params);
}
