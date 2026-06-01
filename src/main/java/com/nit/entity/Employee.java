package com.nit.entity;

import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import lombok.RequiredArgsConstructor;
import lombok.Setter;
import lombok.ToString;

@Entity
@Getter
@Setter
@ToString
@AllArgsConstructor
@NoArgsConstructor
@RequiredArgsConstructor
@Table(name ="Employee888")
public class Employee {
	
	@Id
	@SequenceGenerator( name = "Emp_seq", sequenceName = "seq001",initialValue = 100, allocationSize = 1)
	@GeneratedValue( generator = "Emp_seq",strategy = GenerationType.AUTO)
	Integer id;

	@NonNull
	@Column(length = 30)
	String name;

	
	@NonNull
	@Column(length = 30)
	String department;

	@NonNull
	double salary;

	@NonNull
	@Column(length = 30)
	String designation;

}
