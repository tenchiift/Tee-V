package v1;

import android.content.Context;
import android.database.Cursor;
import android.os.Looper;
import android.util.Log;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.TreeMap;
import java.util.concurrent.Executor;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Deprecated
    public volatile a2.a f34922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Executor f34923b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public z1.b f34924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final f f34925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f34926e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f34927f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    @Deprecated
    public List<b> f34928g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ReentrantReadWriteLock f34929h = new ReentrantReadWriteLock();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ThreadLocal<Integer> f34930i = new ThreadLocal<>();

    public static class a<T extends g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f34931a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Context f34932b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList<b> f34933c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Executor f34934d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Executor f34935e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public z1.b.c f34936f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f34937g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f34938h = true;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f34939i;
        public final d j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public HashSet f34940k;

        public a(Context context, String str) {
            this.f34932b = context;
            this.f34931a = str;
            d dVar = new d();
            dVar.f34944a = new HashMap<>();
            this.j = dVar;
        }

        public final void a(w1.a... aVarArr) {
            if (this.f34940k == null) {
                this.f34940k = new HashSet();
            }
            for (w1.a aVar : aVarArr) {
                this.f34940k.add(Integer.valueOf(aVar.f36078a));
                this.f34940k.add(Integer.valueOf(aVar.f36079b));
            }
            d dVar = this.j;
            dVar.getClass();
            for (w1.a aVar2 : aVarArr) {
                int i10 = aVar2.f36078a;
                int i11 = aVar2.f36079b;
                HashMap<Integer, TreeMap<Integer, w1.a>> map = dVar.f34944a;
                TreeMap<Integer, w1.a> treeMap = map.get(Integer.valueOf(i10));
                if (treeMap == null) {
                    treeMap = new TreeMap<>();
                    map.put(Integer.valueOf(i10), treeMap);
                }
                w1.a aVar3 = treeMap.get(Integer.valueOf(i11));
                if (aVar3 != null) {
                    Log.w("ROOM", "Overriding migration " + aVar3 + " with " + aVar2);
                }
                treeMap.put(Integer.valueOf(i11), aVar2);
            }
        }
    }

    public static abstract class b {
        public void a(a2.a aVar) {
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final c f34941a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final c f34942b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ c[] f34943c;

        /* JADX INFO: Fake field, exist only in values array */
        c EF0;

        static {
            c cVar = new c("AUTOMATIC", 0);
            c cVar2 = new c("TRUNCATE", 1);
            f34941a = cVar2;
            c cVar3 = new c("WRITE_AHEAD_LOGGING", 2);
            f34942b = cVar3;
            f34943c = new c[]{cVar, cVar2, cVar3};
        }

        public c() {
            throw null;
        }

        public static c valueOf(String str) {
            return (c) Enum.valueOf(c.class, str);
        }

        public static c[] values() {
            return (c[]) f34943c.clone();
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public HashMap<Integer, TreeMap<Integer, w1.a>> f34944a;
    }

    public g() {
        new ConcurrentHashMap();
        this.f34925d = d();
    }

    public final void a() {
        if (!this.f34926e && Looper.getMainLooper().getThread() == Thread.currentThread()) {
            throw new IllegalStateException("Cannot access database on the main thread since it may potentially lock the UI for a long period of time.");
        }
    }

    public final void b() {
        if (!((a2.a) this.f34924c.I()).f262a.inTransaction() && this.f34930i.get() != null) {
            throw new IllegalStateException("Cannot access database on a different coroutine context inherited from a suspending transaction.");
        }
    }

    @Deprecated
    public final void c() {
        a();
        z1.a aVarI = this.f34924c.I();
        this.f34925d.c(aVarI);
        ((a2.a) aVarI).a();
    }

    public abstract f d();

    public abstract z1.b e(v1.a aVar);

    @Deprecated
    public final void f() {
        ((a2.a) this.f34924c.I()).b();
        if (((a2.a) this.f34924c.I()).f262a.inTransaction()) {
            return;
        }
        f fVar = this.f34925d;
        if (fVar.f34910d.compareAndSet(false, true)) {
            fVar.f34909c.f34923b.execute(fVar.f34915i);
        }
    }

    public final Cursor g(z1.c cVar) {
        a();
        b();
        return ((a2.a) this.f34924c.I()).i(cVar);
    }

    @Deprecated
    public final void h() {
        ((a2.a) this.f34924c.I()).k();
    }
}
