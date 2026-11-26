package jg;

import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f25652a = new a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile int f25653b;

    public static void a(int i10, boolean z10) {
        int i11;
        if (z10) {
            i11 = i10 | f25653b;
        } else {
            if (z10) {
                throw new cc.h();
            }
            i11 = (~i10) & f25653b;
        }
        if (i11 != f25653b) {
            f25653b = i11;
            CopyOnWriteArrayList<ah.d1.a> copyOnWriteArrayList = ah.d1.f732a;
            ah.d1.b(new bg.d(2));
        }
    }

    public final String toString() {
        int i10 = f25653b;
        a4.c.e(16);
        return Integer.toString(i10, 16);
    }
}
