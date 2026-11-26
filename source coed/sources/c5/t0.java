package c5;

import android.net.Uri;
import com.google.android.exoplayer2.offline.StreamKey;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class t0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f5243a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f5244b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f5245c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final u0 f5246d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f5247e;

    public static final class a {
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f5248a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Uri f5249b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f5250c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f5251d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public List<Integer> f5252e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public List<StreamKey> f5253f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public List<Object> f5254g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Object f5255h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public u0 f5256i;
        public long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f5257k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f5258l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public float f5259m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public float f5260n;

        public final t0 a() {
            Uri uri = this.f5249b;
            f fVar = uri != null ? new f(uri, this.f5250c, null, null, this.f5253f, this.f5254g, this.f5255h) : null;
            String str = this.f5248a;
            if (str == null) {
                str = "";
            }
            String str2 = str;
            c cVar = new c(this.f5251d);
            e eVar = new e(this.j, this.f5257k, this.f5258l, this.f5259m, this.f5260n);
            u0 u0Var = this.f5256i;
            if (u0Var == null) {
                u0Var = u0.f5273s;
            }
            return new t0(str2, cVar, fVar, eVar, u0Var);
        }

        public final void b(List list) {
            this.f5253f = !list.isEmpty() ? DesugarCollections.unmodifiableList(new ArrayList(list)) : Collections.EMPTY_LIST;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f5261a;

        public c(long j) {
            this.f5261a = j;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof c) && this.f5261a == ((c) obj).f5261a;
        }

        public final int hashCode() {
            long j = this.f5261a;
            return ((((int) 0) * 31) + ((int) (j ^ (j >>> 32)))) * 29791;
        }
    }

    public static final class d {
        public final boolean equals(Object obj) {
            throw null;
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f5262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f5263b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f5264c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f5265d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final float f5266e;

        public e(long j, long j10, long j11, float f10, float f11) {
            this.f5262a = j;
            this.f5263b = j10;
            this.f5264c = j11;
            this.f5265d = f10;
            this.f5266e = f11;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof e)) {
                return false;
            }
            e eVar = (e) obj;
            return this.f5262a == eVar.f5262a && this.f5263b == eVar.f5263b && this.f5264c == eVar.f5264c && this.f5265d == eVar.f5265d && this.f5266e == eVar.f5266e;
        }

        public final int hashCode() {
            long j = this.f5262a;
            long j10 = this.f5263b;
            int i10 = ((((int) (j ^ (j >>> 32))) * 31) + ((int) (j10 ^ (j10 >>> 32)))) * 31;
            long j11 = this.f5264c;
            int i11 = (i10 + ((int) (j11 ^ (j11 >>> 32)))) * 31;
            float f10 = this.f5265d;
            int iFloatToIntBits = (i11 + (f10 != 0.0f ? Float.floatToIntBits(f10) : 0)) * 31;
            float f11 = this.f5266e;
            return iFloatToIntBits + (f11 != 0.0f ? Float.floatToIntBits(f11) : 0);
        }
    }

    public static final class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f5267a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f5268b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final List<StreamKey> f5269c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final List<Object> f5270d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Object f5271e;

        public f(Uri uri, String str, d dVar, a aVar, List list, List list2, Object obj) {
            this.f5267a = uri;
            this.f5268b = str;
            this.f5269c = list;
            this.f5270d = list2;
            this.f5271e = obj;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof f)) {
                return false;
            }
            f fVar = (f) obj;
            return this.f5267a.equals(fVar.f5267a) && d7.j0.a(this.f5268b, fVar.f5268b) && d7.j0.a(null, null) && d7.j0.a(null, null) && this.f5269c.equals(fVar.f5269c) && this.f5270d.equals(fVar.f5270d) && d7.j0.a(this.f5271e, fVar.f5271e);
        }

        public final int hashCode() {
            int iHashCode = this.f5267a.hashCode() * 31;
            String str = this.f5268b;
            int iHashCode2 = (this.f5270d.hashCode() + ((this.f5269c.hashCode() + ((iHashCode + (str == null ? 0 : str.hashCode())) * 29791)) * 961)) * 31;
            Object obj = this.f5271e;
            return iHashCode2 + (obj != null ? obj.hashCode() : 0);
        }
    }

    static {
        List list = Collections.EMPTY_LIST;
        Map map = Collections.EMPTY_MAP;
        u0 u0Var = u0.f5273s;
    }

    public t0(String str, c cVar, f fVar, e eVar, u0 u0Var) {
        this.f5243a = str;
        this.f5244b = fVar;
        this.f5245c = eVar;
        this.f5246d = u0Var;
        this.f5247e = cVar;
    }

    public static t0 b(Uri uri) {
        List list = Collections.EMPTY_LIST;
        Map map = Collections.EMPTY_MAP;
        return new t0("", new c(Long.MIN_VALUE), new f(uri, null, null, null, list, list, null), new e(-9223372036854775807L, -9223372036854775807L, -9223372036854775807L, -3.4028235E38f, -3.4028235E38f), u0.f5273s);
    }

    public final b a() {
        b bVar = new b();
        bVar.f5251d = Long.MIN_VALUE;
        List list = Collections.EMPTY_LIST;
        bVar.f5252e = list;
        Map map = Collections.EMPTY_MAP;
        bVar.f5253f = list;
        bVar.f5254g = list;
        bVar.j = -9223372036854775807L;
        bVar.f5257k = -9223372036854775807L;
        bVar.f5258l = -9223372036854775807L;
        bVar.f5259m = -3.4028235E38f;
        bVar.f5260n = -3.4028235E38f;
        bVar.f5251d = this.f5247e.f5261a;
        bVar.f5248a = this.f5243a;
        bVar.f5256i = this.f5246d;
        e eVar = this.f5245c;
        bVar.j = eVar.f5262a;
        bVar.f5257k = eVar.f5263b;
        bVar.f5258l = eVar.f5264c;
        bVar.f5259m = eVar.f5265d;
        bVar.f5260n = eVar.f5266e;
        f fVar = this.f5244b;
        if (fVar != null) {
            bVar.f5250c = fVar.f5268b;
            bVar.f5249b = fVar.f5267a;
            bVar.f5253f = fVar.f5269c;
            bVar.f5254g = fVar.f5270d;
            bVar.f5255h = fVar.f5271e;
        }
        return bVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof t0)) {
            return false;
        }
        t0 t0Var = (t0) obj;
        return d7.j0.a(this.f5243a, t0Var.f5243a) && this.f5247e.equals(t0Var.f5247e) && d7.j0.a(this.f5244b, t0Var.f5244b) && d7.j0.a(this.f5245c, t0Var.f5245c) && d7.j0.a(this.f5246d, t0Var.f5246d);
    }

    public final int hashCode() {
        int iHashCode = this.f5243a.hashCode() * 31;
        f fVar = this.f5244b;
        return this.f5246d.hashCode() + ((this.f5247e.hashCode() + ((this.f5245c.hashCode() + ((iHashCode + (fVar != null ? fVar.hashCode() : 0)) * 31)) * 31)) * 31);
    }
}
