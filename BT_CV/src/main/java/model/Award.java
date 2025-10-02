package model;

import java.util.List;

public class Award {
    private String period; // e.g. "2024 - 2025"
    private List<String> titles;

    public Award(String period, List<String> titles) {
        this.period = period;
        this.titles = titles;
    }

    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }

    public List<String> getTitles() { return titles; }
    public void setTitles(List<String> titles) { this.titles = titles; }
}
