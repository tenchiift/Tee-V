package qf;

import kotlin.jvm.internal.l;
import ze.g;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f31768a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31769b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f31770c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f31771d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31772e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final EnumC0319a f31773f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final g f31774g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f31775h;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: qf.a$a, reason: collision with other inner class name */
    public static final class EnumC0319a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0319a f31776a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0319a f31777b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0319a f31778c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final EnumC0319a f31779d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ EnumC0319a[] f31780e;

        static {
            EnumC0319a enumC0319a = new EnumC0319a("BLANK", 0);
            f31776a = enumC0319a;
            EnumC0319a enumC0319a2 = new EnumC0319a("CRASH", 1);
            f31777b = enumC0319a2;
            EnumC0319a enumC0319a3 = new EnumC0319a("ANR", 2);
            f31778c = enumC0319a3;
            EnumC0319a enumC0319a4 = new EnumC0319a("NATIVE", 3);
            f31779d = enumC0319a4;
            f31780e = new EnumC0319a[]{enumC0319a, enumC0319a2, enumC0319a3, enumC0319a4};
        }

        public EnumC0319a() {
            throw null;
        }

        public static EnumC0319a valueOf(String str) {
            return (EnumC0319a) Enum.valueOf(EnumC0319a.class, str);
        }

        public static EnumC0319a[] values() {
            return (EnumC0319a[]) f31780e.clone();
        }
    }

    public a(long j, String str, String str2, String str3, String str4, EnumC0319a enumC0319a, g gVar, boolean z10) {
        this.f31768a = j;
        this.f31769b = str;
        this.f31770c = str2;
        this.f31771d = str3;
        this.f31772e = str4;
        this.f31773f = enumC0319a;
        this.f31774g = gVar;
        this.f31775h = z10;
    }

    public static a a(a aVar, EnumC0319a enumC0319a, g gVar, boolean z10, int i10) {
        long j = aVar.f31768a;
        String str = aVar.f31769b;
        String str2 = aVar.f31770c;
        String str3 = aVar.f31771d;
        String str4 = aVar.f31772e;
        if ((i10 & 64) != 0) {
            gVar = aVar.f31774g;
        }
        g gVar2 = gVar;
        if ((i10 & 128) != 0) {
            z10 = aVar.f31775h;
        }
        aVar.getClass();
        return new a(j, str, str2, str3, str4, enumC0319a, gVar2, z10);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f31768a == aVar.f31768a && l.a(this.f31769b, aVar.f31769b) && l.a(this.f31770c, aVar.f31770c) && l.a(this.f31771d, aVar.f31771d) && l.a(this.f31772e, aVar.f31772e) && this.f31773f == aVar.f31773f && l.a(this.f31774g, aVar.f31774g) && this.f31775h == aVar.f31775h;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11, types: [int] */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r3v14, types: [int] */
    public final int hashCode() {
        long j = this.f31768a;
        int iA = a0.a.a(((int) (j ^ (j >>> 32))) * 31, 31, this.f31769b);
        String str = this.f31770c;
        int iA2 = a0.a.a((iA + (str == null ? 0 : str.hashCode())) * 31, 31, this.f31771d);
        String str2 = this.f31772e;
        int iHashCode = (this.f31773f.hashCode() + ((iA2 + (str2 == null ? 0 : str2.hashCode())) * 31)) * 31;
        g gVar = this.f31774g;
        int iHashCode2 = (iHashCode + (gVar != null ? gVar.f37603a.hashCode() : 0)) * 31;
        boolean z10 = this.f31775h;
        ?? r10 = z10;
        if (z10) {
            r10 = 1;
        }
        return iHashCode2 + r10;
    }

    public final String toString() {
        return "SessionState(versionCode=" + this.f31768a + ", versionName=" + this.f31769b + ", environment=" + this.f31770c + ", sessionUuid=" + this.f31771d + ", processName=" + this.f31772e + ", status=" + this.f31773f + ", maxSeverity=" + this.f31774g + ", isInBackground=" + this.f31775h + ')';
    }
}
