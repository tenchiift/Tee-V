package androidx.lifecycle;

import java.io.Closeable;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public final class w0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f3019a = new LinkedHashMap();

    public final void a() {
        for (p0 p0Var : this.f3019a.values()) {
            p0Var.f2984c = true;
            HashMap map = p0Var.f2982a;
            if (map != null) {
                synchronized (map) {
                    try {
                        Iterator it = p0Var.f2982a.values().iterator();
                        while (it.hasNext()) {
                            p0.a(it.next());
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
            LinkedHashSet linkedHashSet = p0Var.f2983b;
            if (linkedHashSet != null) {
                synchronized (linkedHashSet) {
                    try {
                        Iterator it2 = p0Var.f2983b.iterator();
                        while (it2.hasNext()) {
                            p0.a((Closeable) it2.next());
                        }
                    } catch (Throwable th3) {
                        throw th3;
                    }
                }
                p0Var.f2983b.clear();
            }
            p0Var.b();
        }
        this.f3019a.clear();
    }
}
