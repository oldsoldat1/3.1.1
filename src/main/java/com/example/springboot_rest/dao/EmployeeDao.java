package com.example.springboot_rest.dao;


import com.example.springboot_rest.entity.Employee;

import java.util.List;

public interface EmployeeDao {

    void addEmployee(Employee employee);
    void updateEmployee(Employee employee);
    void removeEmployee(int id);
    Employee getEmployee(int id);
    List<Employee> getAllEmployees();

}
