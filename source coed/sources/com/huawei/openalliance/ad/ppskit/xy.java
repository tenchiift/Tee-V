package com.huawei.openalliance.ad.ppskit;

import a0.a;
import com.huawei.openalliance.ad.ppskit.utils.db;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.File;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class xy {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20250a = "ThreadMonitor";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final long f20253d = 30000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final boolean f20255f = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static volatile File f20256g;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map<String, xx> f20251b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final byte[] f20252c = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static volatile long f20254e = 0;

    public static void a() {
        if (d()) {
            String strB = b();
            if (a(strB)) {
                return;
            }
            lw.b(f20250a, strB);
        }
    }

    public static void a(Thread thread, long j) {
        if (d()) {
            synchronized (f20252c) {
                try {
                    ThreadGroup threadGroup = thread.getThreadGroup();
                    String name = threadGroup != null ? threadGroup.getName() : "";
                    Map<String, xx> map = f20251b;
                    xx xxVar = map.get(name);
                    if (xxVar == null) {
                        xxVar = new xx(threadGroup);
                        map.put(name, xxVar);
                    }
                    xxVar.a(thread.getName());
                    xxVar.a(j);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    private static boolean a(String str) {
        File file = f20256g;
        if (file == null) {
            i iVarA = i.a();
            if (iVarA == null || iVarA.b() == null) {
                return false;
            }
            String strC = a.c(androidx.appcompat.app.q.d(db.e(com.huawei.openalliance.ad.ppskit.utils.ah.f(iVarA.b()))), File.separator, "pps");
            File file2 = new File(strC);
            if (!file2.exists() && !com.huawei.openalliance.ad.ppskit.utils.ao.f(file2)) {
                lw.c(f20250a, "mkdir error");
                return false;
            }
            File file3 = new File(strC, "mt_dump");
            file3.setReadable(true);
            file3.setWritable(true);
            file3.setExecutable(false, false);
            f20256g = file3;
            file = file3;
        }
        return com.huawei.openalliance.ad.ppskit.utils.ao.a(file, str, false);
    }

    public static String b() {
        Collection<xx> collectionValues = f20251b.values();
        StringBuilder sb2 = new StringBuilder();
        Iterator<xx> it = collectionValues.iterator();
        while (it.hasNext()) {
            sb2.append(it.next().toString());
        }
        return sb2.toString();
    }

    public static boolean c() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jCurrentTimeMillis - f20254e < f20253d) {
            return false;
        }
        f20254e = jCurrentTimeMillis;
        return true;
    }

    public static boolean d() {
        return true;
    }
}
