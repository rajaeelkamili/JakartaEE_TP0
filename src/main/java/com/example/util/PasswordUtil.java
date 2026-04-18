package com.example.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

/**
 * Utilitaire pour le hachage des mots de passe (SHA-256 + sel)
 * Note : En production, utiliser BCrypt (Spring Security ou jBCrypt)
 */
public class PasswordUtil {

    private static final SecureRandom random = new SecureRandom();

    /**
     * Hache un mot de passe avec un sel aléatoire
     * Format stocké : sel:hash
     */
    public static String hashPassword(String password) {
        byte[] salt = new byte[16];
        random.nextBytes(salt);
        String saltStr = Base64.getEncoder().encodeToString(salt);
        String hash = sha256(saltStr + password);
        return saltStr + ":" + hash;
    }

    /**
     * Vérifie un mot de passe contre le hash stocké
     */
    public static boolean checkPassword(String password, String stored) {
        if (stored == null || !stored.contains(":")) return false;
        String[] parts = stored.split(":", 2);
        String saltStr = parts[0];
        String expectedHash = parts[1];
        String actualHash = sha256(saltStr + password);
        return expectedHash.equals(actualHash);
    }

    private static String sha256(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(input.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 non disponible", e);
        }
    }
}
