package kd;

import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f26474a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f26475b;

    static {
        String str = ((String) xc.n.X(System.getProperty("os.name"), new String[]{" "}, 0, 6).get(0)) + '/' + System.getProperty("os.version");
        f26474a = a9.a.d(str, " UPnP/1.0 mmupnp/3.0.0");
        a9.a.d(str, " UPnP/1.0 mmupnp/3.0.0");
        f26475b = (int) TimeUnit.SECONDS.toMillis(30L);
    }
}
