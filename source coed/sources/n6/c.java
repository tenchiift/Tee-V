package n6;

import d7.j0;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final byte[] f28847g = new byte[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f28848a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final byte f28849b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f28850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f28851d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f28852e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f28853f;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f28854a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public byte f28855b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28856c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f28857d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28858e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public byte[] f28859f;
    }

    public c(a aVar) {
        this.f28848a = aVar.f28854a;
        this.f28849b = aVar.f28855b;
        this.f28850c = aVar.f28856c;
        this.f28851d = aVar.f28857d;
        this.f28852e = aVar.f28858e;
        this.f28853f = aVar.f28859f;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && c.class == obj.getClass()) {
            c cVar = (c) obj;
            if (this.f28849b == cVar.f28849b && this.f28850c == cVar.f28850c && this.f28848a == cVar.f28848a && this.f28851d == cVar.f28851d && this.f28852e == cVar.f28852e) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = (((((527 + this.f28849b) * 31) + this.f28850c) * 31) + (this.f28848a ? 1 : 0)) * 31;
        long j = this.f28851d;
        return ((i10 + ((int) (j ^ (j >>> 32)))) * 31) + this.f28852e;
    }

    public final String toString() {
        Object[] objArr = {Byte.valueOf(this.f28849b), Integer.valueOf(this.f28850c), Long.valueOf(this.f28851d), Integer.valueOf(this.f28852e), Boolean.valueOf(this.f28848a)};
        int i10 = j0.f21513a;
        return String.format(Locale.US, "RtpPacket(payloadType=%d, seq=%d, timestamp=%d, ssrc=%x, marker=%b)", objArr);
    }
}
