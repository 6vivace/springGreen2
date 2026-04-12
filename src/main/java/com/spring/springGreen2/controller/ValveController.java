package com.spring.springGreen2.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import com.spring.springGreen2.dao.ValveDAO;

@Controller
@RequestMapping("/valve")
public class ValveController {

    @Autowired
    ValveDAO valveDAO;

    // 밸브 라인업 페이지
    @GetMapping("/valveList")
    public String valveList(Model model) {
        model.addAttribute("valves", valveDAO.getValveList());
        return "valve/valveList";
    }

    // 시트 재질 사양 페이지
    @GetMapping("/seatMaterial")
    public String seatMaterial(Model model) {
        model.addAttribute("seats", valveDAO.getSeatMaterials());
        return "valve/seatMaterial";
    }
}