package controller;

import domain.Currency;
import domain.Deal;
import domain.DealPlace;
import domain.DealType;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/deal")
public class D_Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private long nextDealId = 1;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Инициализация справочников если их нет в сессии
        initDealTypeList(session);
        initDealPlaceList(session);
        initCurrencyList(session);
        initDealList(session);

        request.setAttribute("dealTypes", session.getAttribute("dealTypes"));
        request.setAttribute("dealPlaces", session.getAttribute("dealPlaces"));
        request.setAttribute("currencies", session.getAttribute("currencies"));
        request.setAttribute("deals", session.getAttribute("deals"));

        // Передаем управление на JSP страницу
        request.getRequestDispatcher("/view/deal.jsp").forward(request, response);
    }

    private void initDealTypeList(HttpSession session) {
        if (session.getAttribute("dealTypes") == null) {
            List<DealType> dealTypes = new ArrayList<>();
            dealTypes.add(new DealType(1L, "Покупка"));
            dealTypes.add(new DealType(2L, "Продажа"));
            session.setAttribute("dealTypes", dealTypes);
        }
    }

    private void initDealPlaceList(HttpSession session) {
        if (session.getAttribute("dealPlaces") == null) {
            List<DealPlace> dealPlaces = new ArrayList<>();
            dealPlaces.add(new DealPlace(1L, "Москва Полное", "Москва"));
            dealPlaces.add(new DealPlace(2L, "Санкт-Петербург Полное", "СПб"));
            session.setAttribute("dealPlaces", dealPlaces);
        }
    }

    private void initCurrencyList(HttpSession session) {
        if (session.getAttribute("currencies") == null) {
            List<Currency> currencies = new ArrayList<>();
            currencies.add(new Currency(1L, "Российский рубль", "RUB"));
            currencies.add(new Currency(2L, "Доллар США", "USD"));
            currencies.add(new Currency(3L, "Евро", "EUR"));
            session.setAttribute("currencies", currencies);
        }
    }

    private void initDealList(HttpSession session) {
        if (session.getAttribute("deals") == null) {
            List<Deal> deals = new ArrayList<>();
            // Можно добавить примеры сделок
            session.setAttribute("deals", deals);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        List<Deal> deals = (List<Deal>) session.getAttribute("deals");
        if (deals == null) {
            deals = new ArrayList<>();
        }

        // Получение параметров формы
        Long typeId = Long.parseLong(request.getParameter("typeId"));
        Long placeId = Long.parseLong(request.getParameter("placeId"));
        Long currencyId = Long.parseLong(request.getParameter("currencyId"));
        String number = request.getParameter("number");
        String tiker = request.getParameter("tiker");
        String order = request.getParameter("order");
        Double quantity = Double.parseDouble(request.getParameter("quantity"));
        Double price = Double.parseDouble(request.getParameter("price"));
        Double totalCost = price * quantity;
        String trader = request.getParameter("trader");
        Double commition = Double.parseDouble(request.getParameter("commition"));

        Deal newDeal = new Deal(nextDealId++, typeId, placeId, currencyId, number, tiker, order,
                                quantity, price, totalCost, trader, commition);

        deals.add(newDeal);
        session.setAttribute("deals", deals);

        response.sendRedirect("deal");
    }
}
