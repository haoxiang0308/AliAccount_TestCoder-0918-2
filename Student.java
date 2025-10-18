public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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
        if (age > 0) { // 年龄必须为正数
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA应该在0.0到4.0之间
            this.gpa = gpa;
        }
    }
    
    // 学生行为方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }
    
    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }
    
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
    }
    
    // 判断学生是否为优秀学生（GPA大于3.5）
    public boolean isExcellentStudent() {
        return gpa > 3.5;
    }
    
    // 重写toString方法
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
        Student student1 = new Student("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        Student student2 = new Student("Bob Smith", 19, "S002", "Mathematics", 3.2);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        student2.displayInfo();
        
        // 测试学生行为
        student1.study("Java Programming");
        student1.takeExam("Data Structures");
        
        // 检查是否为优秀学生
        System.out.println(student1.getName() + " is excellent student: " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " is excellent student: " + student2.isExcellentStudent());
        
        // 测试toString方法
        System.out.println("\nUsing toString method:");
        System.out.println(student1);
        System.out.println(student2);
    }
}