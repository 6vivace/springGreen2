package com.spring.springGreen2.vo;

import lombok.Data;

@Data
public class ValveVO {
    private int valveId;
    private String modelName;  // 모델명 (예: KGC, KGV)
    private String valveType;  // 밸브 타입
    private String sizeRange;  // 구경 범위
    private String pressureRating; // 압력 등급
    private String features;    // 주요 특징
    private String imageUrl;   // 제품 이미지 경로
    private String externalUrl; // 외부 컨피규레이터 URL 저장용
}