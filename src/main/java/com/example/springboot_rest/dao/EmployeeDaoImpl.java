package com.example.springboot_rest.dao;


import com.example.springboot_rest.entity.Employee;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class EmployeeDaoImpl implements EmployeeDao {

    @PersistenceContext
    private EntityManager entityManager;


    @Override
    public void addEmployee(Employee employee) {
        entityManager.persist(employee);

    }

    @Override
    public void updateEmployee(Employee employee) {
        entityManager.merge(employee);

    }

    @Override
    public void removeEmployee(int id) {
        Employee employee = getEmployee(id);
        if (employee != null) {
            entityManager.remove(employee);
        }
    }

    @Override
    public Employee getEmployee(int id) {
        return entityManager.find(Employee.class, id);
    }

    @Override
   public List<Employee> getAllEmployees() {
        return entityManager.createQuery("from Employee", Employee.class).getResultList();
    }
}
