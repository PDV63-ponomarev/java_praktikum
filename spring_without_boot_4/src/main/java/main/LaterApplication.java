package main;

import org.apache.catalina.Context;
import org.apache.catalina.LifecycleException;
import org.apache.catalina.Wrapper;
import org.apache.catalina.startup.Tomcat;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;
import org.springframework.web.servlet.DispatcherServlet;

public class LaterApplication {
    private static final int PORT = 8080;

    public static void main(String[] args) throws LifecycleException {
        Tomcat tomcat = new Tomcat();

        // connector - компоненты отвечаюший за сеть
        tomcat.getConnector().setPort(PORT);

        // условное приложение или контекст с пустым путём
        Context tomcatContext = tomcat.addContext("", null);

        // создаем контекст
        AnnotationConfigWebApplicationContext applicationContext =
                new AnnotationConfigWebApplicationContext();
        applicationContext.setServletContext(tomcatContext.getServletContext());
        applicationContext.scan("main");
        applicationContext.refresh();

        //добавляем диспетче запросов
        DispatcherServlet dispatcherServlet = new DispatcherServlet(applicationContext);
        Wrapper dispatcherWrapper =
                Tomcat.addServlet(tomcatContext, "dispatcher", dispatcherServlet);
        dispatcherWrapper.addMapping("/");
        dispatcherWrapper.setLoadOnStartup(1);

        //класс Wrapper похволяет задать дополнительные настройки для сервлета
//        Wrapper testServlerWrapper =
//                Tomcat.addServlet(tomcatContext, "testServlet", new TestServerlet());

        // addMapping() сопоставляет URL-путь с сервлетом
//        testServlerWrapper.addMapping("/test");



        tomcat.start();


    }
}
