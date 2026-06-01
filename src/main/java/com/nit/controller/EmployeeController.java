package com.nit.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.nit.entity.Employee;
import com.nit.service.EmployeeService;

@Controller
public class EmployeeController {

	@Autowired
	EmployeeService service;

	@GetMapping("/")
	public String homeEmployee() {
		return "home";
	}

//	@GetMapping("/add")
//	public String SaveEmployee(Employee emp) {
//		service.addEmployee(emp);
//		return "add-employee";
//	

	@GetMapping("/add")
	public String showAddForm() {
		return "add-employee";
	}

	@PostMapping("/add")
	public String saveEmployee(@ModelAttribute Employee emp, RedirectAttributes redirectAttrs) {
		String msg = service.addEmployee(emp);
		redirectAttrs.addFlashAttribute("action", "add");
		redirectAttrs.addFlashAttribute("msg", msg);
		return "redirect:/list";
	}

	@GetMapping("/list")
	public String findAllEmployee(Map<String, Object> map) {
		List<Employee> allEmployees = service.getAllEmployees();
		map.put("empList", allEmployees);
		return "list-employee";

	}

	@GetMapping("/show")
	public String showIdForm() {
		return "get-employee";
	}

	@GetMapping("/displayEmp")
	public String findEmployeeById(@RequestParam Integer id, Map<String, Object> map) {
		Employee emp = service.getEmployeeById(id);
		map.put("empObj", emp);
		return "displayEmp";
	}

//	@GetMapping("/edit/{id}")
//	public String editEmployee(@RequestParam Integer id, Model model) {
//		Employee employeeById = service.getEmployeeById(id);
//		model.addAttribute("emp", employeeById);
//		return "edit-employee";
//	}

	@GetMapping("/edit")
	public String editEmployee(@RequestParam Integer id, Map<String, Object> map) {
		System.out.println(id);
		Employee employeeById = service.getEmployeeById(id);
		System.out.println(employeeById);
		map.put("emp", employeeById);
		return "edit-employee";
	}

//	@PostMapping("/update")
//	public String updateEmployee(@ModelAttribute Employee emp, Map<String, Object> map) {
//		String msg = service.updateEmployee(emp);
//		map.put("msg", msg);
//		return "list-employee";
//	}

	@PostMapping("/update")
	public String updateEmployee(@ModelAttribute Employee emp, RedirectAttributes redirectAttrs) {
		String msg = service.updateEmployee(emp);
		redirectAttrs.addFlashAttribute("action", "update");
		redirectAttrs.addFlashAttribute("msg", msg);
		return "redirect:/list";
	}

//	@GetMapping("/deleted")
//	public String deleteEmpById(@RequestParam Integer id, Map<String, Object> map) {
//		String delMsg = service.deleteById(id);
//		map.put("deletedMsg", delMsg);
//		return delMsg;
//	

	@GetMapping("/delete")
	public String deleteEmpById(@RequestParam Integer id, RedirectAttributes redirectAttrs) {
		String delMsg = service.deleteById(id);
		redirectAttrs.addFlashAttribute("action", "deleted");
		redirectAttrs.addFlashAttribute("deletedMsg", delMsg);
		return "redirect:/list";
	}

}
