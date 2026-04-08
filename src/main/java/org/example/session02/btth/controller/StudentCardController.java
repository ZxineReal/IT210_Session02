package org.example.session02.btth.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/student-card")
public class StudentCardController {
    @GetMapping
    public void studentCard(){

    }
}
