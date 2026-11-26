package z2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f37280a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f37281b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f37282c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final d f37283d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final /* synthetic */ d[] f37284e;

    static {
        d dVar = new d("MEMORY_CACHE", 0);
        f37280a = dVar;
        d dVar2 = new d("MEMORY", 1);
        f37281b = dVar2;
        d dVar3 = new d("DISK", 2);
        f37282c = dVar3;
        d dVar4 = new d("NETWORK", 3);
        f37283d = dVar4;
        f37284e = new d[]{dVar, dVar2, dVar3, dVar4};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f37284e.clone();
    }
}
