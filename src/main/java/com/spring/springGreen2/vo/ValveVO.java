package com.spring.springGreen2.vo;

import lombok.Data;

@Data
public class ValveVO {
    private int valve_id;
    private String model_name;  // 모델명 (예: KGC, KGV)
    private String valve_type;  // 밸브 타입
    private String size_range;  // 구경 범위
    private String pressure_rating; // 압력 등급
    private String features;    // 주요 특징
    private String image_url;   // 제품 이미지 경로
}