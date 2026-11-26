package kd;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f26476a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f26477b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ o[] f26478c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f26479d;

    public static final class a extends o {
        public a() {
            super("DUAL_STACK", 2);
        }
    }

    public static final class b extends o {
        public b() {
            super("IP_V4_ONLY", 0);
        }
    }

    public static final class c extends o {
        public c() {
            super("IP_V6_ONLY", 1);
        }
    }

    static {
        b bVar = new b();
        f26476a = bVar;
        c cVar = new c();
        f26477b = cVar;
        a aVar = new a();
        f26478c = new o[]{bVar, cVar, aVar};
        f26479d = aVar;
    }

    public o() {
        throw null;
    }

    public static o valueOf(String str) {
        return (o) Enum.valueOf(o.class, str);
    }

    public static o[] values() {
        return (o[]) f26478c.clone();
    }
}
