import java.util.ArrayList;
import java.util.List;

public class Student {

    // Private fields to store student information
    private String name;
    private int age;
    private String studentId;
    private List<Double> grades;

    // Constructor
    public Student(String name, int age, String studentId) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.grades = new ArrayList<>();
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public List<Double> getGrades() {
        return new ArrayList<>(grades); // Return a copy to maintain encapsulation
    }

    // Setter method for name (example of a setter)
    public void setName(String name) {
        this.name = name;
    }

    // Method to add a grade
    public void addGrade(double grade) {
        if (grade >= 0.0 && grade <= 100.0) {
            grades.add(grade);
        } else {
            System.out.println("Invalid grade. Grade must be between 0.0 and 100.0");
        }
    }

    // Method to calculate the average grade
    public double calculateAverageGrade() {
        if (grades.isEmpty()) {
            return 0.0;
        }
        double sum = 0.0;
        for (double grade : grades) {
            sum += grade;
        }
        return sum / grades.size();
    }

    // Method to display student information
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", averageGrade=" + calculateAverageGrade() +
                '}';
    }

    // Main method for testing
    public static void main(String[] args) {
        Student student1 = new Student("Alice Johnson", 20, "S001");
        student1.addGrade(85.5);
        student1.addGrade(92.0);
        student1.addGrade(78.5);

        System.out.println(student1);

        Student student2 = new Student("Bob Smith", 22, "S002");
        student2.addGrade(90.0);
        student2.addGrade(88.0);

        System.out.println(student2);
    }
}