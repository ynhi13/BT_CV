package model;

import java.util.List;

public class Hobby {
    private String category;
    private List<String> details;

    public Hobby(String category, List<String> details) {
        this.category = category;
        this.details = details;
    }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public List<String> getDetails() { return details; }
    public void setDetails(List<String> details) { this.details = details; }
}
