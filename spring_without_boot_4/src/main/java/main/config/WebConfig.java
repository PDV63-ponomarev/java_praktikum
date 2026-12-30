package main.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;

@Configuration //помечает класс как Java-config для контекста приложений
@EnableWebMvc // призывает импортировать дополнительную конфигурацию для веб-приложения
public class WebConfig {
}

/*
 класс WebConfig остаётся пустым — все действия происходят внутри Spring,
 после того как он считал аннотацию @EnableWebMvc. Чтобы понять «магию»,
 можно посмотреть на исходный код @EnableWebMvc, в частности на
 строку @Import(DelegatingWebMvcConfiguration.class).
 Именно DelegatingWebMvcConfiguration создаёт и настраивает дополнительные
 бины, в том числе для поддержки JSON, а @EnableWebMvc просто импортирует
 эту конфигурацию.
 */