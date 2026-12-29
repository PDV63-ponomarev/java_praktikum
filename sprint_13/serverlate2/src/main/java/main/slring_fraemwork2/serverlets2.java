package main.slring_fraemwork2;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.io.IOException;

public class serverlets2 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.getWriter().print("HelloWorld");

        int a = Integer.parseInt(request.getParameter("a"));
        int b = Integer.parseInt(request.getParameter("b"));
        int sum = a + b;
        response.getWriter().print(sum);
    }

    //тоже самое но через контроллер
    @RestController
    public class SumController {

        @GetMapping("/sum")
        public int sum(@RequestParam int a, @RequestParam int b) {
            return a + b;
        }
    }
}

/*
HttpServerlet - базовый класс для серверлетов, которые обрабатывают HTTP-запросы.
Метод doGet обрабатывает GET-запросы (аналогично с doPost для POST и doPut для PUT)
Параметр request содержит в себе данные HHTP-запроса (заголовки, параметры и другие)
Параметр response - это заготовка для ответа, её нужно заполнить - добавить заголовки и тело ответа

 */

