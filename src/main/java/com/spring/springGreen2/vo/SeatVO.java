package com.spring.springGreen2.vo;

import java.sql.Timestamp;
import lombok.Data;

@Data
public class SeatVO {
    private long id;
    private String code;      // 내부 코드 (예: PTFE, EPDM)
    private String nameKo;   // 한글명
    private String nameEn;   // 영문명
    private int isActive;    // 활성화 여부 (1: 사용, 0: 미사용)
    private Timestamp createdAt;
    private Timestamp updatedAt;
}