/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Toliman
 */
public class Category {
    public int id;
    public String name;
    public Integer parent_id;

    public Category(int id, String name, Integer parent_id) {
        this.id = id;
        this.name = name;
        this.parent_id = parent_id;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public Integer getParent_id() {
        return parent_id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setParent_id(Integer parent_id) {
        this.parent_id = parent_id;
    }
    
}
