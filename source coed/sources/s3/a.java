package s3;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class a extends f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f32368a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Integer f32369b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f32370c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f32371d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f32372e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Map<String, String> f32373f;

    /* JADX INFO: renamed from: s3.a$a, reason: collision with other inner class name */
    public static final class C0335a extends f.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f32374a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Integer f32375b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public e f32376c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Long f32377d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Long f32378e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public HashMap f32379f;

        public final a b() {
            String strD = this.f32374a == null ? " transportName" : "";
            if (this.f32376c == null) {
                strD = strD.concat(" encodedPayload");
            }
            if (this.f32377d == null) {
                strD = a9.a.d(strD, " eventMillis");
            }
            if (this.f32378e == null) {
                strD = a9.a.d(strD, " uptimeMillis");
            }
            if (this.f32379f == null) {
                strD = a9.a.d(strD, " autoMetadata");
            }
            if (strD.isEmpty()) {
                return new a(this.f32374a, this.f32375b, this.f32376c, this.f32377d.longValue(), this.f32378e.longValue(), this.f32379f);
            }
            throw new IllegalStateException("Missing required properties:".concat(strD));
        }
    }

    public a(String str, Integer num, e eVar, long j, long j10, HashMap map) {
        this.f32368a = str;
        this.f32369b = num;
        this.f32370c = eVar;
        this.f32371d = j;
        this.f32372e = j10;
        this.f32373f = map;
    }

    @Override // s3.f
    public final Map<String, String> b() {
        return this.f32373f;
    }

    @Override // s3.f
    public final Integer c() {
        return this.f32369b;
    }

    @Override // s3.f
    public final e d() {
        return this.f32370c;
    }

    @Override // s3.f
    public final long e() {
        return this.f32371d;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        if (!this.f32368a.equals(fVar.g())) {
            return false;
        }
        Integer num = this.f32369b;
        if (num == null) {
            if (fVar.c() != null) {
                return false;
            }
        } else if (!num.equals(fVar.c())) {
            return false;
        }
        return this.f32370c.equals(fVar.d()) && this.f32371d == fVar.e() && this.f32372e == fVar.h() && this.f32373f.equals(fVar.b());
    }

    @Override // s3.f
    public final String g() {
        return this.f32368a;
    }

    @Override // s3.f
    public final long h() {
        return this.f32372e;
    }

    public final int hashCode() {
        int iHashCode = (this.f32368a.hashCode() ^ 1000003) * 1000003;
        Integer num = this.f32369b;
        int iHashCode2 = (((iHashCode ^ (num == null ? 0 : num.hashCode())) * 1000003) ^ this.f32370c.hashCode()) * 1000003;
        long j = this.f32371d;
        int i10 = (iHashCode2 ^ ((int) (j ^ (j >>> 32)))) * 1000003;
        long j10 = this.f32372e;
        return ((i10 ^ ((int) (j10 ^ (j10 >>> 32)))) * 1000003) ^ this.f32373f.hashCode();
    }

    public final String toString() {
        return "EventInternal{transportName=" + this.f32368a + ", code=" + this.f32369b + ", encodedPayload=" + this.f32370c + ", eventMillis=" + this.f32371d + ", uptimeMillis=" + this.f32372e + ", autoMetadata=" + this.f32373f + "}";
    }
}
