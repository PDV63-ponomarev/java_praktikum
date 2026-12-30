package main.config;


import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.PropertySource;

/*
Для указания Spring из каких файлов *.properties нужно брать настройки,
нужна аннотация @PropertySource("путь к файлу"). Эту аннотацию нужно
 поместить на клас-конфигурацию - класс с аннотацией @Configuration.
 К примеру так. Перед именем файла указать префикс classpath: - он
 говорит что файл нужно искать в самом приложении

 Взять настроки из внешнего файла можно с помошью префикса file: и
 указания полного пути к нему

 Параметр ignoreResourceNotFound = true значит, что отсутствие такого файла
 не будет ошибкой. Если поставить false, а файла нет, то приложение просто
  не запустится.
 */
@Configuration
@PropertySource("classpath:application.properties")
@PropertySource(value = "file:C:\\myapp\\myapp.properties", ignoreResourceNotFound = true)
@PropertySource(value = "file:/etc/myapp/myapp.properties", ignoreResourceNotFound = true)
public class AppConfig {
}
