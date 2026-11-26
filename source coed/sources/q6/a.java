package q6;

import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.offline.StreamKey;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.UUID;
import s5.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements e6.b<a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f31377a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f31378b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f31379c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f31380d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final C0310a f31381e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final b[] f31382f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f31383g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f31384h;

    /* JADX INFO: renamed from: q6.a$a, reason: collision with other inner class name */
    public static class C0310a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final UUID f31385a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f31386b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final k[] f31387c;

        public C0310a(UUID uuid, byte[] bArr, k[] kVarArr) {
            this.f31385a = uuid;
            this.f31386b = bArr;
            this.f31387c = kVarArr;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f31388a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f31389b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f31390c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f31391d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f31392e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f31393f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final int f31394g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f31395h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final String f31396i;
        public final Format[] j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f31397k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final String f31398l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final String f31399m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final List<Long> f31400n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final long[] f31401o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final long f31402p;

        public b() {
            throw null;
        }

        public b(String str, String str2, int i10, String str3, long j, String str4, int i11, int i12, int i13, int i14, String str5, Format[] formatArr, List<Long> list, long[] jArr, long j10) {
            this.f31398l = str;
            this.f31399m = str2;
            this.f31388a = i10;
            this.f31389b = str3;
            this.f31390c = j;
            this.f31391d = str4;
            this.f31392e = i11;
            this.f31393f = i12;
            this.f31394g = i13;
            this.f31395h = i14;
            this.f31396i = str5;
            this.j = formatArr;
            this.f31400n = list;
            this.f31401o = jArr;
            this.f31402p = j10;
            this.f31397k = list.size();
        }

        public final b a(Format[] formatArr) {
            return new b(this.f31398l, this.f31399m, this.f31388a, this.f31389b, this.f31390c, this.f31391d, this.f31392e, this.f31393f, this.f31394g, this.f31395h, this.f31396i, formatArr, this.f31400n, this.f31401o, this.f31402p);
        }

        public final long b(int i10) {
            if (i10 == this.f31397k - 1) {
                return this.f31402p;
            }
            long[] jArr = this.f31401o;
            return jArr[i10 + 1] - jArr[i10];
        }
    }

    public a(int i10, int i11, long j, long j10, int i12, boolean z10, C0310a c0310a, b[] bVarArr) {
        this.f31377a = i10;
        this.f31378b = i11;
        this.f31383g = j;
        this.f31384h = j10;
        this.f31379c = i12;
        this.f31380d = z10;
        this.f31381e = c0310a;
        this.f31382f = bVarArr;
    }

    @Override // e6.b
    public final Object a(List list) {
        ArrayList arrayList = new ArrayList(list);
        Collections.sort(arrayList);
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList();
        b bVar = null;
        int i10 = 0;
        while (i10 < arrayList.size()) {
            StreamKey streamKey = (StreamKey) arrayList.get(i10);
            b bVar2 = this.f31382f[streamKey.f9685b];
            if (bVar2 != bVar && bVar != null) {
                arrayList2.add(bVar.a((Format[]) arrayList3.toArray(new Format[0])));
                arrayList3.clear();
            }
            arrayList3.add(bVar2.j[streamKey.f9686c]);
            i10++;
            bVar = bVar2;
        }
        if (bVar != null) {
            arrayList2.add(bVar.a((Format[]) arrayList3.toArray(new Format[0])));
        }
        b[] bVarArr = (b[]) arrayList2.toArray(new b[0]);
        return new a(this.f31377a, this.f31378b, this.f31383g, this.f31384h, this.f31379c, this.f31380d, this.f31381e, bVarArr);
    }
}
