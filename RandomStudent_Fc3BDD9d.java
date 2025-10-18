public class RandomStudent_Fc3BDD9d {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudent_Fc3BDD9d(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public RandomStudent_Fc3BDD9d() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("Invalid age: " + age);
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性检查
            this.gpa = gpa;
        } else {
            System.out.println("Invalid GPA: " + gpa + " (should be between 0.0 and 4.0)");
        }
    }

    // 其他有用的方法
    public void displayInfo() {
        System.out.println("=== Student Information ===");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("===========================");
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.0) {
            return "Average";
        } else {
            return "Needs Improvement";
        }
    }

    public void study(int hours) {
        System.out.println(name + " studied for " + hours + " hours.");
        // 简单模拟学习对GPA的影响
        if (hours > 10) {
            System.out.println("Great effort! GPA might improve.");
        } else if (hours > 5) {
            System.out.println("Good studying session.");
        } else {
            System.out.println("Need to study more for better results.");
        }
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        RandomStudent_Fc3BDD9d student1 = new RandomStudent_Fc3BDD9d("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        RandomStudent_Fc3BDD9d student2 = new RandomStudent_Fc3BDD9d();

        // 显示学生信息
        student1.displayInfo();

        // 测试方法
        System.out.println("Is " + student1.getName() + " an excellent student? " + student1.isExcellentStudent());
        System.out.println(student1.getName() + "'s status: " + student1.getStudentStatus());

        // 学习方法测试
        student1.study(8);

        // 使用setter方法更新信息
        student2.setName("Bob Smith");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("Mathematics");
        student2.setGpa(3.2);

        student2.displayInfo();
        System.out.println("Is " + student2.getName() + " an excellent student? " + student2.isExcellentStudent());
        System.out.println(student2.toString());
    }
}