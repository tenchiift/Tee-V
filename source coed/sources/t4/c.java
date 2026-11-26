package t4;

import b5.r;
import e4.o;
import e4.q;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f34142a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f34143b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b[] f34144c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f34145d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final UUID f34146a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f34147b;

        public a(UUID uuid, byte[] bArr) {
            this.f34146a = uuid;
            this.f34147b = bArr;
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f34148a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f34149b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final C0359c[] f34150c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f34151d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f34152e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f34153f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final List<Long> f34154g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long[] f34155h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f34156i;

        public b(String str, String str2, int i10, long j, C0359c[] c0359cArr, ArrayList arrayList, long j10) {
            this.f34152e = str;
            this.f34153f = str2;
            this.f34148a = i10;
            this.f34149b = j;
            this.f34150c = c0359cArr;
            this.f34151d = arrayList.size();
            this.f34154g = arrayList;
            this.f34156i = r.m(j10, 1000000L, j);
            int size = arrayList.size();
            long[] jArr = new long[size];
            int i11 = 0;
            if (j >= 1000000 && j % 1000000 == 0) {
                long j11 = j / 1000000;
                while (i11 < size) {
                    jArr[i11] = ((Long) arrayList.get(i11)).longValue() / j11;
                    i11++;
                }
            } else if (j >= 1000000 || 1000000 % j != 0) {
                double d10 = 1000000 / j;
                while (i11 < size) {
                    jArr[i11] = (long) (((Long) arrayList.get(i11)).longValue() * d10);
                    i11++;
                }
            } else {
                long j12 = 1000000 / j;
                while (i11 < size) {
                    jArr[i11] = ((Long) arrayList.get(i11)).longValue() * j12;
                    i11++;
                }
            }
            this.f34155h = jArr;
        }

        public final long a(int i10) {
            if (i10 == this.f34151d - 1) {
                return this.f34156i;
            }
            long[] jArr = this.f34155h;
            return jArr[i10 + 1] - jArr[i10];
        }
    }

    /* JADX INFO: renamed from: t4.c$c, reason: collision with other inner class name */
    public static class C0359c implements q {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final o f34157a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[][] f34158b;

        public C0359c(int i10, int i11, String str, byte[][] bArr, int i12, int i13, int i14, int i15, String str2) {
            this.f34158b = bArr;
            this.f34157a = new o(String.valueOf(i10), str, i12, i13, -1.0f, i15, i14, i11, str2, null);
        }

        @Override // e4.q
        public final o getFormat() {
            return this.f34157a;
        }
    }

    public c(long j, long j10, long j11, boolean z10, a aVar, b[] bVarArr) {
        long j12;
        this.f34142a = z10;
        this.f34143b = aVar;
        this.f34144c = bVarArr;
        if (j11 == 0) {
            j12 = j;
        } else {
            r.m(j11, 1000000L, j);
            j12 = j;
        }
        this.f34145d = j10 == 0 ? -1L : r.m(j10, 1000000L, j12);
    }
}
