package r3;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class k extends q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f31974a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Integer f31975b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f31976c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final byte[] f31977d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31978e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f31979f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final s f31980g;

    public static final class a extends q.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Long f31981a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Integer f31982b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Long f31983c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public byte[] f31984d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f31985e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Long f31986f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public n f31987g;
    }

    public k(long j, Integer num, long j10, byte[] bArr, String str, long j11, s sVar) {
        this.f31974a = j;
        this.f31975b = num;
        this.f31976c = j10;
        this.f31977d = bArr;
        this.f31978e = str;
        this.f31979f = j11;
        this.f31980g = sVar;
    }

    @Override // r3.q
    public final Integer a() {
        return this.f31975b;
    }

    @Override // r3.q
    public final long b() {
        return this.f31974a;
    }

    @Override // r3.q
    public final long c() {
        return this.f31976c;
    }

    @Override // r3.q
    public final s d() {
        return this.f31980g;
    }

    @Override // r3.q
    public final byte[] e() {
        return this.f31977d;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof q)) {
            return false;
        }
        q qVar = (q) obj;
        if (this.f31974a != qVar.b()) {
            return false;
        }
        Integer num = this.f31975b;
        if (num == null) {
            if (qVar.a() != null) {
                return false;
            }
        } else if (!num.equals(qVar.a())) {
            return false;
        }
        if (this.f31976c != qVar.c()) {
            return false;
        }
        if (!Arrays.equals(this.f31977d, qVar instanceof k ? ((k) qVar).f31977d : qVar.e())) {
            return false;
        }
        String str = this.f31978e;
        if (str == null) {
            if (qVar.f() != null) {
                return false;
            }
        } else if (!str.equals(qVar.f())) {
            return false;
        }
        if (this.f31979f != qVar.g()) {
            return false;
        }
        s sVar = this.f31980g;
        if (sVar == null) {
            return qVar.d() == null;
        }
        return sVar.equals(qVar.d());
    }

    @Override // r3.q
    public final String f() {
        return this.f31978e;
    }

    @Override // r3.q
    public final long g() {
        return this.f31979f;
    }

    public final int hashCode() {
        long j = this.f31974a;
        int i10 = (((int) (j ^ (j >>> 32))) ^ 1000003) * 1000003;
        Integer num = this.f31975b;
        int iHashCode = (i10 ^ (num == null ? 0 : num.hashCode())) * 1000003;
        long j10 = this.f31976c;
        int iHashCode2 = (((iHashCode ^ ((int) (j10 ^ (j10 >>> 32)))) * 1000003) ^ Arrays.hashCode(this.f31977d)) * 1000003;
        String str = this.f31978e;
        int iHashCode3 = (iHashCode2 ^ (str == null ? 0 : str.hashCode())) * 1000003;
        long j11 = this.f31979f;
        int i11 = (iHashCode3 ^ ((int) (j11 ^ (j11 >>> 32)))) * 1000003;
        s sVar = this.f31980g;
        return i11 ^ (sVar != null ? sVar.hashCode() : 0);
    }

    public final String toString() {
        return "LogEvent{eventTimeMs=" + this.f31974a + ", eventCode=" + this.f31975b + ", eventUptimeMs=" + this.f31976c + ", sourceExtension=" + Arrays.toString(this.f31977d) + ", sourceExtensionJsonProto3=" + this.f31978e + ", timezoneOffsetSeconds=" + this.f31979f + ", networkConnectionInfo=" + this.f31980g + "}";
    }
}
