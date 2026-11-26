package c5;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class c1 extends IOException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f4950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4951b;

    public c1(String str, Throwable th2, boolean z10, int i10) {
        super(str, th2);
        this.f4950a = z10;
        this.f4951b = i10;
    }

    public static c1 a(RuntimeException runtimeException, String str) {
        return new c1(str, runtimeException, true, 1);
    }

    public static c1 b(Exception exc, String str) {
        return new c1(str, exc, true, 4);
    }

    public static c1 c(String str) {
        return new c1(str, null, false, 1);
    }
}
