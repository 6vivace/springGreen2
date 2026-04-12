package com.spring.springGreen2.dao;

import java.util.List;
import com.spring.springGreen2.vo.BoardVO;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface BoardDAO {
    void insert(BoardVO vo);
    List<BoardVO> list();
    BoardVO detail(int board_id);
    void update(BoardVO vo);
    void delete(int board_id);
}