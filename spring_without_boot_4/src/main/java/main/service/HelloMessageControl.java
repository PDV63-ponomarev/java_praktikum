package main.service;


import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class HelloMessageControl {

    private final HelloMessageService helloMessageService;

    // Внедрение зависимости через конструктор
    public HelloMessageControl(HelloMessageService helloMessageService) {
        this.helloMessageService = helloMessageService;
    }

    // GET /api/hello -> возвращает приветственное сообщение
    @GetMapping("/hello")
    public String getHelloMessage() {
        return helloMessageService.getHelloMessage();
    }
}