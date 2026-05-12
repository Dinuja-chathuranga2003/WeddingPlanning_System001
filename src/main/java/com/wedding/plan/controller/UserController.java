package com.wedding.plan.controller;

import com.wedding.plan.service.FileService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

    private final FileService fileService = new FileService();

    @GetMapping("/login")
    public String showLoginPage(HttpSession session) {
        session.invalidate();
        return "login";
    }

    @PostMapping("/doLogin")
    public String login(@RequestParam String email, @RequestParam String password, HttpSession session) {
        if (fileService.checkUser(email, password)) {
            session.setAttribute("loggedUser", email.trim());

            // This ensures the login event is SAVED to a file
            fileService.logLogin(email.trim());

            return "redirect:/home";
        }
        return "redirect:/login?error";
    }

    @GetMapping("/register")
    public String showRegister() { return "register"; }

    @PostMapping("/doRegister")
    public String register(@RequestParam String email, @RequestParam String password, @RequestParam String role) {
        // Strict formatting: NO spaces around commas
        String data = email.trim() + "," + password.trim() + "," + role.trim();
        fileService.writeUserData(data);
        return "redirect:/login";
    }

    @GetMapping("/home")
    public String goHome(HttpSession session, Model model) {
        String email = (String) session.getAttribute("loggedUser");
        if (email == null) return "redirect:/login";

        String role = fileService.getUserRole(email);
        model.addAttribute("loggedUser", email);
        model.addAttribute("userRole", role);

        if ("Vendor".equalsIgnoreCase(role)) {
            model.addAttribute("vendorServices", fileService.getServicesByVendor(email));
        } else {
            model.addAttribute("serviceList", fileService.getAllServices());
        }
        return "dashboard";
    }

    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        String email = (String) session.getAttribute("loggedUser");
        if (email == null) return "redirect:/login";

        String role = fileService.getUserRole(email);
        model.addAttribute("loggedUser", email);
        model.addAttribute("userRole", role);
        model.addAttribute("count", fileService.getServicesByVendor(email).size());
        return "profile";
    }
}