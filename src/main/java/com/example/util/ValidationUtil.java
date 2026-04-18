package com.example.util;

import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import jakarta.validation.ValidatorFactory;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;

/**
 * Utilitaire pour la validation Bean Validation (JSR-380)
 */
public class ValidationUtil {

    private static final ValidatorFactory factory = Validation.buildDefaultValidatorFactory();
    private static final Validator validator = factory.getValidator();

    /**
     * Valide un objet et retourne une map champ → message d'erreur
     */
    public static <T> Map<String, String> validate(T object) {
        Map<String, String> errors = new HashMap<>();
        Set<ConstraintViolation<T>> violations = validator.validate(object);
        for (ConstraintViolation<T> v : violations) {
            errors.put(v.getPropertyPath().toString(), v.getMessage());
        }
        return errors;
    }

    /**
     * Retourne true si l'objet est valide
     */
    public static <T> boolean isValid(T object) {
        return validator.validate(object).isEmpty();
    }
}
