package com.mits.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

//import com.mits.controller.List;
import com.mits.model.Student;
import com.mits.repository.StudentRepository;
import java.util.List;
import java.util.Optional;
@Service
public class StudentService {
	@Autowired
private StudentRepository repo;

	public Student saveStudent(Student student) {
		// TODO Auto-generated method stub
		return repo.save(student);
	}

	public  List<Student> viewAllStudents() {
		// TODO Auto-generated method stub
		return repo.findAll();
	}

	public Student editStudent(Integer id) {
		// TODO Auto-generated method stub
		Optional<Student> student=repo.findById(id);
		
		return student.get() ;
	}

	public void deleteStudent(Integer id) {
	    repo.deleteById(id);
	}

	public void deleteById(Integer id) {
		// TODO Auto-generated method stub
		repo.deleteById(id);
		
	}
	
	public Student findById(Integer id) {
		// TODO Auto-generated method stub
		return repo.findById(id).orElse(null);
	}


}
