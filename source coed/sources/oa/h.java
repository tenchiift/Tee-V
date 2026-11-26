package oa;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final h f29779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final h f29780b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ h[] f29781c;

    static {
        h hVar = new h("NOT_DETECTED", 0);
        f29779a = hVar;
        h hVar2 = new h("UNKNOWN", 1);
        f29780b = hVar2;
        f29781c = new h[]{hVar, hVar2};
    }

    public h() {
        throw null;
    }

    public static h valueOf(String str) {
        return (h) Enum.valueOf(h.class, str);
    }

    public static h[] values() {
        return (h[]) f29781c.clone();
    }
}
