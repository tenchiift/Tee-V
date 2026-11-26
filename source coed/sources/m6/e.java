package m6;

import android.net.Uri;
import com.google.android.exoplayer2.drm.DrmInitData;
import java.util.List;
import java.util.Map;
import q9.l0;
import q9.r;
import q9.t;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class e extends f {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f28179d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f28180e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f28181f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f28182g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f28183h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f28184i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f28185k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f28186l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f28187m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final long f28188n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f28189o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f28190p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final DrmInitData f28191q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final r f28192r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final r f28193s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final t f28194t;
    public final long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final C0277e f28195v;

    public static final class a extends d {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final boolean f28196l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final boolean f28197m;

        public a(String str, c cVar, long j, int i10, long j10, DrmInitData drmInitData, String str2, String str3, long j11, long j12, boolean z10, boolean z11, boolean z12) {
            super(str, cVar, j, i10, j10, drmInitData, str2, str3, j11, j12, z10);
            this.f28196l = z11;
            this.f28197m = z12;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f28198a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f28199b;

        public b(int i10, long j) {
            this.f28198a = j;
            this.f28199b = i10;
        }
    }

    public static final class c extends d {

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final String f28200l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final r f28201m;

        /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
        public c(String str, long j, long j10, String str2, String str3) {
            this(str, null, "", 0L, -1, -9223372036854775807L, null, str2, str3, j, j10, false, l0.f31543e);
            r.b bVar = r.f31581b;
        }

        public c(String str, c cVar, String str2, long j, int i10, long j10, DrmInitData drmInitData, String str3, String str4, long j11, long j12, boolean z10, List<a> list) {
            super(str, cVar, j, i10, j10, drmInitData, str3, str4, j11, j12, z10);
            this.f28200l = str2;
            this.f28201m = r.H(list);
        }
    }

    public static class d implements Comparable<Long> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f28202a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final c f28203b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f28204c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f28205d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f28206e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final DrmInitData f28207f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final String f28208g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final String f28209h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final long f28210i;
        public final long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final boolean f28211k;

        public d(String str, c cVar, long j, int i10, long j10, DrmInitData drmInitData, String str2, String str3, long j11, long j12, boolean z10) {
            this.f28202a = str;
            this.f28203b = cVar;
            this.f28204c = j;
            this.f28205d = i10;
            this.f28206e = j10;
            this.f28207f = drmInitData;
            this.f28208g = str2;
            this.f28209h = str3;
            this.f28210i = j11;
            this.j = j12;
            this.f28211k = z10;
        }

        @Override // java.lang.Comparable
        public final int compareTo(Long l10) {
            Long l11 = l10;
            long jLongValue = l11.longValue();
            long j = this.f28206e;
            if (j > jLongValue) {
                return 1;
            }
            return j < l11.longValue() ? -1 : 0;
        }
    }

    /* JADX INFO: renamed from: m6.e$e, reason: collision with other inner class name */
    public static final class C0277e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f28212a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f28213b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f28214c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f28215d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final boolean f28216e;

        public C0277e(long j, boolean z10, long j10, long j11, boolean z11) {
            this.f28212a = j;
            this.f28213b = z10;
            this.f28214c = j10;
            this.f28215d = j11;
            this.f28216e = z11;
        }
    }

    public e(int i10, String str, List<String> list, long j, boolean z10, long j10, boolean z11, int i11, long j11, int i12, long j12, long j13, boolean z12, boolean z13, boolean z14, DrmInitData drmInitData, List<c> list2, List<a> list3, C0277e c0277e, Map<Uri, b> map) {
        super(str, list, z12);
        this.f28179d = i10;
        this.f28183h = j10;
        this.f28182g = z10;
        this.f28184i = z11;
        this.j = i11;
        this.f28185k = j11;
        this.f28186l = i12;
        this.f28187m = j12;
        this.f28188n = j13;
        this.f28189o = z13;
        this.f28190p = z14;
        this.f28191q = drmInitData;
        this.f28192r = r.H(list2);
        this.f28193s = r.H(list3);
        this.f28194t = t.a(map);
        if (!list3.isEmpty()) {
            a aVar = (a) w.b(list3);
            this.u = aVar.f28206e + aVar.f28204c;
        } else if (list2.isEmpty()) {
            this.u = 0L;
        } else {
            c cVar = (c) w.b(list2);
            this.u = cVar.f28206e + cVar.f28204c;
        }
        this.f28180e = j != -9223372036854775807L ? j >= 0 ? Math.min(this.u, j) : Math.max(0L, this.u + j) : -9223372036854775807L;
        this.f28181f = j >= 0;
        this.f28195v = c0277e;
    }

    @Override // e6.b
    public final Object a(List list) {
        return this;
    }
}
