package com.example.springboot_rest.entity;


import jakarta.persistence.*;


@Entity
@Table(name = "employees", schema = "hospital")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_employee", nullable = false)
    private Integer id;

    @Column(name = "first_name_employee", nullable = false,  length = 100)
    private String firstNameEmployee;

    @Column(name = "second_name_employee", nullable = false)
    private String secondNameEmployee;

    @Column(name = "adress_employee", nullable = false)
    private String adressEmployee;

    @Column(name = "phone_number_employee", nullable = false, length = 11)
    private String phoneNumberEmployee;

    @Column(name = "hospital_site", nullable = false)
    private Integer hospitalSite;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getFirstNameEmployee() {
        return firstNameEmployee;
    }

    public void setFirstNameEmployee(String firstNameEmployee) {
        this.firstNameEmployee = firstNameEmployee;
    }

    public String getSecondNameEmployee() {
        return secondNameEmployee;
    }

    public void setSecondNameEmployee(String secondNameEmployee) {
        this.secondNameEmployee = secondNameEmployee;
    }

    public String getAdressEmployee() {
        return adressEmployee;
    }

    public void setAdressEmployee(String adressEmployee) {
        this.adressEmployee = adressEmployee;
    }

    public String getPhoneNumberEmployee() {
        return phoneNumberEmployee;
    }

    public void setPhoneNumberEmployee(String phoneNumberEmployee) {
        this.phoneNumberEmployee = phoneNumberEmployee;
    }

    public Integer getHospitalSite() {
        return hospitalSite;
    }

    public void setHospitalSite(Integer hospitalSite) {
        this.hospitalSite = hospitalSite;
    }

}