package com.emp.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

	 @GetMapping("/Employee_Registration")
	 public String getindexUrl() {
	     return "Employee_Registration";  // This corresponds to /WEB-INF/jsp/Employee_Registration.jsp
	 }
}
