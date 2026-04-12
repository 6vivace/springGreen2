package com.spring.springGreen2.service;

import java.util.List;

import javax.inject.Inject;

import org.springframework.stereotype.Service;

import com.spring.springGreen2.dao.BoardDAO;
import com.spring.springGreen2.vo.BoardVO;

@Service
public class BoardService {

    @Inject
    BoardDAO dao;

    public void insert(BoardVO vo) {
        dao.insert(vo);
    }

    public List<BoardVO> list() {
        return dao.list();
    }

    public BoardVO detail(int id) {
        return dao.detail(id);
    }

    public void update(BoardVO vo) {
        dao.update(vo);
    }

    public void delete(int id) {
        dao.delete(id);
    }
}
