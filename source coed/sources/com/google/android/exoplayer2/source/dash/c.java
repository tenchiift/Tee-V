package com.google.android.exoplayer2.source.dash;

import android.os.SystemClock;
import c5.m1;
import c7.c0;
import c7.i;
import c7.u;
import c7.w;
import c7.y;
import com.google.android.exoplayer2.Format;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import d7.s;
import i6.e;
import i6.f;
import i6.g;
import i6.l;
import i6.m;
import i6.n;
import i6.o;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import k6.j;
import l5.h;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class c implements com.google.android.exoplayer2.source.dash.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y f9767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j6.a f9768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f9769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9770d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f9771e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f9772f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d.c f9773g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final b[] f9774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public com.google.android.exoplayer2.trackselection.b f9775i;
    public k6.c j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f9776k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public g6.b f9777l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f9778m;

    public static final class a implements com.google.android.exoplayer2.source.dash.a.InterfaceC0085a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i.a f9779a;

        public a(i.a aVar) {
            this.f9779a = aVar;
        }

        @Override // com.google.android.exoplayer2.source.dash.a.InterfaceC0085a
        public final c a(y yVar, k6.c cVar, j6.a aVar, int i10, int[] iArr, com.google.android.exoplayer2.trackselection.b bVar, int i11, long j, boolean z10, ArrayList arrayList, d.c cVar2, c0 c0Var) {
            i iVarA = this.f9779a.a();
            if (c0Var != null) {
                iVarA.h(c0Var);
            }
            return new c(yVar, cVar, aVar, i10, iArr, bVar, i11, iVarA, j, z10, arrayList, cVar2);
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final f f9780a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final j f9781b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final k6.b f9782c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final j6.c f9783d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f9784e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f9785f;

        public b(long j, j jVar, k6.b bVar, f fVar, long j10, j6.c cVar) {
            this.f9784e = j;
            this.f9781b = jVar;
            this.f9782c = bVar;
            this.f9785f = j10;
            this.f9780a = fVar;
            this.f9783d = cVar;
        }

        public final b a(long j, j jVar) throws g6.b {
            long jMo250b;
            long jMo250b2;
            j6.c cVarH = this.f9781b.h();
            j6.c cVarH2 = jVar.h();
            if (cVarH == null) {
                return new b(j, jVar, this.f9782c, this.f9780a, this.f9785f, cVarH);
            }
            if (!cVarH.c()) {
                return new b(j, jVar, this.f9782c, this.f9780a, this.f9785f, cVarH2);
            }
            long jK = cVarH.k(j);
            if (jK == 0) {
                return new b(j, jVar, this.f9782c, this.f9780a, this.f9785f, cVarH2);
            }
            long jMo251d = cVarH.mo251d();
            long jA = cVarH.a(jMo251d);
            long j10 = jK + jMo251d;
            long j11 = j10 - 1;
            long jE = cVarH.e(j11, j) + cVarH.a(j11);
            long jMo251d2 = cVarH2.mo251d();
            long jA2 = cVarH2.a(jMo251d2);
            long j12 = this.f9785f;
            if (jE != jA2) {
                if (jE < jA2) {
                    throw new g6.b();
                }
                if (jA2 < jA) {
                    jMo250b2 = j12 - (cVarH2.mo250b(jA, j) - jMo251d);
                } else {
                    jMo250b = cVarH.mo250b(jA2, j) - jMo251d2;
                }
                return new b(j, jVar, this.f9782c, this.f9780a, jMo250b2, cVarH2);
            }
            jMo250b = j10 - jMo251d2;
            jMo250b2 = jMo250b + j12;
            return new b(j, jVar, this.f9782c, this.f9780a, jMo250b2, cVarH2);
        }

        public final long b(long j) {
            j6.c cVar = this.f9783d;
            long j10 = this.f9784e;
            return (cVar.n(j10, j) + (cVar.f(j10, j) + this.f9785f)) - 1;
        }

        public final long c(long j) {
            return this.f9783d.e(j - this.f9785f, this.f9784e) + d(j);
        }

        public final long d(long j) {
            return this.f9783d.a(j - this.f9785f);
        }
    }

    /* JADX INFO: renamed from: com.google.android.exoplayer2.source.dash.c$c, reason: collision with other inner class name */
    public static final class C0086c extends i6.b {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final b f9786e;

        public C0086c(b bVar, long j, long j10) {
            super(j, j10);
            this.f9786e = bVar;
        }

        @Override // i6.n
        public final long a() {
            c();
            return this.f9786e.d(this.f24346d);
        }

        @Override // i6.n
        public final long b() {
            c();
            return this.f9786e.c(this.f24346d);
        }
    }

    public c(y yVar, k6.c cVar, j6.a aVar, int i10, int[] iArr, com.google.android.exoplayer2.trackselection.b bVar, int i11, i iVar, long j, boolean z10, ArrayList arrayList, d.c cVar2) {
        Format format;
        b[] bVarArr;
        h dVar;
        i6.d dVar2;
        this.f9767a = yVar;
        this.j = cVar;
        this.f9768b = aVar;
        this.f9769c = iArr;
        this.f9775i = bVar;
        this.f9770d = i11;
        this.f9771e = iVar;
        this.f9776k = i10;
        this.f9772f = j;
        d.c cVar3 = cVar2;
        this.f9773g = cVar3;
        long jD = cVar.d(i10);
        ArrayList<j> arrayListK = k();
        this.f9774h = new b[bVar.length()];
        int i12 = 0;
        int i13 = 0;
        while (i13 < this.f9774h.length) {
            j jVar = arrayListK.get(bVar.e(i13));
            k6.b bVarC = aVar.c(jVar.f26289b);
            b[] bVarArr2 = this.f9774h;
            k6.b bVar2 = bVarC == null ? jVar.f26289b.get(i12) : bVarC;
            Format format2 = jVar.f26288a;
            String str = format2.f9424k;
            if (s.k(str)) {
                if ("application/x-rawcc".equals(str)) {
                    dVar = new u5.a(format2);
                    format = format2;
                    bVarArr = bVarArr2;
                } else {
                    dVar2 = null;
                    bVarArr = bVarArr2;
                }
                long j10 = jD;
                bVarArr[i13] = new b(j10, jVar, bVar2, dVar2, 0L, jVar.h());
                i13++;
                cVar3 = cVar2;
                jD = j10;
                i12 = 0;
            } else if (str != null && (str.startsWith(MimeTypes.VIDEO_WEBM) || str.startsWith("audio/webm") || str.startsWith("application/webm") || str.startsWith("video/x-matroska") || str.startsWith("audio/x-matroska") || str.startsWith("application/x-matroska"))) {
                format = format2;
                bVarArr = bVarArr2;
                dVar = new q5.b(1);
            } else {
                format = format2;
                bVarArr = bVarArr2;
                dVar = new s5.d(z10 ? 4 : 0, null, null, arrayList, cVar3);
            }
            dVar2 = new i6.d(dVar, i11, format);
            long j11 = jD;
            bVarArr[i13] = new b(j11, jVar, bVar2, dVar2, 0L, jVar.h());
            i13++;
            cVar3 = cVar2;
            jD = j11;
            i12 = 0;
        }
    }

    @Override // i6.i
    public final void a() throws IOException {
        g6.b bVar = this.f9777l;
        if (bVar != null) {
            throw bVar;
        }
        this.f9767a.a();
    }

    @Override // com.google.android.exoplayer2.source.dash.a
    public final void b(com.google.android.exoplayer2.trackselection.b bVar) {
        this.f9775i = bVar;
    }

    @Override // i6.i
    public final boolean c(long j, e eVar, List<? extends m> list) {
        return false;
    }

    @Override // com.google.android.exoplayer2.source.dash.a
    public final void d(k6.c cVar, int i10) {
        b[] bVarArr = this.f9774h;
        try {
            this.j = cVar;
            this.f9776k = i10;
            long jD = cVar.d(i10);
            ArrayList<j> arrayListK = k();
            if (arrayListK == null) {
                this.f9777l = new g6.b();
                return;
            }
            for (int i11 = 0; i11 < bVarArr.length; i11++) {
                int iE = this.f9775i.e(i11);
                if (iE >= arrayListK.size()) {
                    this.f9777l = new g6.b();
                    return;
                }
                bVarArr[i11] = bVarArr[i11].a(jD, arrayListK.get(iE));
            }
        } catch (g6.b e10) {
            this.f9777l = e10;
        }
    }

    @Override // i6.i
    public final long f(long j, m1 m1Var) {
        for (b bVar : this.f9774h) {
            j6.c cVar = bVar.f9783d;
            j6.c cVar2 = bVar.f9783d;
            long j10 = bVar.f9785f;
            long j11 = bVar.f9784e;
            if (cVar != null) {
                long jMo250b = cVar.mo250b(j, j11) + j10;
                long jD = bVar.d(jMo250b);
                long jK = cVar2.k(j11);
                return m1Var.a(j, jD, (jD >= j || (jK != -1 && jMo250b >= ((cVar2.mo251d() + j10) + jK) - 1)) ? jD : bVar.d(jMo250b + 1));
            }
        }
        return j;
    }

    @Override // i6.i
    public final boolean g(e eVar, boolean z10, w.c cVar, w wVar) {
        w.b bVarA;
        long jMax;
        if (z10) {
            d.c cVar2 = this.f9773g;
            if (cVar2 != null) {
                long j = cVar2.f9801d;
                boolean z11 = j != -9223372036854775807L && j < eVar.f24370g;
                d dVar = d.this;
                if (dVar.f9792f.f26248d) {
                    if (!dVar.f9794h) {
                        if (z11) {
                            if (dVar.f9793g) {
                                dVar.f9794h = true;
                                dVar.f9793g = false;
                                DashMediaSource dashMediaSource = DashMediaSource.this;
                                dashMediaSource.C.removeCallbacks(dashMediaSource.f9708v);
                                dashMediaSource.z();
                                return true;
                            }
                        }
                    }
                    return true;
                }
            }
            boolean z12 = this.j.f26248d;
            b[] bVarArr = this.f9774h;
            if (!z12 && (eVar instanceof m)) {
                IOException iOException = cVar.f5508a;
                if ((iOException instanceof u.c) && ((u.c) iOException).f5496b == 404) {
                    b bVar = bVarArr[this.f9775i.m(eVar.f24367d)];
                    long jK = bVar.f9783d.k(bVar.f9784e);
                    if (jK != -1 && jK != 0) {
                        if (((m) eVar).c() > ((bVar.f9783d.mo251d() + bVar.f9785f) + jK) - 1) {
                            this.f9778m = true;
                            return true;
                        }
                    }
                }
            }
            b bVar2 = bVarArr[this.f9775i.m(eVar.f24367d)];
            j jVar = bVar2.f9781b;
            k6.b bVar3 = bVar2.f9782c;
            r<k6.b> rVar = jVar.f26289b;
            j6.a aVar = this.f9768b;
            k6.b bVarC = aVar.c(rVar);
            if (bVarC == null || bVar3.equals(bVarC)) {
                com.google.android.exoplayer2.trackselection.b bVar4 = this.f9775i;
                r<k6.b> rVar2 = bVar2.f9781b.f26289b;
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                int length = bVar4.length();
                int i10 = 0;
                for (int i11 = 0; i11 < length; i11++) {
                    if (bVar4.d(i11, jElapsedRealtime)) {
                        i10++;
                    }
                }
                HashSet hashSet = new HashSet();
                for (int i12 = 0; i12 < rVar2.size(); i12++) {
                    hashSet.add(Integer.valueOf(rVar2.get(i12).f26243c));
                }
                int size = hashSet.size();
                HashSet hashSet2 = new HashSet();
                ArrayList arrayListA = aVar.a(rVar2);
                for (int i13 = 0; i13 < arrayListA.size(); i13++) {
                    hashSet2.add(Integer.valueOf(((k6.b) arrayListA.get(i13)).f26243c));
                }
                w.a aVar2 = new w.a(size, size - hashSet2.size(), length, i10);
                if ((aVar2.a(2) || aVar2.a(1)) && (bVarA = ((c7.s) wVar).a(aVar2, cVar)) != null) {
                    long j10 = bVarA.f5507b;
                    int i14 = bVarA.f5506a;
                    if (aVar2.a(i14)) {
                        if (i14 == 2) {
                            com.google.android.exoplayer2.trackselection.b bVar5 = this.f9775i;
                            return bVar5.c(bVar5.m(eVar.f24367d), j10);
                        }
                        if (i14 == 1) {
                            long jElapsedRealtime2 = SystemClock.elapsedRealtime() + j10;
                            String str = bVar3.f26242b;
                            HashMap map = aVar.f25554a;
                            if (map.containsKey(str)) {
                                Long l10 = (Long) map.get(str);
                                int i15 = j0.f21513a;
                                jMax = Math.max(jElapsedRealtime2, l10.longValue());
                            } else {
                                jMax = jElapsedRealtime2;
                            }
                            map.put(str, Long.valueOf(jMax));
                            Integer numValueOf = Integer.valueOf(bVar3.f26243c);
                            HashMap map2 = aVar.f25555b;
                            if (map2.containsKey(numValueOf)) {
                                Long l11 = (Long) map2.get(numValueOf);
                                int i16 = j0.f21513a;
                                jElapsedRealtime2 = Math.max(jElapsedRealtime2, l11.longValue());
                            }
                            map2.put(numValueOf, Long.valueOf(jElapsedRealtime2));
                            return true;
                        }
                    }
                }
            }
            return true;
        }
        return false;
    }

    @Override // i6.i
    public final void h(e eVar) {
        if (eVar instanceof l) {
            int iM = this.f9775i.m(((l) eVar).f24367d);
            b[] bVarArr = this.f9774h;
            b bVar = bVarArr[iM];
            if (bVar.f9783d == null) {
                f fVar = bVar.f9780a;
                l5.u uVar = ((i6.d) fVar).f24356h;
                l5.c cVar = uVar instanceof l5.c ? (l5.c) uVar : null;
                if (cVar != null) {
                    j jVar = bVar.f9781b;
                    bVarArr[iM] = new b(bVar.f9784e, jVar, bVar.f9782c, fVar, bVar.f9785f, new j6.e(cVar, jVar.f26290c));
                }
            }
        }
        d.c cVar2 = this.f9773g;
        if (cVar2 != null) {
            long j = cVar2.f9801d;
            if (j == -9223372036854775807L || eVar.f24371h > j) {
                cVar2.f9801d = eVar.f24371h;
            }
            d.this.f9793g = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:31:0x009d A[ORIG_RETURN, RETURN] */
    @Override // i6.i
    public final void i(long j, long j10, List<? extends m> list, g gVar) {
        long j11;
        List<? extends m> list2;
        m mVar;
        b[] bVarArr;
        long jMax;
        e jVar;
        boolean z10;
        if (this.f9777l != null) {
            return;
        }
        long j12 = j10 - j;
        long jB = c5.f.b(this.j.b(this.f9776k).f26276b) + c5.f.b(this.j.f26245a) + j10;
        d.c cVar = this.f9773g;
        if (cVar != null) {
            d dVar = d.this;
            k6.c cVar2 = dVar.f9792f;
            d.b bVar = dVar.f9788b;
            if (cVar2.f26248d) {
                if (dVar.f9794h) {
                    z10 = true;
                } else {
                    j11 = -9223372036854775807L;
                    Map.Entry<Long, Long> entryCeilingEntry = dVar.f9791e.ceilingEntry(Long.valueOf(cVar2.f26252h));
                    if (entryCeilingEntry == null || entryCeilingEntry.getValue().longValue() >= jB) {
                        z10 = false;
                    } else {
                        long jLongValue = entryCeilingEntry.getKey().longValue();
                        DashMediaSource dashMediaSource = DashMediaSource.this;
                        long j13 = dashMediaSource.M;
                        if (j13 == -9223372036854775807L || j13 < jLongValue) {
                            dashMediaSource.M = jLongValue;
                        }
                        z10 = true;
                    }
                    if (z10 && dVar.f9793g) {
                        dVar.f9794h = true;
                        dVar.f9793g = false;
                        DashMediaSource dashMediaSource2 = DashMediaSource.this;
                        dashMediaSource2.C.removeCallbacks(dashMediaSource2.f9708v);
                        dashMediaSource2.z();
                    }
                }
                if (z10) {
                    return;
                }
            } else {
                z10 = false;
            }
            j11 = -9223372036854775807L;
            if (z10) {
                return;
            }
        } else {
            j11 = -9223372036854775807L;
        }
        long jB2 = c5.f.b(j0.u(this.f9772f));
        k6.c cVar3 = this.j;
        long j14 = cVar3.f26245a;
        long jB3 = j14 == j11 ? j11 : jB2 - c5.f.b(j14 + cVar3.b(this.f9776k).f26276b);
        if (list.isEmpty()) {
            list2 = list;
            mVar = null;
        } else {
            list2 = list;
            mVar = list2.get(list.size() - 1);
        }
        int length = this.f9775i.length();
        n[] nVarArr = new n[length];
        int i10 = 0;
        while (true) {
            bVarArr = this.f9774h;
            if (i10 >= length) {
                break;
            }
            b bVar2 = bVarArr[i10];
            long j15 = j11;
            j6.c cVar4 = bVar2.f9783d;
            int i11 = length;
            long j16 = bVar2.f9785f;
            long j17 = bVar2.f9784e;
            n.a aVar = n.f24411a;
            if (cVar4 == null) {
                nVarArr[i10] = aVar;
            } else {
                long jF = cVar4.f(j17, jB2) + j16;
                long jB4 = bVar2.b(jB2);
                long jC = mVar != null ? mVar.c() : j0.l(bVar2.f9783d.mo250b(j10, j17) + j16, jF, jB4);
                if (jC < jF) {
                    nVarArr[i10] = aVar;
                } else {
                    nVarArr[i10] = new C0086c(bVar2, jC, jB4);
                }
            }
            i10++;
            j11 = j15;
            length = i11;
        }
        long j18 = j11;
        if (this.j.f26248d) {
            long jC2 = bVarArr[0].c(bVarArr[0].b(jB2));
            k6.c cVar5 = this.j;
            long j19 = cVar5.f26245a;
            jMax = Math.max(0L, Math.min(j19 == j18 ? j18 : jB2 - c5.f.b(j19 + cVar5.b(this.f9776k).f26276b), jC2) - j);
        } else {
            j12 = j12;
            jMax = j18;
        }
        this.f9775i.j(j12, jMax, list2, nVarArr);
        int iA = this.f9775i.a();
        b bVar3 = bVarArr[iA];
        k6.b bVarC = this.f9768b.c(bVar3.f9781b.f26289b);
        if (bVarC != null && !bVarC.equals(bVar3.f9782c)) {
            b bVar4 = new b(bVar3.f9784e, bVar3.f9781b, bVarC, bVar3.f9780a, bVar3.f9785f, bVar3.f9783d);
            bVarArr[iA] = bVar4;
            bVar3 = bVar4;
        }
        long j20 = bVar3.f9785f;
        long j21 = bVar3.f9784e;
        j6.c cVar6 = bVar3.f9783d;
        k6.b bVar5 = bVar3.f9782c;
        f fVar = bVar3.f9780a;
        j jVar2 = bVar3.f9781b;
        if (fVar != null) {
            k6.i iVar = ((i6.d) fVar).f24357i == null ? jVar2.f26292e : null;
            k6.i iVarL = cVar6 == null ? jVar2.l() : null;
            if (iVar != null || iVarL != null) {
                Format formatO = this.f9775i.o();
                int iP = this.f9775i.p();
                Object objG = this.f9775i.g();
                if (iVar != null) {
                    k6.i iVarA = iVar.a(iVarL, bVar5.f26241a);
                    if (iVarA != null) {
                        iVar = iVarA;
                    }
                } else {
                    iVar = iVarL;
                }
                gVar.f24373a = new l(this.f9771e, j6.d.a(jVar2, bVar5.f26241a, iVar, 0), formatO, iP, objG, bVar3.f9780a);
                return;
            }
        }
        boolean z11 = j21 != j18;
        if (cVar6.k(j21) == 0) {
            gVar.f24374b = z11;
            return;
        }
        long jF2 = cVar6.f(j21, jB2) + j20;
        long jB5 = bVar3.b(jB2);
        long jC3 = mVar != null ? mVar.c() : j0.l(cVar6.mo250b(j10, j21) + j20, jF2, jB5);
        if (jC3 < jF2) {
            this.f9777l = new g6.b();
            return;
        }
        if (jC3 > jB5 || (this.f9778m && jC3 >= jB5)) {
            gVar.f24374b = z11;
            return;
        }
        if (z11 && bVar3.d(jC3) >= j21) {
            gVar.f24374b = true;
            return;
        }
        int iMin = (int) Math.min(1, (jB5 - jC3) + 1);
        if (j21 != j18) {
            while (iMin > 1 && bVar3.d((((long) iMin) + jC3) - 1) >= j21) {
                iMin--;
            }
        }
        long j22 = list.isEmpty() ? j10 : j18;
        Format formatO2 = this.f9775i.o();
        int iP2 = this.f9775i.p();
        Object objG2 = this.f9775i.g();
        long jD = bVar3.d(jC3);
        k6.i iVarJ = cVar6.j(jC3 - j20);
        i iVar2 = this.f9771e;
        if (fVar == null) {
            jVar = new o(iVar2, j6.d.a(jVar2, bVar5.f26241a, iVarJ, cVar6.c() || (jB3 > j18 ? 1 : (jB3 == j18 ? 0 : -1)) == 0 || (bVar3.c(jC3) > jB3 ? 1 : (bVar3.c(jC3) == jB3 ? 0 : -1)) <= 0 ? 0 : 8), formatO2, iP2, objG2, jD, bVar3.c(jC3), jC3, this.f9770d, formatO2);
        } else {
            long j23 = jC3;
            int i12 = 1;
            int i13 = 1;
            while (i12 < iMin) {
                k6.i iVarA2 = iVarJ.a(cVar6.j((j23 + ((long) i12)) - j20), bVar5.f26241a);
                if (iVarA2 == null) {
                    break;
                }
                i13++;
                i12++;
                iVarJ = iVarA2;
            }
            long j24 = (j23 + ((long) i13)) - 1;
            long jC4 = bVar3.c(j24);
            jVar = new i6.j(iVar2, j6.d.a(jVar2, bVar5.f26241a, iVarJ, cVar6.c() || (jB3 > j18 ? 1 : (jB3 == j18 ? 0 : -1)) == 0 || (bVar3.c(j24) > jB3 ? 1 : (bVar3.c(j24) == jB3 ? 0 : -1)) <= 0 ? 0 : 8), formatO2, iP2, objG2, jD, jC4, j22, (j21 == j18 || j21 > jC4) ? j18 : j21, j23, i13, -jVar2.f26290c, bVar3.f9780a);
        }
        gVar.f24373a = jVar;
    }

    @Override // i6.i
    public final int j(long j, List<? extends m> list) {
        return (this.f9777l != null || this.f9775i.length() < 2) ? list.size() : this.f9775i.l(j, list);
    }

    public final ArrayList<j> k() {
        List<k6.a> list = this.j.b(this.f9776k).f26277c;
        ArrayList<j> arrayList = new ArrayList<>();
        for (int i10 : this.f9769c) {
            if (i10 >= list.size()) {
                return null;
            }
            arrayList.addAll(list.get(i10).f26237c);
        }
        return arrayList;
    }

    @Override // i6.i
    public final void release() {
        for (b bVar : this.f9774h) {
            f fVar = bVar.f9780a;
            if (fVar != null) {
                ((i6.d) fVar).f24349a.release();
            }
        }
    }
}
