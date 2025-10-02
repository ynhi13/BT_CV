package controller;

import model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet("/cv")
public class CVServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Person p = new Person();

        p.setFullName("TRƯƠNG NGỌC Ý NHI");
        p.setTitle("Nhân viên Phân tích Kinh doanh");
        p.setDob("13/10/2004");
        p.setEmail("nhitruong043@gmail.com");
        p.setPhone("0374685406");
        p.setAddress("68A kiệt 7 Ưng Bình, Vỹ Dạ, TP. Huế");
        p.setFacebook("Nhi Trương");
        p.setGender("Nữ");
        p.setAvatar("avata.jpg"); // đặt file avata.jpg trong WebContent
        p.setObjective("Với nền tảng kiến thức Công nghệ thông tin và tinh thần ham học hỏi, tôi mong muốn được tham gia vào các dự án phần mềm thực tế để rèn luyện kỹ năng và tích lũy kinh nghiệm. Mục tiêu lâu dài là trở thành lập trình viên chuyên nghiệp, có khả năng xây dựng các giải pháp sáng tạo, góp phần nâng cao hiệu quả hoạt động của doanh nghiệp.");

        // Education
        List<Education> edus = new ArrayList<>();
        edus.add(new Education("Đại học Khoa học Huế", "Ngành Công nghệ thông tin", "09/2022 - 06/2026", "Tốt nghiệp loại Xuất sắc, GPA 3.6"));
        p.setEducation(edus);

        // Experience
        List<Experience> exps = new ArrayList<>();
        exps.add(new Experience("Cửa hàng ELLY", "Nhân viên bán hàng", "03/2024 - Hiện tại",
                Arrays.asList("Tư vấn, giải đáp thắc mắc qua điện thoại, email", "Viết bài quảng cáo sản phẩm qua Facebook, forum")));
        exps.add(new Experience("Công ty FPT", "Nhân viên thực tập", "06/2025 - 08/2025",
                Arrays.asList("Xây dựng hệ thống Nông nghiệp thông minh", "Rèn luyện teamwork, giải quyết vấn đề")));
        exps.add(new Experience("Cửa hàng Yến Ngân", "Nhân viên bán hàng", "06/2022 - 02/2024",
                Arrays.asList("Bán hàng trực tiếp trong & ngoài nước", "Quảng bá qua banner, poster, tờ rơi")));
        p.setExperience(exps);

        // Activities
        List<Activity> acts = new ArrayList<>();
        acts.add(new Activity("CLB Kỹ năng Lửa Xanh", "Phó Chủ nhiệm", "10/2022 - 10/2025",
                Arrays.asList("Tổ chức teambuilding, trò chơi nhỏ, trò chơi lớn,...", "Tập huấn Morse, Semaphore,...", "Hội trại: Lửa Thiêng, Sức trẻ Hương Vinh,...")));
        acts.add(new Activity("CLB Kỹ năng Du Khảo", "Nhóm trưởng", "6/2020 - 08/2021",
                Arrays.asList("Tổ chức teambuilding, trò chơi nhỏ, trò chơi lớn,...", "Tập huấn Morse, Semaphore,...", "Hội trại: Dã ngoại, Lý Tự Trọng,...")));
        p.setActivities(acts);

        // Skills (category + details)
        List<Skill> skills = new ArrayList<>();
        skills.add(new Skill("Tin học văn phòng", Arrays.asList("Sử dụng thành thạo các công cụ Word, Excel, PowerPoint.")));
        skills.add(new Skill("Tiếng Anh", Arrays.asList("Khả năng giao tiếp tiếng Anh ổn")));
        skills.add(new Skill("Tiếng Nhật", Arrays.asList("Khả năng giao tiếp tiếng Nhật ổn")));
        p.setSkills(skills);

        // Awards (grouped under period)
        List<Award> awards = new ArrayList<>();
        awards.add(new Award("2024 - 2025", Arrays.asList(
                "Phó Chủ nhiệm CLB Kỹ năng Lửa Xanh",
                "Bí thư Chi đoàn, Uỷ viên BCH Đoàn phường Vỹ Dạ",
                "Giải nhì Thủ lĩnh Sinh viên HUSC",
                "Giải ba Tranh biện Tài chính",
                "Giấy khen BCH Thành đoàn Huế năm 2023",
                "Giấy khen Hội Sinh viên Trường Đại học Khoa học Huế 2024 - 2025",
                "Giấy khen BCH Đoàn phường Vỹ Dạ năm 2024 - 2025."
        )));
        p.setAwards(awards);

        // Hobbies (category + list)
        List<Hobby> hobbies = new ArrayList<>();
        hobbies.add(new Hobby("Hoạt động tình nguyện", Arrays.asList(
                "Phát quà cho các hoàn cảnh khó khăn tại xã A Roằng, Hồng Vân,.. thị xã A Lưới.",
                "Phát quà trung thu cho các em thiếu nhi tại phường Vỹ Dạ.",
                "Gặp gỡ, thăm hỏi, động viên Người mẹ Việt Nam Anh hùng."
        )));
        hobbies.add(new Hobby("Du lịch", Arrays.asList("Khám phá những điều mới mẻ, thú vị ở những nơi đặt chân đến.")));
        hobbies.add(new Hobby("Bơi lội", Arrays.asList("Môn thể thao yêu thích và rèn luyện sức khoẻ.")));
        p.setHobbies(hobbies);

        req.setAttribute("person", p);
        // forward to JSP
        req.getRequestDispatcher("/cv.jsp").forward(req, resp);
    }
}
