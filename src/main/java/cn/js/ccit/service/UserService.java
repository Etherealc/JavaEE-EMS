package cn.js.ccit.service;

import cn.js.ccit.entity.User;
import java.util.List;

public interface UserService {
    User login(String username, String password);
    List<User> findAll();
    User findById(Integer id);
    void add(User user);
    void update(User user);
    void delete(Integer id);
}
