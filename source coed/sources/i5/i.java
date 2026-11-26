package i5;

import android.net.Uri;
import android.util.SparseArray;
import android.util.SparseIntArray;
import c5.q1;
import c5.t0;
import c5.u0;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class i extends q1 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final i f24328g = new i(new int[0], new SparseArray());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SparseIntArray f24329b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f24330c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long[] f24331d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f24332e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean[] f24333f;

    public static final class a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f24334d = new a(-9223372036854775807L, -9223372036854775807L, false);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f24335a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f24336b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f24337c;

        public a(long j, long j10, boolean z10) {
            this.f24335a = j;
            this.f24336b = j10;
            this.f24337c = z10;
        }
    }

    public i(int[] iArr, SparseArray<a> sparseArray) {
        int length = iArr.length;
        this.f24329b = new SparseIntArray(length);
        this.f24330c = Arrays.copyOf(iArr, length);
        this.f24331d = new long[length];
        this.f24332e = new long[length];
        this.f24333f = new boolean[length];
        int i10 = 0;
        while (true) {
            int[] iArr2 = this.f24330c;
            if (i10 >= iArr2.length) {
                return;
            }
            int i11 = iArr2[i10];
            this.f24329b.put(i11, i10);
            a aVar = sparseArray.get(i11, a.f24334d);
            this.f24331d[i10] = aVar.f24335a;
            long[] jArr = this.f24332e;
            long j = aVar.f24336b;
            if (j == -9223372036854775807L) {
                j = 0;
            }
            jArr[i10] = j;
            this.f24333f[i10] = aVar.f24337c;
            i10++;
        }
    }

    @Override // c5.q1
    public final int b(Object obj) {
        if (!(obj instanceof Integer)) {
            return -1;
        }
        return this.f24329b.get(((Integer) obj).intValue(), -1);
    }

    @Override // c5.q1
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        return Arrays.equals(this.f24330c, iVar.f24330c) && Arrays.equals(this.f24331d, iVar.f24331d) && Arrays.equals(this.f24332e, iVar.f24332e) && Arrays.equals(this.f24333f, iVar.f24333f);
    }

    @Override // c5.q1
    public final q1.b f(int i10, q1.b bVar, boolean z10) {
        int i11 = this.f24330c[i10];
        Integer numValueOf = Integer.valueOf(i11);
        Integer numValueOf2 = Integer.valueOf(i11);
        long j = this.f24331d[i10];
        bVar.getClass();
        h6.a aVar = h6.a.f23843c;
        bVar.f5214a = numValueOf;
        bVar.f5215b = numValueOf2;
        bVar.f5216c = i10;
        bVar.f5217d = j;
        bVar.f5218e = 0L;
        bVar.f5220g = aVar;
        bVar.f5219f = false;
        return bVar;
    }

    @Override // c5.q1
    public final int h() {
        return this.f24330c.length;
    }

    @Override // c5.q1
    public final int hashCode() {
        return Arrays.hashCode(this.f24333f) + ((Arrays.hashCode(this.f24332e) + ((Arrays.hashCode(this.f24331d) + (Arrays.hashCode(this.f24330c) * 31)) * 31)) * 31);
    }

    @Override // c5.q1
    public final Object l(int i10) {
        return Integer.valueOf(this.f24330c[i10]);
    }

    @Override // c5.q1
    public final q1.c m(int i10, q1.c cVar, long j) {
        long j10 = this.f24331d[i10];
        boolean z10 = j10 == -9223372036854775807L;
        List list = Collections.EMPTY_LIST;
        Map map = Collections.EMPTY_MAP;
        Uri uri = Uri.EMPTY;
        int[] iArr = this.f24330c;
        t0.f fVar = uri != null ? new t0.f(uri, null, null, null, list, list, Integer.valueOf(iArr[i10])) : null;
        t0.c cVar2 = new t0.c(Long.MIN_VALUE);
        t0.e eVar = new t0.e(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, -3.4028235E38f, -3.4028235E38f);
        t0 t0Var = new t0("", cVar2, fVar, eVar, u0.f5273s);
        Integer numValueOf = Integer.valueOf(iArr[i10]);
        boolean z11 = !z10;
        if (!this.f24333f[i10]) {
            eVar = null;
        }
        cVar.b(numValueOf, t0Var, null, -9223372036854775807L, -9223372036854775807L, -9223372036854775807L, z11, z10, eVar, this.f24332e[i10], j10, i10, i10, 0L);
        return cVar;
    }

    @Override // c5.q1
    public final int o() {
        return this.f24330c.length;
    }
}
