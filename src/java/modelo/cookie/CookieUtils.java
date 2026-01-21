package modelo.cookie;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;

public final class CookieUtils {
    public static final String COOKIE_KEY = "smd.ecommerce.cc";

    private CookieUtils() {}

    public static Cookie obterCookie(HttpServletRequest request) {
        Cookie[] cookies = request.getCookies();
        Cookie c = null;
        for (int i = 0; cookies != null && i < cookies.length; i++) {
            if (cookies[i].getName().equals(COOKIE_KEY)) {
                c = cookies[i];
                break;
            }
        }
        return c;
    }
}
