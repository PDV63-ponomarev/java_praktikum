package main.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
public class HelloMessageService {
    private final String message;
    @Autowired
    public HelloMessageService(@Value("${message:Hello!}") String message){
        //в параметре message будет значение из файла с настройками
        this.message = message;
    }

    public String getHelloMessage(){
        return message;
    }
}
