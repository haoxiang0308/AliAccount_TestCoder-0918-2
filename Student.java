public class Student {
    // Fields for student information
    private String name;
    private int age;
    private String id;
    private double gpa;

    // Constructor
    public Student(String name, int age, String id, double gpa) {
        this.name = name;
        this.age = age;
        this.id = id;
        this.gpa = gpa;
    }

    // Getter methods
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getId() {
        return id;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter methods
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) { // Basic validation
            this.age = age;
        }
    }

    public void setId(String id) {
        this.id = id;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // Basic validation
            this.gpa = gpa;
        }
    }

    // Method to display student information
    public void displayInfo() {
        System.out.println("Student Information:");
        System.out.println("Name: " + this.name);
        System.out.println("Age: " + this.age);
        System.out.println("ID: " + this.id);
        System.out.println("GPA: " + this.gpa);
    }

    // Main method for testing
    public static void main(String[] args) {
        Student student1 = new Student("Alice Johnson", 20, "S12345", 3.8);
        student1.displayInfo();

        student1.setGpa(3.9);
        System.out.println("\nAfter updating GPA:");
        student1.displayInfo();
    }
}