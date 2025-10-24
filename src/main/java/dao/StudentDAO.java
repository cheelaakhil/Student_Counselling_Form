package dao;

import java.util.*;

import beans.StudentInformation;

public interface StudentDAO {
	boolean addStudent(StudentInformation student);
	List<StudentInformation> getAllStudents();
}
