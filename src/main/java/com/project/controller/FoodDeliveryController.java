package com.project.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class FoodDeliveryController {

    @GetMapping("/")
    public String rootPage() {
        return "home"; // loads home.jsp
    }

}