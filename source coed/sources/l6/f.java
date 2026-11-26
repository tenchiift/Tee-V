package l6;

import android.net.Uri;
import android.os.SystemClock;
import android.util.Pair;
import c7.c0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import d7.h0;
import d7.j0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import q9.l0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f27395a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c7.i f27396b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c7.i f27397c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.h f27398d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Uri[] f27399e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Format[] f27400f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final m6.i f27401g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TrackGroup f27402h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final List<Format> f27403i;
    public final bg.g j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f27404k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public byte[] f27405l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public g6.b f27406m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Uri f27407n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f27408o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public com.google.android.exoplayer2.trackselection.b f27409p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f27410q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f27411r;

    public static final class a extends i6.k {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public byte[] f27412l;
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public i6.e f27413a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f27414b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Uri f27415c;
    }

    public static final class c extends i6.b {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final List<m6.e.d> f27416e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f27417f;

        public c(long j, List list) {
            super(0L, list.size() - 1);
            this.f27417f = j;
            this.f27416e = list;
        }

        @Override // i6.n
        public final long a() {
            c();
            return this.f27417f + this.f27416e.get((int) this.f24346d).f28206e;
        }

        @Override // i6.n
        public final long b() {
            c();
            m6.e.d dVar = this.f27416e.get((int) this.f24346d);
            return this.f27417f + dVar.f28206e + dVar.f28204c;
        }
    }

    public static final class d extends b7.b {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f27418g;

        @Override // com.google.android.exoplayer2.trackselection.b
        public final int a() {
            return this.f27418g;
        }

        @Override // com.google.android.exoplayer2.trackselection.b
        public final Object g() {
            return null;
        }

        @Override // com.google.android.exoplayer2.trackselection.b
        public final void j(long j, long j10, List list, i6.n[] nVarArr) {
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            if (d(this.f27418g, jElapsedRealtime)) {
                for (int i10 = this.f4551b - 1; i10 >= 0; i10--) {
                    if (!d(i10, jElapsedRealtime)) {
                        this.f27418g = i10;
                        return;
                    }
                }
                throw new IllegalStateException();
            }
        }

        @Override // com.google.android.exoplayer2.trackselection.b
        public final int p() {
            return 0;
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final m6.e.d f27419a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f27420b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f27421c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f27422d;

        public e(m6.e.d dVar, long j, int i10) {
            this.f27419a = dVar;
            this.f27420b = j;
            this.f27421c = i10;
            this.f27422d = (dVar instanceof m6.e.a) && ((m6.e.a) dVar).f28197m;
        }
    }

    public f(h hVar, m6.i iVar, Uri[] uriArr, Format[] formatArr, g gVar, c0 c0Var, com.google.android.gms.internal.cast.h hVar2, List<Format> list) {
        this.f27395a = hVar;
        this.f27401g = iVar;
        this.f27399e = uriArr;
        this.f27400f = formatArr;
        this.f27398d = hVar2;
        this.f27403i = list;
        bg.g gVar2 = new bg.g();
        gVar2.f4694a = new l6.e(5, 1.0f, false);
        this.j = gVar2;
        this.f27405l = j0.f21518f;
        this.f27410q = -9223372036854775807L;
        c7.i iVarA = gVar.a();
        this.f27396b = iVarA;
        if (c0Var != null) {
            iVarA.h(c0Var);
        }
        this.f27397c = gVar.a();
        this.f27402h = new TrackGroup(formatArr);
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < uriArr.length; i10++) {
            if ((formatArr[i10].f9419e & 16384) == 0) {
                arrayList.add(Integer.valueOf(i10));
            }
        }
        TrackGroup trackGroup = this.f27402h;
        int[] iArrB = s9.a.b(arrayList);
        d dVar = new d(trackGroup, iArrB);
        dVar.f27418g = dVar.m(trackGroup.f9689b[iArrB[0]]);
        this.f27409p = dVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final i6.n[] a(i iVar, long j) {
        List listUnmodifiableList;
        f fVar = this;
        i iVar2 = iVar;
        int iA = iVar2 == null ? -1 : fVar.f27402h.a(iVar2.f24367d);
        int length = fVar.f27409p.length();
        i6.n[] nVarArr = new i6.n[length];
        boolean z10 = false;
        int i10 = 0;
        while (i10 < length) {
            int iE = fVar.f27409p.e(i10);
            Uri uri = fVar.f27399e[iE];
            m6.i iVar3 = fVar.f27401g;
            if (iVar3.h(uri)) {
                m6.e eVarG = iVar3.g(z10, uri);
                eVarG.getClass();
                long jC = eVarG.f28183h - iVar3.c();
                Pair<Long, Integer> pairC = fVar.c(iVar2, iE != iA, eVarG, jC, j);
                long jLongValue = ((Long) pairC.first).longValue();
                int iIntValue = ((Integer) pairC.second).intValue();
                long j10 = eVarG.f28185k;
                r rVar = eVarG.f28193s;
                r rVar2 = eVarG.f28192r;
                int i11 = (int) (jLongValue - j10);
                if (i11 < 0 || rVar2.size() < i11) {
                    r.b bVar = r.f31581b;
                    listUnmodifiableList = l0.f31543e;
                } else {
                    ArrayList arrayList = new ArrayList();
                    if (i11 < rVar2.size()) {
                        if (iIntValue != -1) {
                            m6.e.c cVar = (m6.e.c) rVar2.get(i11);
                            if (iIntValue == 0) {
                                arrayList.add(cVar);
                            } else if (iIntValue < cVar.f28201m.size()) {
                                r rVar3 = cVar.f28201m;
                                arrayList.addAll(rVar3.subList(iIntValue, rVar3.size()));
                            }
                            i11++;
                        }
                        arrayList.addAll(rVar2.subList(i11, rVar2.size()));
                        iIntValue = 0;
                    }
                    if (eVarG.f28188n != -9223372036854775807L) {
                        if (iIntValue == -1) {
                            iIntValue = 0;
                        }
                        if (iIntValue < rVar.size()) {
                            arrayList.addAll(rVar.subList(iIntValue, rVar.size()));
                        }
                    }
                    listUnmodifiableList = DesugarCollections.unmodifiableList(arrayList);
                }
                nVarArr[i10] = new c(jC, listUnmodifiableList);
            } else {
                nVarArr[i10] = i6.n.f24411a;
            }
            i10++;
            fVar = this;
            iVar2 = iVar;
            z10 = false;
        }
        return nVarArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final int b(i iVar) {
        int i10 = iVar.f27428o;
        if (i10 == -1) {
            return 1;
        }
        m6.e eVarG = this.f27401g.g(false, this.f27399e[this.f27402h.a(iVar.f24367d)]);
        eVarG.getClass();
        r rVar = eVarG.f28192r;
        int i11 = (int) (iVar.j - eVarG.f28185k);
        if (i11 < 0) {
            return 1;
        }
        r rVar2 = i11 < rVar.size() ? ((m6.e.c) rVar.get(i11)).f28201m : eVarG.f28193s;
        if (i10 >= rVar2.size()) {
            return 2;
        }
        m6.e.a aVar = (m6.e.a) rVar2.get(i10);
        if (aVar.f28197m) {
            return 0;
        }
        return j0.a(Uri.parse(h0.c(eVarG.f28217a, aVar.f28202a)), iVar.f24365b.f5414a) ? 1 : 2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final Pair<Long, Integer> c(i iVar, boolean z10, m6.e eVar, long j, long j10) {
        boolean z11 = true;
        int i10 = -1;
        if (iVar != null) {
            long jC = iVar.j;
            int i11 = iVar.f27428o;
            if (!z10) {
                if (!iVar.H) {
                    return new Pair<>(Long.valueOf(jC), Integer.valueOf(i11));
                }
                if (i11 == -1) {
                    jC = iVar.c();
                }
                return new Pair<>(Long.valueOf(jC), Integer.valueOf(i11 != -1 ? i11 + 1 : -1));
            }
        }
        long j11 = eVar.u;
        r rVar = eVar.f28193s;
        long j12 = eVar.f28185k;
        r rVar2 = eVar.f28192r;
        long j13 = j11 + j;
        if (iVar != null && !this.f27408o) {
            j10 = iVar.f24370g;
        }
        if (!eVar.f28189o && j10 >= j13) {
            return new Pair<>(Long.valueOf(j12 + ((long) rVar2.size())), -1);
        }
        long j14 = j10 - j;
        Long lValueOf = Long.valueOf(j14);
        if (this.f27401g.j() && iVar != null) {
            z11 = false;
        }
        int iE = j0.e(rVar2, lValueOf, z11);
        long j15 = ((long) iE) + j12;
        if (iE >= 0) {
            m6.e.c cVar = (m6.e.c) rVar2.get(iE);
            r rVar3 = j14 < cVar.f28206e + cVar.f28204c ? cVar.f28201m : rVar;
            for (int i12 = 0; i12 < rVar3.size(); i12++) {
                m6.e.a aVar = (m6.e.a) rVar3.get(i12);
                if (j14 < aVar.f28206e + aVar.f28204c) {
                    if (!aVar.f28196l) {
                        break;
                    }
                    j15 += rVar3 == rVar ? 1L : 0L;
                    i10 = i12;
                    break;
                }
            }
        }
        return new Pair<>(Long.valueOf(j15), Integer.valueOf(i10));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final a d(Uri uri, int i10) {
        if (uri == null) {
            return null;
        }
        bg.g gVar = this.j;
        byte[] bArr = (byte[]) ((l6.e) gVar.f4694a).remove(uri);
        if (bArr != null) {
            return null;
        }
        c7.l lVar = new c7.l(uri, 1, null, Collections.EMPTY_MAP, 0L, -1L, null, 1);
        Format format = this.f27400f[i10];
        int iP = this.f27409p.p();
        Object objG = this.f27409p.g();
        byte[] bArr2 = this.f27405l;
        a aVar = new a(this.f27397c, lVar, 3, format, iP, objG, -9223372036854775807L, -9223372036854775807L);
        if (bArr2 == null) {
            bArr2 = j0.f21518f;
        }
        aVar.j = bArr2;
        return aVar;
    }
}
