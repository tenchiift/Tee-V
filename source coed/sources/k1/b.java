package k1;

import androidx.fragment.app.FragmentManager;
import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f26141a = a.f26142a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f26142a;

        static {
            a aVar = new a();
            new LinkedHashMap();
            f26142a = aVar;
        }
    }

    public static a a(androidx.fragment.app.c cVar) {
        while (cVar != null) {
            if (cVar.q()) {
                cVar.l();
            }
            cVar = cVar.f2824w;
        }
        return f26141a;
    }

    public static void b(e eVar) {
        if (FragmentManager.L(3)) {
            eVar.f26143a.getClass();
        }
    }

    public static final void c(androidx.fragment.app.c cVar, String str) {
        b(new k1.a(cVar, "Attempting to reuse fragment " + cVar + " with previous ID " + str));
        a(cVar).getClass();
    }
}
