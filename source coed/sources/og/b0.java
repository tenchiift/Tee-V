package og;

import java.io.FileNotFoundException;
import java.net.MalformedURLException;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.UnknownHostException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.net.ssl.SSLException;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 {
    public static void a(String str, Object... objArr) {
        HashMap map = new HashMap();
        for (int i10 = 0; i10 < objArr.length; i10++) {
            if (i10 % 2 == 1) {
                Object obj = objArr[i10 - 1];
                String[] strArr = xa.k.f36809a;
                String strF = obj == null ? ah.a.f(208765475356672L, strArr) : obj.toString();
                Object obj2 = objArr[i10];
                map.put(strF, obj2 == null ? ah.a.f(208769770323968L, strArr) : obj2.toString());
            }
        }
        xh.b.a(str, map);
    }

    public static void b(Exception exc) {
        if (c(exc) || c(exc.getCause())) {
            return;
        }
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        Map<String, String> map = Collections.EMPTY_MAP;
        if (xh.b.f36924c) {
            Iterator<xh.c> it = xh.b.f36922a.iterator();
            while (it.hasNext()) {
                it.next().d(exc, map);
            }
        }
    }

    public static boolean c(Throwable th2) {
        if (th2 == null) {
            return false;
        }
        boolean z10 = (th2 instanceof SocketTimeoutException) || (th2 instanceof SocketException) || (th2 instanceof UnknownHostException) || (th2 instanceof MalformedURLException) || (th2 instanceof SSLException) || (th2 instanceof FileNotFoundException) || (th2 instanceof OutOfMemoryError);
        return !z10 ? ah.a.f(206295869161472L, xa.k.f36809a).equals(th2.getClass().getName()) : z10;
    }

    public static void d() {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(205844897595392L, strArr), new Object[0]);
        l(ah.a.f(205930796941312L, strArr));
    }

    public static void e() {
        a(ah.a.f(208413288038400L, xa.k.f36809a), new Object[0]);
    }

    public static void f(String str) {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(208632331370496L, strArr), ah.a.f(208709640781824L, strArr), str);
    }

    public static void g() {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(205728933478400L, strArr), new Object[0]);
        l(ah.a.f(205801947922432L, strArr));
    }

    public static void h(String str) {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(206957294125056L, strArr), ah.a.f(207026013601792L, strArr), str);
    }

    public static void i(String str, boolean z10) {
        HashMap map = new HashMap();
        String[] strArr = xa.k.f36809a;
        map.put(ah.a.f(208159884967936L, strArr), str);
        map.put(ah.a.f(208189949739008L, strArr), ah.a.f(z10 ? 208224309477376L : 208232899411968L, strArr));
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        xh.b.a(ah.a.f(208241489346560L, strArr), map);
    }

    public static void j(String str) {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(205986631516160L, strArr), str);
        l(ah.a.f(206046761058304L, strArr));
    }

    public static void k(String str, String str2) {
        HashMap map = new HashMap();
        String[] strArr = xa.k.f36809a;
        map.put(ah.a.f(208039625883648L, strArr), null);
        map.put(ah.a.f(208061100720128L, strArr), str);
        map.put(ah.a.f(208082575556608L, strArr), str2);
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        xh.b.a(ah.a.f(208116935294976L, strArr), map);
    }

    public static void l(String str) {
        String[] strArr = xa.k.f36809a;
        a(ah.a.f(207588654317568L, strArr), ah.a.f(207661668761600L, strArr), str);
    }

    public static void m(String str, String str2) {
        CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
        xh.b.a(ah.a.f(205660214001664L, xa.k.f36809a), Collections.singletonMap(str, str2));
    }
}
