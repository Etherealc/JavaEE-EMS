package cn.js.ccit.mapper;

import cn.js.ccit.entity.User;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface UserMapper {
    User findByUsername(@Param("username") String username);
    User findById(Integer id);
    List<User> findAll();
    void insert(User user);
    void update(User user);
    void delete(Integer id);
}
