package r2;

import android.content.Context;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import k2.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ int f31906f = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final w2.a f31907a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f31908b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f31909c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashSet f31910d = new LinkedHashSet();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public T f31911e;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ ArrayList f31912a;

        public a(ArrayList arrayList) {
            this.f31912a = arrayList;
        }

        @Override // java.lang.Runnable
        public final void run() {
            ArrayList arrayList = this.f31912a;
            int size = arrayList.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                ((p2.a) obj).a(d.this.f31911e);
            }
        }
    }

    static {
        k.e("ConstraintTracker");
    }

    public d(Context context, w2.a aVar) {
        this.f31908b = context.getApplicationContext();
        this.f31907a = aVar;
    }

    public abstract T a();

    public final void b(q2.c cVar) {
        synchronized (this.f31909c) {
            try {
                if (this.f31910d.remove(cVar) && this.f31910d.isEmpty()) {
                    e();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void c(T t10) {
        synchronized (this.f31909c) {
            try {
                T t11 = this.f31911e;
                if (t11 != t10 && (t11 == 0 || !t11.equals(t10))) {
                    this.f31911e = t10;
                    ((w2.b) this.f31907a).f36082c.execute(new a(new ArrayList(this.f31910d)));
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public abstract void d();

    public abstract void e();
}
