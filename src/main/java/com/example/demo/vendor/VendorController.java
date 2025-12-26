package com.example.demo.vendor;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/vendor/*")
public class VendorController {
	
	@GetMapping("add")
	public void add() {
		
	}
	
	@GetMapping("list")
	public void list() {
		
	}

}
