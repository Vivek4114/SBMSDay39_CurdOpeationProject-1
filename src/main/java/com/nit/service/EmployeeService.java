package com.nit.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.entity.Employee;
import com.nit.repository.EmployeeRepository;

@Service
public class EmployeeService {

	@Autowired
	EmployeeRepository repo;

	public String addEmployee(Employee emp) {

		repo.save(emp);

		return "Employee is saved Successfully";
	}

	public List<Employee> getAllEmployees() {

		List<Employee> allEmp = repo.findAll();

		return allEmp;

	}
 
	public Employee getEmployeeById(Integer id) {
		System.out.println(id);
		 
		Optional<Employee> byId = repo.findById(id);
		
		if (byId.isPresent()) {
			Employee employee = byId.get();
			return employee;
		}else {
			throw new RuntimeException("Emploee is not Found with " + id); 
		}
		 
	}

	public String updateEmployee(Employee emp) {
		Optional<Employee> byId = repo.findById(emp.getId());

		if (byId.isPresent()) {
			Employee employee = byId.get();
			employee.setDepartment(emp.getDepartment());
			employee.setName(emp.getName());
			employee.setSalary(emp.getSalary());
			employee.setDesignation(emp.getDesignation());
			repo.save(employee);
			return "Record is updated ";

		} else {

			return "record is not Found";
		}

	}

	public String deleteById(Integer id) {
		if (repo.findById(id).isPresent()) {
			repo.deleteById(id);
			return "record is Deleted";
		} else {
			return "record is not Found";
		}
	}

}
