package model;

import java.util.List;

public class Activity {
    private String organization;
    private String role;
    private String period;
    private List<String> details;

    public Activity(String organization, String role, String period, List<String> details) {
        this.organization = organization;
        this.role = role;
        this.period = period;
        this.details = details;
    }

    public String getOrganization() { return organization; }
    public void setOrganization(String organization) { this.organization = organization; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }

    public List<String> getDetails() { return details; }
    public void setDetails(List<String> details) { this.details = details; }
}
