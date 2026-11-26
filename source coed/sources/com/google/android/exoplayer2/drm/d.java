package com.google.android.exoplayer2.drm;

import android.os.Handler;
import com.applovin.impl.ka;
import com.applovin.impl.p9;
import com.applovin.impl.sdk.d0;
import d7.j0;
import g6.q;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public interface d {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9528a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final q.a f9529b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final CopyOnWriteArrayList<C0084a> f9530c;

        /* JADX INFO: renamed from: com.google.android.exoplayer2.drm.d$a$a, reason: collision with other inner class name */
        public static final class C0084a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public Handler f9531a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public d f9532b;
        }

        public a() {
            this(new CopyOnWriteArrayList(), 0, null);
        }

        public a(CopyOnWriteArrayList<C0084a> copyOnWriteArrayList, int i10, q.a aVar) {
            this.f9530c = copyOnWriteArrayList;
            this.f9528a = i10;
            this.f9529b = aVar;
        }

        public final void a() {
            for (C0084a c0084a : this.f9530c) {
                j0.I(c0084a.f9531a, new com.applovin.impl.adview.q(4, this, c0084a.f9532b));
            }
        }

        public final void b() {
            for (C0084a c0084a : this.f9530c) {
                j0.I(c0084a.f9531a, new p9(7, this, c0084a.f9532b));
            }
        }

        public final void c(final int i10) {
            for (C0084a c0084a : this.f9530c) {
                final d dVar = c0084a.f9532b;
                j0.I(c0084a.f9531a, new Runnable() { // from class: h5.d
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.google.android.exoplayer2.drm.d.a aVar = this.f23835a;
                        int i11 = aVar.f9528a;
                        q.a aVar2 = aVar.f9529b;
                        com.google.android.exoplayer2.drm.d dVar2 = dVar;
                        dVar2.getClass();
                        dVar2.B(i11, aVar2, i10);
                    }
                });
            }
        }

        public final void d(Exception exc) {
            for (C0084a c0084a : this.f9530c) {
                j0.I(c0084a.f9531a, new d0(this, c0084a.f9532b, exc, 1));
            }
        }

        public final void e() {
            for (C0084a c0084a : this.f9530c) {
                j0.I(c0084a.f9531a, new ka(5, this, c0084a.f9532b));
            }
        }
    }

    void B(int i10, q.a aVar, int i11);

    void G(int i10, q.a aVar, Exception exc);

    void O(int i10, q.a aVar);

    void l(int i10, q.a aVar);

    void s(int i10, q.a aVar);
}
