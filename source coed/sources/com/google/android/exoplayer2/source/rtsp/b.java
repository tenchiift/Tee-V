package com.google.android.exoplayer2.source.rtsp;

import android.os.Handler;
import c5.p;
import c7.x;
import d7.j0;
import l5.t;

/* JADX INFO: loaded from: classes.dex */
public final class b implements x.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9840a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n6.h f9841b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p f9842c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l5.j f9843d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a.InterfaceC0087a f9845f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public n6.b f9846g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile boolean f9847h;
    public volatile long j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Handler f9844e = j0.n(null);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile long f9848i = -9223372036854775807L;

    public b(int i10, n6.h hVar, p pVar, l5.j jVar, a.InterfaceC0087a interfaceC0087a) {
        this.f9840a = i10;
        this.f9841b = hVar;
        this.f9842c = pVar;
        this.f9843d = jVar;
        this.f9845f = interfaceC0087a;
    }

    @Override // c7.x.d
    public final void a() throws Throwable {
        a aVar = null;
        try {
            a aVarA = this.f9845f.a(this.f9840a);
            try {
                this.f9844e.post(new com.applovin.impl.mediation.x(this, aVarA.a(), aVarA, 2));
                l5.e eVar = new l5.e(aVarA, 0L, -1L);
                n6.b bVar = new n6.b(this.f9841b.f28870a, this.f9840a);
                this.f9846g = bVar;
                bVar.e(this.f9843d);
                while (!this.f9847h) {
                    if (this.f9848i != -9223372036854775807L) {
                        this.f9846g.b(this.j, this.f9848i);
                        this.f9848i = -9223372036854775807L;
                    }
                    if (this.f9846g.i(eVar, new t()) == -1) {
                        break;
                    }
                }
                j0.h(aVarA);
            } catch (Throwable th2) {
                th = th2;
                aVar = aVarA;
                j0.h(aVar);
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
        }
    }

    @Override // c7.x.d
    public final void b() {
        this.f9847h = true;
    }
}
