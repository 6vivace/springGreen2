package com.spring.springGreen2.vo;

import java.sql.Timestamp;
import lombok.Data;

@Data
public class SeatVO {
    private long id;
    private String code;      // 내부 코드 (예: PTFE, EPDM)
    private String name_ko;   // 한글명
    private String name_en;   // 영문명
    private int is_active;    // 활성화 여부 (1: 사용, 0: 미사용)
    private Timestamp created_at;
    private Timestamp updated_at;
}