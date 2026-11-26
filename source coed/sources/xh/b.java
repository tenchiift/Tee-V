package xh;

import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f36923b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final CopyOnWriteArrayList<c> f36922a = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f36924c = true;

    public static void a(String str, Map map) {
        if (f36924c) {
            Iterator<c> it = f36922a.iterator();
            while (it.hasNext()) {
                it.next().c(str, map);
            }
        }
    }

    public static void b(boolean z10) {
        if (f36923b && z10 != f36924c) {
            Iterator<c> it = f36922a.iterator();
            while (it.hasNext()) {
                it.next().setEnabled(z10);
            }
        }
        f36924c = z10;
    }

    public static void c(String str) {
        Iterator<c> it = f36922a.iterator();
        while (it.hasNext()) {
            it.next().a(str);
        }
    }
}
