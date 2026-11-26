package kb;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f26437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f26438b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f26439c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f26440d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ d[] f26441e;

    static {
        d dVar = new d("UNSPECIFIED", 0);
        f26437a = dVar;
        d dVar2 = new d("INTERSTITIAL", 1);
        f26438b = dVar2;
        d dVar3 = new d("REWARDED", 2);
        f26439c = dVar3;
        d dVar4 = new d("BANNER", 3);
        f26440d = dVar4;
        f26441e = new d[]{dVar, dVar2, dVar3, dVar4};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f26441e.clone();
    }
}
