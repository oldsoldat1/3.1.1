package com.example.springboot_rest.controllers;

import com.example.springboot_rest.entity.Employee;
import com.example.springboot_rest.services.EmployeeServices;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class EmployeeController {

    private EmployeeServices employeeService;

    @Autowired
    @Qualifier("employeeService")
    public void setEmployeeService(EmployeeServices employeeService) {
        this.employeeService = employeeService;
    }

    @GetMapping("/")
    public String home() {
        return "index";
    }

    @GetMapping("/employee")
    public String allEmployee(Model model) {
        model.addAttribute("employee", new Employee());
        model.addAttribute("listEmployee", this.employeeService.getAllEmployees());
        return "employee";
    }

    @PostMapping("/employee/add")
    public String addEmployee(@ModelAttribute("employee") Employee employee) {
        if (employee.getId() == null || employee.getId() == 0) {
            this.employeeService.addEmployee(employee);
        } else {
            this.employeeService.updateEmployee(employee);
        }
        return "redirect:/employee?success=true";
    }

    @GetMapping("/remove")
    public String removeEmployee(@RequestParam("id") int id) {
        this.employeeService.removeEmployee(id);
        return "redirect:/employee";
    }

    @GetMapping("/edit")
    public String editEmployee(@RequestParam("id") int id, Model model) {
        Employee employee = this.employeeService.getEmployee(id);
        model.addAttribute("employee", employee);
        model.addAttribute("listEmployee", this.employeeService.getAllEmployees());
        return "employee";
    }

    @GetMapping("/employeeData")
    public String employeeData(@RequestParam("id") int id, Model model) {
        model.addAttribute("employee", this.employeeService.getEmployee(id));
        return "employeeData";
    }
}