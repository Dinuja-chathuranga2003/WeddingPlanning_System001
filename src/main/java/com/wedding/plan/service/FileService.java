package com.wedding.plan.service;

import java.io.*;
import java.util.*;
import java.text.SimpleDateFormat;

public class FileService {

    private final String USER_FILE = "users.txt";
    private final String SERVICE_FILE = "services.txt";
    private final String LOG_FILE = "login_log.txt";

    // Standard write method with explicit flush
    private void writeToFile(String filename, String data) {
        try (FileWriter fw = new FileWriter(filename, true);
             BufferedWriter bw = new BufferedWriter(fw);
             PrintWriter out = new PrintWriter(bw)) {
            out.println(data);
            out.flush(); // Forces the OS to write to disk immediately
        } catch (IOException e) {
            System.err.println("Error writing to " + filename + ": " + e.getMessage());
        }
    }

    public void writeUserData(String data) {
        writeToFile(USER_FILE, data);
    }

    public void writeServiceData(String data) {
        writeToFile(SERVICE_FILE, data);
    }

    // New: Proof that the system is writing to a file upon login
    public void logLogin(String email) {
        String time = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
        writeToFile(LOG_FILE, "SUCCESSFUL LOGIN: " + email + " at " + time);
    }

    public boolean checkUser(String email, String password) {
        File file = new File(USER_FILE);
        if (!file.exists()) return false;

        try (BufferedReader br = new BufferedReader(new FileReader(USER_FILE))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (line.trim().isEmpty()) continue;
                String[] details = line.split(",");
                if (details.length >= 2) {
                    if (details[0].trim().equalsIgnoreCase(email.trim()) &&
                            details[1].trim().equals(password.trim())) {
                        return true;
                    }
                }
            }
        } catch (IOException e) { return false; }
        return false;
    }

    public String getUserRole(String email) {
        try (BufferedReader br = new BufferedReader(new FileReader(USER_FILE))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] details = line.split(",");
                if (details[0].trim().equalsIgnoreCase(email.trim())) return details[2].trim();
            }
        } catch (IOException e) { return "Couple"; }
        return "Couple";
    }

    public List<String[]> getServicesByVendor(String email) {
        List<String[]> list = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(SERVICE_FILE))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] s = line.split(",");
                if (s.length >= 3 && s[0].trim().equalsIgnoreCase(email.trim())) list.add(s);
            }
        } catch (IOException e) {}
        return list;
    }

    public List<String[]> getAllServices() {
        List<String[]> list = new ArrayList<>();
        try (BufferedReader br = new BufferedReader(new FileReader(SERVICE_FILE))) {
            String line;
            while ((line = br.readLine()) != null) {
                String[] s = line.split(",");
                if (s.length >= 3) list.add(s);
            }
        } catch (IOException e) {}
        return list;
    }
}
