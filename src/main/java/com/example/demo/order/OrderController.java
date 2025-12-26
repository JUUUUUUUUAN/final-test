package com.example.demo.order;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/order/*")
public class OrderController {

	@GetMapping("request")
	public void request() {
		
	}
	
	@GetMapping("approval")
	public void approval() {
		
	}
	
	@GetMapping("receive")
	public void receive() {
		
	}
	
	@GetMapping("release")
	public void release() {
		
	}
	
	@GetMapping("release_hq")
	public void release_hq() {
		
	}
}
