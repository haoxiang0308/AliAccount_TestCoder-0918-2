/**
 * 学生信息类
 */
public class StudentInfo_7293 {

    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private double gpa;

    // 构造函数
    public StudentInfo_7293(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
    }

    // Getter 和 Setter 方法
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

    public String getStudentId() {
        return studentId;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 介绍学生信息的方法
    public void introduce() {
        System.out.println("大家好，我是 " + this.name + "，今年 " + this.age + " 岁，学号是 " + this.studentId + "，GPA 是 " + this.gpa + "。");
    }

    // 判断学生是否为优秀学生的方法 (GPA > 3.5)
    public boolean isExcellentStudent() {
        return this.gpa > 3.5;
    }

    // 主方法，用于测试
    public static void main(String[] args) {
        StudentInfo_7293 student = new StudentInfo_7293("张三", 20, "2025010001", 3.8);
        student.introduce();
        if (student.isExcellentStudent()) {
            System.out.println("这是一位优秀学生！");
        } else {
            System.out.println("成绩有待提高。");
        }
    }
}