package g6;

import android.os.Handler;
import android.os.Looper;
import c5.q1;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList<q.b> f23168a = new ArrayList<>(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashSet<q.b> f23169b = new HashSet<>(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final u.a f23170c = new u.a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f23171d = new com.google.android.exoplayer2.drm.d.a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Looper f23172e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public q1 f23173f;

    @Override // g6.q
    public final void a(Handler handler, u uVar) {
        handler.getClass();
        u.a aVar = this.f23170c;
        aVar.getClass();
        CopyOnWriteArrayList<u.a.C0232a> copyOnWriteArrayList = aVar.f23274c;
        u.a.C0232a c0232a = new u.a.C0232a();
        c0232a.f23276a = handler;
        c0232a.f23277b = uVar;
        copyOnWriteArrayList.add(c0232a);
    }

    @Override // g6.q
    public final void b(u uVar) {
        CopyOnWriteArrayList<u.a.C0232a> copyOnWriteArrayList = this.f23170c.f23274c;
        for (u.a.C0232a c0232a : copyOnWriteArrayList) {
            if (c0232a.f23277b == uVar) {
                copyOnWriteArrayList.remove(c0232a);
            }
        }
    }

    @Override // g6.q
    public final void e(q.b bVar, c7.c0 c0Var) {
        Looper looperMyLooper = Looper.myLooper();
        Looper looper = this.f23172e;
        d7.a.b(looper == null || looper == looperMyLooper);
        q1 q1Var = this.f23173f;
        this.f23168a.add(bVar);
        if (this.f23172e == null) {
            this.f23172e = looperMyLooper;
            this.f23169b.add(bVar);
            s(c0Var);
        } else if (q1Var != null) {
            h(bVar);
            bVar.a(this, q1Var);
        }
    }

    @Override // g6.q
    public final void f(q.b bVar) {
        ArrayList<q.b> arrayList = this.f23168a;
        arrayList.remove(bVar);
        if (!arrayList.isEmpty()) {
            g(bVar);
            return;
        }
        this.f23172e = null;
        this.f23173f = null;
        this.f23169b.clear();
        u();
    }

    @Override // g6.q
    public final void g(q.b bVar) {
        HashSet<q.b> hashSet = this.f23169b;
        boolean zIsEmpty = hashSet.isEmpty();
        hashSet.remove(bVar);
        if (zIsEmpty || !hashSet.isEmpty()) {
            return;
        }
        q();
    }

    @Override // g6.q
    public final void h(q.b bVar) {
        this.f23172e.getClass();
        HashSet<q.b> hashSet = this.f23169b;
        boolean zIsEmpty = hashSet.isEmpty();
        hashSet.add(bVar);
        if (zIsEmpty) {
            r();
        }
    }

    @Override // g6.q
    public final void i(Handler handler, com.google.android.exoplayer2.drm.d dVar) {
        handler.getClass();
        com.google.android.exoplayer2.drm.d.a aVar = this.f23171d;
        aVar.getClass();
        CopyOnWriteArrayList<com.google.android.exoplayer2.drm.d.a.C0084a> copyOnWriteArrayList = aVar.f9530c;
        com.google.android.exoplayer2.drm.d.a.C0084a c0084a = new com.google.android.exoplayer2.drm.d.a.C0084a();
        c0084a.f9531a = handler;
        c0084a.f9532b = dVar;
        copyOnWriteArrayList.add(c0084a);
    }

    @Override // g6.q
    public final void j(com.google.android.exoplayer2.drm.d dVar) {
        CopyOnWriteArrayList<com.google.android.exoplayer2.drm.d.a.C0084a> copyOnWriteArrayList = this.f23171d.f9530c;
        for (com.google.android.exoplayer2.drm.d.a.C0084a c0084a : copyOnWriteArrayList) {
            if (c0084a.f9532b == dVar) {
                copyOnWriteArrayList.remove(c0084a);
            }
        }
    }

    public final u.a o(q.a aVar) {
        return new u.a(this.f23170c.f23274c, 0, aVar, 0L);
    }

    public void q() {
    }

    public void r() {
    }

    public abstract void s(c7.c0 c0Var);

    public final void t(q1 q1Var) {
        this.f23173f = q1Var;
        ArrayList<q.b> arrayList = this.f23168a;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            q.b bVar = arrayList.get(i10);
            i10++;
            bVar.a(this, q1Var);
        }
    }

    public abstract void u();
}
