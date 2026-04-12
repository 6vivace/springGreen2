package com.spring.springGreen2.vo;

import java.util.Date;

import lombok.Getter;
import lombok.Setter;
import lombok.ToString;

@Getter
@Setter
@ToString
public class BoardVO {
    private int board_id;
    private String title;
    private String content;
    private String writer;
    private Date reg_date;
    private int view_count;

}
