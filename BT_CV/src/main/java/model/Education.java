package model;

public class Education {
    private String school;
    private String major;
    private String period;
    private String result;

    public Education(String school, String major, String period, String result) {
        this.school = school;
        this.major = major;
        this.period = period;
        this.result = result;
    }

    public String getSchool() { return school; }
    public void setSchool(String school) { this.school = school; }

    public String getMajor() { return major; }
    public void setMajor(String major) { this.major = major; }

    public String getPeriod() { return period; }
    public void setPeriod(String period) { this.period = period; }

    public String getResult() { return result; }
    public void setResult(String result) { this.result = result; }
}
