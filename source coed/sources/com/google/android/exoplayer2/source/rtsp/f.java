package com.google.android.exoplayer2.source.rtsp;

import ah.p5;
import android.net.Uri;
import android.os.Handler;
import androidx.mediarouter.media.b0;
import c5.m1;
import c5.p;
import c5.p0;
import c7.m;
import c7.x;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.source.rtsp.d.b;
import d7.j0;
import g6.a0;
import g6.o;
import g6.z;
import java.io.IOException;
import java.net.BindException;
import java.util.ArrayList;
import l5.u;
import l5.w;
import q9.l0;
import q9.m0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class f implements o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f9877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f9878b = j0.n(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f9879c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.source.rtsp.d f9880d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f9881e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f9882f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c5.j0 f9883g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a f9884h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public o.a f9885i;
    public l0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public IOException f9886k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public RtspMediaSource.a f9887l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f9888m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f9889n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f9890o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f9891p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f9892q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f9893r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f9894s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f9895t;

    public final class a implements l5.j, x.a<com.google.android.exoplayer2.source.rtsp.b>, z.c {
        public a() {
        }

        @Override // l5.j
        public final void a(u uVar) {
        }

        @Override // l5.j
        public final w b(int i10, int i11) {
            c cVar = (c) f.this.f9881e.get(i10);
            cVar.getClass();
            return cVar.f9903c;
        }

        public final void c(long j, r<n6.k> rVar) {
            com.google.android.exoplayer2.source.rtsp.b bVar;
            ArrayList arrayList = new ArrayList(rVar.size());
            for (int i10 = 0; i10 < rVar.size(); i10++) {
                String path = rVar.get(i10).f28881c.getPath();
                path.getClass();
                arrayList.add(path);
            }
            for (int i11 = 0; i11 < f.this.f9882f.size(); i11++) {
                b bVar2 = (b) f.this.f9882f.get(i11);
                if (!arrayList.contains(bVar2.f9898b.f9841b.f28871b.getPath())) {
                    f.this.f9887l = new RtspMediaSource.a("Server did not provide timing for track " + bVar2.f9898b.f9841b.f28871b);
                    return;
                }
            }
            for (int i12 = 0; i12 < rVar.size(); i12++) {
                n6.k kVar = rVar.get(i12);
                f fVar = f.this;
                Uri uri = kVar.f28881c;
                ArrayList arrayList2 = fVar.f9881e;
                int i13 = 0;
                while (true) {
                    if (i13 >= arrayList2.size()) {
                        bVar = null;
                        break;
                    }
                    if (!((c) arrayList2.get(i13)).f9904d) {
                        b bVar3 = ((c) arrayList2.get(i13)).f9901a;
                        if (bVar3.f9898b.f9841b.f28871b.equals(uri)) {
                            bVar = bVar3.f9898b;
                            break;
                        }
                    }
                    i13++;
                }
                if (bVar != null) {
                    long j10 = kVar.f28879a;
                    if (j10 != -9223372036854775807L) {
                        n6.b bVar4 = bVar.f9846g;
                        bVar4.getClass();
                        if (!bVar4.f28842h) {
                            bVar.f9846g.f28843i = j10;
                        }
                    }
                    int i14 = kVar.f28880b;
                    n6.b bVar5 = bVar.f9846g;
                    bVar5.getClass();
                    if (!bVar5.f28842h) {
                        bVar.f9846g.j = i14;
                    }
                    if (f.this.b()) {
                        long j11 = kVar.f28879a;
                        bVar.f9848i = j;
                        bVar.j = j11;
                    }
                }
            }
            if (f.this.b()) {
                f.this.f9889n = -9223372036854775807L;
            }
        }

        @Override // c7.x.a
        public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
            com.google.android.exoplayer2.source.rtsp.b bVar = (com.google.android.exoplayer2.source.rtsp.b) dVar;
            f fVar = f.this;
            if (!fVar.f9892q) {
                fVar.f9886k = iOException;
            } else if (iOException.getCause() instanceof BindException) {
                int i11 = fVar.f9894s;
                fVar.f9894s = i11 + 1;
                if (i11 < 3) {
                    return x.f5510d;
                }
            } else {
                fVar.f9887l = new RtspMediaSource.a(bVar.f9841b.f28871b.toString(), iOException);
            }
            return x.f5511e;
        }

        @Override // l5.j
        public final void e() {
            f fVar = f.this;
            fVar.f9878b.post(new p5(fVar, 10));
        }

        public final void f(String str, IOException iOException) {
            f.this.f9886k = iOException == null ? new IOException(str) : new IOException(str, iOException);
        }

        public final void g(n6.j jVar, l0 l0Var) {
            f fVar;
            long j = jVar.f28878b;
            int i10 = 0;
            while (true) {
                int i11 = l0Var.f31545d;
                fVar = f.this;
                if (i10 >= i11) {
                    break;
                }
                c cVar = fVar.new c((n6.h) l0Var.get(i10), i10, fVar.f9884h);
                fVar.f9881e.add(cVar);
                cVar.f9902b.f(cVar.f9901a.f9898b, fVar.f9879c, 0);
                i10++;
            }
            RtspMediaSource rtspMediaSource = (RtspMediaSource) fVar.f9883g.f5077a;
            rtspMediaSource.f9835k = c5.f.b(j - jVar.f28877a);
            rtspMediaSource.f9836l = !(j == -9223372036854775807L);
            rtspMediaSource.f9837m = j == -9223372036854775807L;
            rtspMediaSource.f9838n = false;
            rtspMediaSource.v();
        }

        @Override // c7.x.a
        public final /* bridge */ /* synthetic */ void m(x.d dVar, long j, long j10, boolean z10) {
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // c7.x.a
        public final void p(x.d dVar, long j, long j10) {
            com.google.android.exoplayer2.source.rtsp.b bVar = (com.google.android.exoplayer2.source.rtsp.b) dVar;
            f fVar = f.this;
            long jG = fVar.g();
            ArrayList arrayList = fVar.f9881e;
            if (jG != 0) {
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    c cVar = (c) arrayList.get(i10);
                    if (cVar.f9901a.f9898b == bVar) {
                        cVar.a();
                        return;
                    }
                }
                return;
            }
            if (fVar.f9895t) {
                return;
            }
            ArrayList arrayList2 = fVar.f9882f;
            ArrayList arrayList3 = fVar.f9881e;
            com.google.android.exoplayer2.source.rtsp.d dVar2 = fVar.f9880d;
            dVar2.getClass();
            try {
                dVar2.close();
                g gVar = new g(dVar2.new b());
                dVar2.f9861i = gVar;
                gVar.a(com.google.android.exoplayer2.source.rtsp.d.d(dVar2.f9855c));
                dVar2.j = null;
                dVar2.f9865n = false;
                dVar2.f9863l = null;
            } catch (IOException e10) {
                f.this.f9887l = new RtspMediaSource.a(e10);
            }
            com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a interfaceC0087aB = fVar.f9884h.b();
            if (interfaceC0087aB == null) {
                fVar.f9887l = new RtspMediaSource.a("No fallback data channel factory for TCP retry");
            } else {
                ArrayList arrayList4 = new ArrayList(arrayList3.size());
                ArrayList arrayList5 = new ArrayList(arrayList2.size());
                for (int i11 = 0; i11 < arrayList3.size(); i11++) {
                    c cVar2 = (c) arrayList3.get(i11);
                    boolean z10 = cVar2.f9904d;
                    b bVar2 = cVar2.f9901a;
                    if (z10) {
                        arrayList4.add(cVar2);
                    } else {
                        c cVar3 = fVar.new c(bVar2.f9897a, i11, interfaceC0087aB);
                        arrayList4.add(cVar3);
                        b bVar3 = cVar3.f9901a;
                        cVar3.f9902b.f(bVar3.f9898b, fVar.f9879c, 0);
                        if (arrayList2.contains(bVar2)) {
                            arrayList5.add(bVar3);
                        }
                    }
                }
                r rVarH = r.H(arrayList3);
                arrayList3.clear();
                arrayList3.addAll(arrayList4);
                arrayList2.clear();
                arrayList2.addAll(arrayList5);
                for (int i12 = 0; i12 < rVarH.size(); i12++) {
                    ((c) rVarH.get(i12)).a();
                }
            }
            fVar.f9895t = true;
        }

        @Override // g6.z.c
        public final void r() {
            f fVar = f.this;
            fVar.f9878b.post(new b0(fVar, 5));
        }
    }

    public final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final n6.h f9897a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final com.google.android.exoplayer2.source.rtsp.b f9898b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f9899c;

        public b(n6.h hVar, int i10, com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a interfaceC0087a) {
            this.f9897a = hVar;
            this.f9898b = new com.google.android.exoplayer2.source.rtsp.b(i10, hVar, new p(this, 2), f.this.f9879c, interfaceC0087a);
        }
    }

    public final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b f9901a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final x f9902b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final z f9903c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f9904d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f9905e;

        public c(n6.h hVar, int i10, com.google.android.exoplayer2.source.rtsp.a.InterfaceC0087a interfaceC0087a) {
            this.f9901a = f.this.new b(hVar, i10, interfaceC0087a);
            this.f9902b = new x(androidx.appcompat.view.menu.r.f(i10, "ExoPlayer:RtspMediaPeriod:RtspLoaderWrapper "));
            z zVar = new z(f.this.f9877a, null, null, null);
            this.f9903c = zVar;
            zVar.f23352g = f.this.f9879c;
        }

        public final void a() {
            if (this.f9904d) {
                return;
            }
            this.f9901a.f9898b.f9847h = true;
            this.f9904d = true;
            f fVar = f.this;
            ArrayList arrayList = fVar.f9881e;
            fVar.f9890o = true;
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                fVar.f9890o &= ((c) arrayList.get(i10)).f9904d;
            }
        }
    }

    public final class d implements a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9907a;

        public d(int i10) {
            this.f9907a = i10;
        }

        @Override // g6.a0
        public final void a() throws RtspMediaSource.a {
            RtspMediaSource.a aVar = f.this.f9887l;
            if (aVar != null) {
                throw aVar;
            }
        }

        @Override // g6.a0
        public final int b(p0 p0Var, f5.g gVar, int i10) {
            c cVar = (c) f.this.f9881e.get(this.f9907a);
            return cVar.f9903c.z(p0Var, gVar, i10, cVar.f9904d);
        }

        @Override // g6.a0
        public final int e(long j) {
            return 0;
        }

        @Override // g6.a0
        public final boolean isReady() {
            c cVar = (c) f.this.f9881e.get(this.f9907a);
            return cVar.f9903c.u(cVar.f9904d);
        }
    }

    public f(m mVar, l lVar, Uri uri, c5.j0 j0Var, String str) {
        this.f9877a = mVar;
        this.f9884h = lVar;
        this.f9883g = j0Var;
        a aVar = new a();
        this.f9879c = aVar;
        this.f9880d = new com.google.android.exoplayer2.source.rtsp.d(aVar, aVar, str, uri);
        this.f9881e = new ArrayList();
        this.f9882f = new ArrayList();
        this.f9889n = -9223372036854775807L;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void a(f fVar) {
        ArrayList arrayList = fVar.f9881e;
        if (fVar.f9891p || fVar.f9892q) {
            return;
        }
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            if (((c) arrayList.get(i10)).f9903c.t() == null) {
                return;
            }
        }
        fVar.f9892q = true;
        r rVarH = r.H(arrayList);
        r.a aVar = new r.a();
        for (int i11 = 0; i11 < rVarH.size(); i11++) {
            Format formatT = ((c) rVarH.get(i11)).f9903c.t();
            formatT.getClass();
            aVar.b(new TrackGroup(formatT));
        }
        fVar.j = aVar.c();
        o.a aVar2 = fVar.f9885i;
        aVar2.getClass();
        aVar2.e(fVar);
    }

    public final boolean b() {
        return this.f9889n != -9223372036854775807L;
    }

    @Override // g6.o
    public final long c(long j) {
        if (b()) {
            return this.f9889n;
        }
        ArrayList arrayList = this.f9881e;
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            if (!((c) arrayList.get(i10)).f9903c.E(j, false)) {
                this.f9888m = j;
                this.f9889n = j;
                com.google.android.exoplayer2.source.rtsp.d dVar = this.f9880d;
                com.google.android.exoplayer2.source.rtsp.d.c cVar = dVar.f9860h;
                Uri uri = dVar.f9855c;
                String str = dVar.j;
                str.getClass();
                cVar.getClass();
                cVar.c(cVar.a(5, str, m0.f31547g, uri));
                dVar.f9866o = j;
                for (int i11 = 0; i11 < this.f9881e.size(); i11++) {
                    c cVar2 = (c) this.f9881e.get(i11);
                    if (!cVar2.f9904d) {
                        n6.b bVar = cVar2.f9901a.f9898b.f9846g;
                        bVar.getClass();
                        synchronized (bVar.f28839e) {
                            bVar.f28844k = true;
                        }
                        cVar2.f9903c.B(false);
                        cVar2.f9903c.u = j;
                    }
                }
                break;
            }
        }
        return j;
    }

    public final void d() {
        ArrayList arrayList;
        int i10 = 0;
        boolean z10 = true;
        while (true) {
            arrayList = this.f9882f;
            if (i10 >= arrayList.size()) {
                break;
            }
            z10 &= ((b) arrayList.get(i10)).f9899c != null;
            i10++;
        }
        if (z10 && this.f9893r) {
            com.google.android.exoplayer2.source.rtsp.d dVar = this.f9880d;
            dVar.f9858f.addAll(arrayList);
            dVar.b();
        }
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        return j;
    }

    @Override // g6.b0
    public final long g() {
        if (!this.f9890o) {
            ArrayList arrayList = this.f9881e;
            if (!arrayList.isEmpty()) {
                if (b()) {
                    return this.f9889n;
                }
                boolean z10 = true;
                long jMin = Long.MAX_VALUE;
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    c cVar = (c) arrayList.get(i10);
                    if (!cVar.f9904d) {
                        jMin = Math.min(jMin, cVar.f9903c.n());
                        z10 = false;
                    }
                }
                return (z10 || jMin == Long.MIN_VALUE) ? this.f9888m : jMin;
            }
        }
        return Long.MIN_VALUE;
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        com.google.android.exoplayer2.source.rtsp.d dVar = this.f9880d;
        this.f9885i = aVar;
        try {
            Uri uri = dVar.f9855c;
            try {
                dVar.f9861i.a(com.google.android.exoplayer2.source.rtsp.d.d(uri));
                com.google.android.exoplayer2.source.rtsp.d.c cVar = dVar.f9860h;
                String str = dVar.j;
                cVar.getClass();
                cVar.c(cVar.a(4, str, m0.f31547g, uri));
            } catch (IOException e10) {
                j0.i(dVar.f9861i);
                throw e10;
            }
        } catch (IOException e11) {
            this.f9886k = e11;
            j0.i(dVar);
        }
    }

    @Override // g6.b0
    public final long i() {
        return g();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return !this.f9890o;
    }

    @Override // g6.o
    public final long k() {
        return -9223372036854775807L;
    }

    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        ArrayList arrayList;
        for (int i10 = 0; i10 < bVarArr.length; i10++) {
            if (a0VarArr[i10] != null && (bVarArr[i10] == null || !zArr[i10])) {
                a0VarArr[i10] = null;
            }
        }
        ArrayList arrayList2 = this.f9882f;
        arrayList2.clear();
        int i11 = 0;
        while (true) {
            int length = bVarArr.length;
            arrayList = this.f9881e;
            if (i11 >= length) {
                break;
            }
            com.google.android.exoplayer2.trackselection.b bVar = bVarArr[i11];
            if (bVar != null) {
                TrackGroup trackGroupI = bVar.i();
                l0 l0Var = this.j;
                l0Var.getClass();
                int iIndexOf = l0Var.indexOf(trackGroupI);
                c cVar = (c) arrayList.get(iIndexOf);
                cVar.getClass();
                arrayList2.add(cVar.f9901a);
                if (this.j.contains(trackGroupI) && a0VarArr[i11] == null) {
                    a0VarArr[i11] = new d(iIndexOf);
                    zArr2[i11] = true;
                }
            }
            i11++;
        }
        for (int i12 = 0; i12 < arrayList.size(); i12++) {
            c cVar2 = (c) arrayList.get(i12);
            if (!arrayList2.contains(cVar2.f9901a)) {
                cVar2.a();
            }
        }
        this.f9893r = true;
        d();
        return j;
    }

    @Override // g6.o
    public final void n() throws IOException {
        IOException iOException = this.f9886k;
        if (iOException != null) {
            throw iOException;
        }
    }

    @Override // g6.b0
    public final boolean o(long j) {
        return !this.f9890o;
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        d7.a.d(this.f9892q);
        l0 l0Var = this.j;
        l0Var.getClass();
        return new TrackGroupArray((TrackGroup[]) l0Var.toArray(new TrackGroup[0]));
    }

    @Override // g6.o
    public final void s(long j, boolean z10) throws Throwable {
        if (b()) {
            return;
        }
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f9881e;
            if (i10 >= arrayList.size()) {
                return;
            }
            c cVar = (c) arrayList.get(i10);
            if (!cVar.f9904d) {
                cVar.f9903c.h(j, z10, true);
            }
            i10++;
        }
    }

    @Override // g6.b0
    public final void t(long j) {
    }
}
