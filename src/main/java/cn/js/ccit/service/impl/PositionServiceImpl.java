package cn.js.ccit.service.impl;

import cn.js.ccit.entity.Position;
import cn.js.ccit.mapper.PositionMapper;
import cn.js.ccit.service.PositionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

@Service
public class PositionServiceImpl implements PositionService {

    @Autowired
    private PositionMapper positionMapper;

    @Override
    public List<Position> findAll() {
        return positionMapper.findAll();
    }

    @Override
    public Position findById(Integer id) {
        return positionMapper.findById(id);
    }

    @Override
    public void add(Position position) {
        position.setCreateTime(new Date());
        position.setUpdateTime(new Date());
        positionMapper.insert(position);
    }

    @Override
    public void update(Position position) {
        position.setUpdateTime(new Date());
        positionMapper.update(position);
    }

    @Override
    public void delete(Integer id) {
        positionMapper.delete(id);
    }
}
