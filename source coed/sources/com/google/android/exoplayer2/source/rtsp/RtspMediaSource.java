package com.google.android.exoplayer2.source.rtsp;

import android.net.Uri;
import c5.n0;
import c5.q1;
import c5.t0;
import c7.c0;
import c7.m;
import d7.j0;
import g6.d0;
import g6.o;
import g6.q;
import g6.v;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class RtspMediaSource extends g6.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final t0 f9832g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l f9833h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f9834i;
    public final Uri j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f9835k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f9836l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f9837m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f9838n;

    public static final class Factory implements v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f9839a = "ExoPlayerLib/2.15.1";
    }

    public static final class a extends IOException {
    }

    static {
        n0.a("goog.exo.rtsp");
    }

    public RtspMediaSource(t0 t0Var, l lVar, String str) {
        this.f9832g = t0Var;
        this.f9833h = lVar;
        this.f9834i = str;
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        this.j = fVar.f5267a;
        this.f9835k = -9223372036854775807L;
        this.f9838n = true;
    }

    @Override // g6.q
    public final t0 c() {
        return this.f9832g;
    }

    @Override // g6.q
    public final void k() {
    }

    @Override // g6.q
    public final void l(o oVar) {
        f fVar = (f) oVar;
        ArrayList arrayList = fVar.f9881e;
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            f.c cVar = (f.c) arrayList.get(i10);
            if (!cVar.f9905e) {
                cVar.f9902b.e(null);
                cVar.f9903c.A();
                cVar.f9905e = true;
            }
        }
        j0.i(fVar.f9880d);
        fVar.f9891p = true;
    }

    @Override // g6.q
    public final o n(q.a aVar, m mVar, long j) {
        return new f(mVar, this.f9833h, this.j, new c5.j0(this), this.f9834i);
    }

    @Override // g6.a
    public final void s(c0 c0Var) {
        v();
    }

    @Override // g6.a
    public final void u() {
    }

    public final void v() {
        q1 d0Var = new d0(this.f9835k, this.f9836l, this.f9837m, this.f9832g);
        if (this.f9838n) {
            d0Var = new n6.g(d0Var);
        }
        t(d0Var);
    }
}
