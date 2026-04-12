package com.spring.springGreen2.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/psd")
public class PsdController {

	@GetMapping("/psdList")
	public String psdList() {
		return "psd/psdList";
	}
}
