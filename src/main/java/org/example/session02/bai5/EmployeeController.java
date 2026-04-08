package org.example.session02.bai5;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class EmployeeController {

    private final EmployeeService service;

    public EmployeeController(EmployeeService service){
        this.service = service;
    }

    @GetMapping("/employees")
    public String employees(HttpSession session, Model model){

        if(session.getAttribute("loggedUser")==null)
            return "redirect:/login";

        model.addAttribute("employees", service.getEmployees());
        model.addAttribute("totalTech", service.totalSalaryTech());

        return "employees";
    }

    @GetMapping("/employees/{code}")
    public String detail(
            @PathVariable String code,
            HttpSession session,
            Model model){

        if(session.getAttribute("loggedUser")==null)
            return "redirect:/login";

        model.addAttribute("employee", service.findByCode(code));

        return "employee-detail";
    }
}