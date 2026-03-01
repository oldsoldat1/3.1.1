package com.example.springboot_rest.services;


import com.example.springboot_rest.entity.Employee;

import java.util.List;

public interface EmployeeServices {
    void addEmployee(Employee employee);
    void updateEmployee(Employee employee);
    void removeEmployee(int id);
    Employee getEmployee(int id);
    List<Employee> getAllEmployees();
}
