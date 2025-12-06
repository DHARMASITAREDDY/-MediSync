package com.hospital.model;

/**
 * Patient Model class
 * Represents a patient entity with id, name, age, gender, and contact details.
 */
public class Patient {

    private int id;
    private String name;
    private int age;
    private String gender;
    private String contact;

    // --- Constructors ---
    
    // Default constructor
    public Patient() {}

    // Constructor without ID (used before saving into DB)
    public Patient(String name, int age, String gender, String contact) {
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.contact = contact;
    }

    // Constructor with ID (used when fetching from DB)
    public Patient(int id, String name, int age, String gender, String contact) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.gender = gender;
        this.contact = contact;
    }

    // --- Getters and Setters ---
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getContact() {
        return contact;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    // --- To String (for debugging) ---
    @Override
    public String toString() {
        return "Patient [id=" + id + ", name=" + name + ", age=" + age 
                + ", gender=" + gender + ", contact=" + contact + "]";
    }
}
