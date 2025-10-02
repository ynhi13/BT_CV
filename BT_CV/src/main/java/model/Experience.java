package model;

import java.util.List;

public class Experience {
    private String company;
    private String position;
    private String period;
    private List<String> details;

    public Experience(String company, String position, String period, List<String> details) {
        this.company = company;
        this.position = position;
        this.period = period;
        this.details = details;
    }

    public String getCompany() { return company; }
    public void setCompany(String company) { this.company = company; }

    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }

    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }

    public List<String> getDetails() { return details; }
    public void setDetails(List<String> details) { this.details = details; }
}
