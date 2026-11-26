package com.google.android.exoplayer2.source.smoothstreaming;

import a1.h;
import c5.m1;
import c7.c0;
import c7.m;
import c7.w;
import c7.y;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.d;
import com.google.android.exoplayer2.drm.e;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import g6.a0;
import g6.b0;
import g6.o;
import g6.u;
import h5.i;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c implements o, b0.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b.a f9977a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c0 f9978b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final y f9979c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f9980d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d.a f9981e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final w f9982f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final u.a f9983g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m f9984h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TrackGroupArray f9985i;
    public final h j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public o.a f9986k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public q6.a f9987l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i6.h<b>[] f9988m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public com.google.android.exoplayer2.ui.b f9989n;

    public c(q6.a aVar, a.C0088a c0088a, c0 c0Var, h hVar, e eVar, d.a aVar2, w wVar, u.a aVar3, y yVar, m mVar) {
        this.f9987l = aVar;
        this.f9977a = c0088a;
        this.f9978b = c0Var;
        this.f9979c = yVar;
        this.f9980d = eVar;
        this.f9981e = aVar2;
        this.f9982f = wVar;
        this.f9983g = aVar3;
        this.f9984h = mVar;
        this.j = hVar;
        TrackGroup[] trackGroupArr = new TrackGroup[aVar.f31382f.length];
        int i10 = 0;
        while (true) {
            q6.a.b[] bVarArr = aVar.f31382f;
            if (i10 >= bVarArr.length) {
                this.f9985i = new TrackGroupArray(trackGroupArr);
                i6.h<b>[] hVarArr = new i6.h[0];
                this.f9988m = hVarArr;
                hVar.getClass();
                this.f9989n = new com.google.android.exoplayer2.ui.b(hVarArr);
                return;
            }
            Format[] formatArr = bVarArr[i10].j;
            Format[] formatArr2 = new Format[formatArr.length];
            for (int i11 = 0; i11 < formatArr.length; i11++) {
                Format format = formatArr[i11];
                Class<? extends i> clsC = eVar.c(format);
                Format.b bVarA = format.a();
                bVarA.D = clsC;
                formatArr2[i11] = new Format(bVarA);
            }
            trackGroupArr[i10] = new TrackGroup(formatArr2);
            i10++;
        }
    }

    @Override // g6.b0.a
    public final void a(b0 b0Var) {
        this.f9986k.a(this);
    }

    @Override // g6.o
    public final long c(long j) {
        for (i6.h<b> hVar : this.f9988m) {
            hVar.A(j);
        }
        return j;
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        for (i6.h<b> hVar : this.f9988m) {
            if (hVar.f24375a == 2) {
                return hVar.f24379e.f(j, m1Var);
            }
        }
        return j;
    }

    @Override // g6.b0
    public final long g() {
        return this.f9989n.g();
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        this.f9986k = aVar;
        aVar.e(this);
    }

    @Override // g6.b0
    public final long i() {
        return this.f9989n.i();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f9989n.isLoading();
    }

    @Override // g6.o
    public final long k() {
        return -9223372036854775807L;
    }

    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        com.google.android.exoplayer2.trackselection.b bVar;
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < bVarArr.length; i10++) {
            a0 a0Var = a0VarArr[i10];
            if (a0Var != null) {
                i6.h hVar = (i6.h) a0Var;
                com.google.android.exoplayer2.trackselection.b bVar2 = bVarArr[i10];
                if (bVar2 == null || !zArr[i10]) {
                    hVar.z(null);
                    a0VarArr[i10] = null;
                } else {
                    ((b) hVar.f24379e).b(bVar2);
                    arrayList.add(hVar);
                }
            }
            if (a0VarArr[i10] == null && (bVar = bVarArr[i10]) != null) {
                int iA = this.f9985i.a(bVar.i());
                i6.h hVar2 = new i6.h(this.f9987l.f31382f[iA].f31388a, null, null, this.f9977a.a(this.f9979c, this.f9987l, iA, bVar, this.f9978b), this, this.f9984h, j, this.f9980d, this.f9981e, this.f9982f, this.f9983g);
                arrayList.add(hVar2);
                a0VarArr[i10] = hVar2;
                zArr2[i10] = true;
            }
        }
        i6.h<b>[] hVarArr = new i6.h[arrayList.size()];
        this.f9988m = hVarArr;
        arrayList.toArray(hVarArr);
        i6.h<b>[] hVarArr2 = this.f9988m;
        this.j.getClass();
        this.f9989n = new com.google.android.exoplayer2.ui.b(hVarArr2);
        return j;
    }

    @Override // g6.o
    public final void n() throws IOException {
        this.f9979c.a();
    }

    @Override // g6.b0
    public final boolean o(long j) {
        return this.f9989n.o(j);
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        return this.f9985i;
    }

    @Override // g6.o
    public final void s(long j, boolean z10) {
        for (i6.h<b> hVar : this.f9988m) {
            hVar.s(j, z10);
        }
    }

    @Override // g6.b0
    public final void t(long j) {
        this.f9989n.t(j);
    }
}
