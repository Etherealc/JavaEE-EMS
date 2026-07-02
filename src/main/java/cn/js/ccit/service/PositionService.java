package cn.js.ccit.service;
import cn.js.ccit.entity.Position;
import java.util.List;
public interface PositionService {
    List<Position> findAll();
    Position findById(Integer id);
    void add(Position position);
    void update(Position position);
    void delete(Integer id);
}
