package cn.js.ccit.mapper;

import cn.js.ccit.entity.Dept;

import java.util.List;

public interface DeptMapper {
    Dept findById(Integer id);
    List<Dept> findAll();
    void insert(Dept dept);
    void update(Dept dept);
    void delete(Integer id);
    int countByDeptId(Integer id);
}
