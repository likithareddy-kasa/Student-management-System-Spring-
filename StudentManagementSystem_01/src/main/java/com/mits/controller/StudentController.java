package com.mits.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
//import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mits.model.Student;
import com.mits.service.StudentService;
//import com.sun.tools.javac.util.List;
import java.util.List;
@Controller
public class StudentController {
@Autowired
private StudentService service;
@RequestMapping("/")
public String home() {
	return "Dashboard";
}
@RequestMapping("/register")
public String registerstudent() 
{
	return "Register";
	
}
@RequestMapping("/save")
public ModelAndView saveStudent(@ModelAttribute Student student) {
	Student s1=service.saveStudent(student);
	ModelAndView mav=new ModelAndView("sucess");
	mav.addObject("student","Student Registered successfully..");
	return mav;
}
@RequestMapping("/students")
public ModelAndView viewAllStudents(){
	List<Student> students=service.viewAllStudents();
	ModelAndView mav=new ModelAndView("viewAllStudents");
	mav.addObject("students",students);
	return mav;
}
@RequestMapping("/editStudent")
public ModelAndView editStudent(@RequestParam Integer id){
Student student=service.editStudent(id);
ModelAndView mav=new ModelAndView("editStudent");
mav.addObject("student",student);
return mav;
}


@RequestMapping("/updateStudent")
public ModelAndView updateStudent(@ModelAttribute Student student){
Student students=service.saveStudent(student);
ModelAndView mav=new ModelAndView("redirect:/students");
mav.addObject("students",students);
return mav;
}
@RequestMapping("/deleteStudent")
public ModelAndView deleteStudent(@RequestParam Integer id) {

    service.deleteById(id);
    ModelAndView mav=new ModelAndView("redirect:/students");
    return mav;
}
@RequestMapping("/search")
public String openSearchPage() {
    return "searchStudent";
}
@RequestMapping("/searchStudent")
public ModelAndView searchStudent(@RequestParam("id") Integer id) {

    Student student = service.findById(id);

    ModelAndView mav = new ModelAndView("viewStudent");
    mav.addObject("student", student);

    return mav;
}
@RequestMapping("/courses")
public ModelAndView manageCourses() {

    ModelAndView mav = new ModelAndView("courses");

    return mav;
}

}
