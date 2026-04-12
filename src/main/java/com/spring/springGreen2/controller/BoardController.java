package com.spring.springGreen2.controller;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.spring.springGreen2.service.BoardService;
import com.spring.springGreen2.vo.BoardVO;

@Controller
@RequestMapping("/board")
public class BoardController {

    @Inject
    BoardService service;

    @GetMapping("/boardList")
    public String boardList(Model model) {
        List<BoardVO> list = service.list();
        model.addAttribute("list", list);
        return "board/boardList";
    }

    @GetMapping("/write")
    public String writeForm() {
        return "board/write";
    }

    @PostMapping("/write")
    public String write(BoardVO vo) {
        service.insert(vo);
        return "redirect:/board/boardList";
    }

    @GetMapping("/detail")
    public String detail(int id, Model model) {
        model.addAttribute("vo", service.detail(id));
        return "board/detail";
    }

    @PostMapping("/update")
    public String update(BoardVO vo) {
        service.update(vo);
        return "redirect:/board/boardList";
    }

    @GetMapping("/delete")
    public String delete(int id) {
        service.delete(id);
        return "redirect:/board/boardList";
    }
}

