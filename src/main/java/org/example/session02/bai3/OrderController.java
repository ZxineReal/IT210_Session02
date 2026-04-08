package org.example.session02.bai3;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Arrays;
import java.util.Date;
import java.util.List;

@Controller
public class OrderController {

    @GetMapping("/orders")
    public String orders(
            HttpSession session,
            Model model,
            ServletContext application
    ) {

        if(session.getAttribute("loggedUser") == null){
            return "redirect:/login";
        }

        List<Order> orders = Arrays.asList(
                new Order("OD01", "Laptop", 15000000, new Date()),
                new Order("OD02", "Chuột", 300000, new Date()),
                new Order("OD03", "Bàn phím", 800000, new Date())
        );

        model.addAttribute("orders", orders);

        synchronized (this) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if(count == null) count = 0;
            application.setAttribute("totalViewCount", ++count);
        }

        return "orders";
    }
}