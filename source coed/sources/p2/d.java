package p2;

import android.content.Context;
import java.util.ArrayList;
import java.util.Collection;
import k2.k;
import q2.e;
import q2.f;
import q2.h;
import r2.g;

/* JADX INFO: loaded from: classes.dex */
public final class d implements q2.c.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f30771d = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f30772a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final q2.c<?>[] f30773b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f30774c;

    static {
        k.e("WorkConstraintsTracker");
    }

    public d(Context context, w2.a aVar, c cVar) {
        Context applicationContext = context.getApplicationContext();
        this.f30772a = cVar;
        this.f30773b = new q2.c[]{new q2.a(g.a(applicationContext, aVar).f31920a), new q2.b(g.a(applicationContext, aVar).f31921b), new h(g.a(applicationContext, aVar).f31923d), new q2.d(g.a(applicationContext, aVar).f31922c), new q2.g(g.a(applicationContext, aVar).f31922c), new f(g.a(applicationContext, aVar).f31922c), new e(g.a(applicationContext, aVar).f31922c)};
        this.f30774c = new Object();
    }

    public final boolean a(String str) {
        synchronized (this.f30774c) {
            try {
                q2.c<?>[] cVarArr = this.f30773b;
                int length = cVarArr.length;
                int i10 = 0;
                while (true) {
                    if (i10 >= length) {
                        return true;
                    }
                    q2.c<?> cVar = cVarArr[i10];
                    Object obj = cVar.f31132b;
                    if (obj != null && cVar.c(obj) && cVar.f31131a.contains(str)) {
                        k.c().a(new Throwable[0]);
                        return false;
                    }
                    i10++;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void b(ArrayList arrayList) {
        synchronized (this.f30774c) {
            try {
                c cVar = this.f30772a;
                if (cVar != null) {
                    cVar.b(arrayList);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void c(Collection collection) {
        synchronized (this.f30774c) {
            try {
                for (q2.c<?> cVar : this.f30773b) {
                    if (cVar.f31134d != null) {
                        cVar.f31134d = null;
                        cVar.e(null, cVar.f31132b);
                    }
                }
                for (q2.c<?> cVar2 : this.f30773b) {
                    cVar2.d(collection);
                }
                for (q2.c<?> cVar3 : this.f30773b) {
                    if (cVar3.f31134d != this) {
                        cVar3.f31134d = this;
                        cVar3.e(this, cVar3.f31132b);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void d() {
        synchronized (this.f30774c) {
            try {
                for (q2.c<?> cVar : this.f30773b) {
                    ArrayList arrayList = cVar.f31131a;
                    if (!arrayList.isEmpty()) {
                        arrayList.clear();
                        cVar.f31133c.b(cVar);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
