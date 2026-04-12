package com.spring.springGreen2.dao;

import java.util.List;
import com.spring.springGreen2.vo.ValveVO;
import com.spring.springGreen2.vo.SeatVO;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface ValveDAO {
    List<ValveVO> getValveList();      // 전체 밸브 리스트
    ValveVO getValveDetail(int id);    // 특정 밸브 상세 정보
    List<SeatVO> getSeatMaterials();   // 전체 시트 재질 정보
}