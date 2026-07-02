package cn.js.ccit.mapper;

import cn.js.ccit.entity.Position;

import java.util.List;

public interface PositionMapper {
    Position findById(Integer id);
    List<Position> findAll();
    List<Position> findByDeptId(Integer deptId);
    void insert(Position position);
    void update(Position position);
    void delete(Integer id);
    int countByPositionId(Integer id);

}
