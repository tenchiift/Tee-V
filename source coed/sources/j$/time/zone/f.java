package j$.time.zone;

import j$.time.Instant;
import j$.time.chrono.t;
import j$.time.j;
import j$.time.l;
import j$.time.temporal.o;
import j$.time.x;
import j$.util.Objects;
import j$.util.concurrent.ConcurrentHashMap;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Serializable {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final long[] f24828i = new long[0];
    public static final e[] j = new e[0];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final j$.time.h[] f24829k = new j$.time.h[0];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final b[] f24830l = new b[0];
    private static final long serialVersionUID = 3044319355680032515L;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long[] f24831a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x[] f24832b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f24833c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j$.time.h[] f24834d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x[] f24835e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final e[] f24836f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final TimeZone f24837g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final transient ConcurrentHashMap f24838h = new ConcurrentHashMap();

    public f(x xVar) {
        x[] xVarArr = {xVar};
        this.f24832b = xVarArr;
        long[] jArr = f24828i;
        this.f24831a = jArr;
        this.f24833c = jArr;
        this.f24834d = f24829k;
        this.f24835e = xVarArr;
        this.f24836f = j;
        this.f24837g = null;
    }

    public f(TimeZone timeZone) {
        x[] xVarArr = {g(timeZone.getRawOffset())};
        this.f24832b = xVarArr;
        long[] jArr = f24828i;
        this.f24831a = jArr;
        this.f24833c = jArr;
        this.f24834d = f24829k;
        this.f24835e = xVarArr;
        this.f24836f = j;
        this.f24837g = timeZone;
    }

    public f(long[] jArr, x[] xVarArr, long[] jArr2, x[] xVarArr2, e[] eVarArr) {
        this.f24831a = jArr;
        this.f24832b = xVarArr;
        this.f24833c = jArr2;
        this.f24835e = xVarArr2;
        this.f24836f = eVarArr;
        if (jArr2.length == 0) {
            this.f24834d = f24829k;
        } else {
            ArrayList arrayList = new ArrayList();
            int i10 = 0;
            while (i10 < jArr2.length) {
                int i11 = i10 + 1;
                b bVar = new b(jArr2[i10], xVarArr2[i10], xVarArr2[i11]);
                if (bVar.i()) {
                    arrayList.add(bVar.f24814b);
                    arrayList.add(bVar.f24814b.I(bVar.f24816d.f24804b - bVar.f24815c.f24804b));
                } else {
                    arrayList.add(bVar.f24814b.I(bVar.f24816d.f24804b - bVar.f24815c.f24804b));
                    arrayList.add(bVar.f24814b);
                }
                i10 = i11;
            }
            this.f24834d = (j$.time.h[]) arrayList.toArray(new j$.time.h[arrayList.size()]);
        }
        this.f24837g = null;
    }

    public static Object a(j$.time.h hVar, b bVar) {
        j$.time.h hVar2 = bVar.f24814b;
        if (bVar.i()) {
            if (hVar.E(hVar2)) {
                return bVar.f24815c;
            }
            if (!hVar.E(bVar.f24814b.I(bVar.f24816d.f24804b - bVar.f24815c.f24804b))) {
                return bVar.f24816d;
            }
        } else {
            if (!hVar.E(hVar2)) {
                return bVar.f24816d;
            }
            if (hVar.E(bVar.f24814b.I(bVar.f24816d.f24804b - bVar.f24815c.f24804b))) {
                return bVar.f24815c;
            }
        }
        return bVar;
    }

    public static int c(long j10, x xVar) {
        return j$.time.f.L(j$.com.android.tools.r8.a.A(j10 + ((long) xVar.f24804b), 86400)).f24672a;
    }

    public static x g(int i10) {
        return x.J(i10 / 1000);
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new a(this.f24837g != null ? (byte) 100 : (byte) 1, this);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final b[] b(int i10) {
        j$.time.f fVarD;
        b[] bVarArr = f24830l;
        Integer numValueOf = Integer.valueOf(i10);
        b[] bVarArr2 = (b[]) this.f24838h.get(numValueOf);
        if (bVarArr2 != null) {
            return bVarArr2;
        }
        long j10 = 1;
        final int i11 = 0;
        final int i12 = 1;
        if (this.f24837g != null) {
            if (i10 < 1800) {
                return bVarArr;
            }
            j$.time.h hVar = j$.time.h.f24725c;
            j$.time.f fVarK = j$.time.f.K(i10 - 1, 12, 31);
            j$.time.temporal.a.HOUR_OF_DAY.s(0);
            long jS = j$.com.android.tools.r8.a.s(new j$.time.h(fVarK, j.f24734h[0]), this.f24832b[0]);
            long j11 = 1000;
            int offset = this.f24837g.getOffset(jS * 1000);
            long j12 = 31968000 + jS;
            while (jS < j12) {
                long j13 = jS + 7776000;
                long j14 = j11;
                if (offset != this.f24837g.getOffset(j13 * j14)) {
                    while (j13 - jS > j10) {
                        long jA = j$.com.android.tools.r8.a.A(j13 + jS, 2L);
                        if (this.f24837g.getOffset(jA * j14) == offset) {
                            jS = jA;
                        } else {
                            j13 = jA;
                        }
                        j10 = 1;
                    }
                    if (this.f24837g.getOffset(jS * j14) == offset) {
                        jS = j13;
                    }
                    x xVarG = g(offset);
                    int offset2 = this.f24837g.getOffset(jS * j14);
                    x xVarG2 = g(offset2);
                    if (c(jS, xVarG2) == i10) {
                        bVarArr = (b[]) Arrays.copyOf(bVarArr, bVarArr.length + 1);
                        bVarArr[bVarArr.length - 1] = new b(jS, xVarG, xVarG2);
                    }
                    offset = offset2;
                } else {
                    jS = j13;
                }
                j11 = j14;
                j10 = 1;
            }
            if (1916 <= i10 && i10 < 2100) {
                this.f24838h.putIfAbsent(numValueOf, bVarArr);
            }
            return bVarArr;
        }
        e[] eVarArr = this.f24836f;
        b[] bVarArr3 = new b[eVarArr.length];
        int i13 = 0;
        while (i13 < eVarArr.length) {
            e eVar = eVarArr[i13];
            byte b10 = eVar.f24820b;
            if (b10 < 0) {
                l lVar = eVar.f24819a;
                long j15 = i10;
                t.f24652c.getClass();
                int iD = lVar.D(t.j(j15)) + 1 + eVar.f24820b;
                j$.time.f fVar = j$.time.f.f24670d;
                j$.time.temporal.a.YEAR.s(j15);
                Objects.requireNonNull(lVar, "month");
                j$.time.temporal.a.DAY_OF_MONTH.s(iD);
                fVarD = j$.time.f.D(i10, lVar.getValue(), iD);
                j$.time.c cVar = eVar.f24821c;
                if (cVar != null) {
                    final int value = cVar.getValue();
                    fVarD = fVarD.j(new o() { // from class: j$.time.temporal.p
                        @Override // j$.time.temporal.o
                        public final m o(m mVar) {
                            switch (i12) {
                                case 0:
                                    int i14 = mVar.i(a.DAY_OF_WEEK);
                                    int i15 = value;
                                    if (i14 == i15) {
                                        return mVar;
                                    }
                                    int i16 = i14 - i15;
                                    return mVar.d(i16 >= 0 ? 7 - i16 : -i16, b.DAYS);
                                default:
                                    int i17 = mVar.i(a.DAY_OF_WEEK);
                                    int i18 = value;
                                    if (i17 == i18) {
                                        return mVar;
                                    }
                                    int i19 = i18 - i17;
                                    return mVar.s(i19 >= 0 ? 7 - i19 : -i19, b.DAYS);
                            }
                        }
                    });
                }
            } else {
                l lVar2 = eVar.f24819a;
                j$.time.f fVar2 = j$.time.f.f24670d;
                j$.time.temporal.a.YEAR.s(i10);
                Objects.requireNonNull(lVar2, "month");
                j$.time.temporal.a.DAY_OF_MONTH.s(b10);
                fVarD = j$.time.f.D(i10, lVar2.getValue(), b10);
                j$.time.c cVar2 = eVar.f24821c;
                if (cVar2 != null) {
                    final int value2 = cVar2.getValue();
                    fVarD = fVarD.j(new o() { // from class: j$.time.temporal.p
                        @Override // j$.time.temporal.o
                        public final m o(m mVar) {
                            switch (i11) {
                                case 0:
                                    int i14 = mVar.i(a.DAY_OF_WEEK);
                                    int i15 = value2;
                                    if (i14 == i15) {
                                        return mVar;
                                    }
                                    int i16 = i14 - i15;
                                    return mVar.d(i16 >= 0 ? 7 - i16 : -i16, b.DAYS);
                                default:
                                    int i17 = mVar.i(a.DAY_OF_WEEK);
                                    int i18 = value2;
                                    if (i17 == i18) {
                                        return mVar;
                                    }
                                    int i19 = i18 - i17;
                                    return mVar.s(i19 >= 0 ? 7 - i19 : -i19, b.DAYS);
                            }
                        }
                    });
                }
            }
            if (eVar.f24823e) {
                fVarD = fVarD.N(1L);
            }
            j$.time.h hVarF = j$.time.h.F(fVarD, eVar.f24822d);
            d dVar = eVar.f24824f;
            x xVar = eVar.f24825g;
            x xVar2 = eVar.f24826h;
            dVar.getClass();
            int i14 = c.f24817a[dVar.ordinal()];
            if (i14 == 1) {
                hVarF = hVarF.I(xVar2.f24804b - x.f24801f.f24804b);
            } else if (i14 == 2) {
                hVarF = hVarF.I(xVar2.f24804b - xVar.f24804b);
            }
            bVarArr3[i13] = new b(hVarF, eVar.f24826h, eVar.f24827i);
            i13++;
            i11 = 0;
        }
        if (i10 < 2100) {
            this.f24838h.putIfAbsent(numValueOf, bVarArr3);
        }
        return bVarArr3;
    }

    public final x d(Instant instant) {
        TimeZone timeZone = this.f24837g;
        if (timeZone != null) {
            return g(timeZone.getOffset(instant.toEpochMilli()));
        }
        long[] jArr = this.f24833c;
        if (jArr.length == 0) {
            return this.f24832b[0];
        }
        long j10 = instant.f24600a;
        if (this.f24836f.length <= 0 || j10 <= jArr[jArr.length - 1]) {
            int iBinarySearch = Arrays.binarySearch(jArr, j10);
            if (iBinarySearch < 0) {
                iBinarySearch = (-iBinarySearch) - 2;
            }
            return this.f24835e[iBinarySearch + 1];
        }
        x[] xVarArr = this.f24835e;
        b[] bVarArrB = b(c(j10, xVarArr[xVarArr.length - 1]));
        b bVar = null;
        for (int i10 = 0; i10 < bVarArrB.length; i10++) {
            bVar = bVarArrB[i10];
            if (j10 < bVar.f24813a) {
                return bVar.f24815c;
            }
        }
        return bVar.f24816d;
    }

    /* JADX WARN: Code restructure failed: missing block: B:27:0x0063, code lost:
    
        if (r9.C(r0) > 0) goto L34;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x0086, code lost:
    
        if (r9.f24728b.N() <= r0.f24728b.N()) goto L44;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object e(j$.time.h r9) {
        /*
            Method dump skipped, instruction units count: 261
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: j$.time.zone.f.e(j$.time.h):java.lang.Object");
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof f) {
            f fVar = (f) obj;
            if (Objects.equals(this.f24837g, fVar.f24837g) && Arrays.equals(this.f24831a, fVar.f24831a) && Arrays.equals(this.f24832b, fVar.f24832b) && Arrays.equals(this.f24833c, fVar.f24833c) && Arrays.equals(this.f24835e, fVar.f24835e) && Arrays.equals(this.f24836f, fVar.f24836f)) {
                return true;
            }
        }
        return false;
    }

    public final List f(j$.time.h hVar) {
        Object objE = e(hVar);
        if (!(objE instanceof b)) {
            return Collections.singletonList((x) objE);
        }
        b bVar = (b) objE;
        if (bVar.i()) {
            return Collections.EMPTY_LIST;
        }
        Object[] objArr = {bVar.f24815c, bVar.f24816d};
        ArrayList arrayList = new ArrayList(2);
        for (int i10 = 0; i10 < 2; i10++) {
            arrayList.add(Objects.requireNonNull(objArr[i10]));
        }
        return Collections.unmodifiableList(arrayList);
    }

    public final int hashCode() {
        return ((((Objects.hashCode(this.f24837g) ^ Arrays.hashCode(this.f24831a)) ^ Arrays.hashCode(this.f24832b)) ^ Arrays.hashCode(this.f24833c)) ^ Arrays.hashCode(this.f24835e)) ^ Arrays.hashCode(this.f24836f);
    }

    public final String toString() {
        TimeZone timeZone = this.f24837g;
        if (timeZone != null) {
            return "ZoneRules[timeZone=" + timeZone.getID() + "]";
        }
        x[] xVarArr = this.f24832b;
        return "ZoneRules[currentStandardOffset=" + xVarArr[xVarArr.length - 1] + "]";
    }
}
