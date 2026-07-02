package cn.js.ccit.controller;

import cn.js.ccit.entity.User;
import cn.js.ccit.service.UserService;
import cn.js.ccit.service.impl.UserServiceImpl;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class LoginController {

    @Autowired
    private UserService userService;

    @RequestMapping("/")
    public String login(){
        return "login";
    }

    @PostMapping("/login")
    public String login(@RequestParam("username") String username, @RequestParam("password") String password, HttpSession session){

         // 调service中的方法
        User user = userService.login(username, password);
        if(null!= user){
            session.setAttribute("user",user);
            return "redirect:/index";
        }

        return "redirect:/login?error=1";
    }
    // 新增：处理GET请求跳转到登录页
    @GetMapping("/login")
    public String loginPage() {
        return "login";
    }



    @GetMapping("/index")
    public String index(){
        return "index";
    }
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // 清除session
        session.invalidate();
        return "redirect:/";
    }


}
