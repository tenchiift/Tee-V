package ua;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f34745a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f34746b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f34747c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ d[] f34748d;

    static {
        d dVar = new d("PARENT_VIEW", 0);
        f34745a = dVar;
        d dVar2 = new d("OBSTRUCTION_VIEW", 1);
        f34746b = dVar2;
        d dVar3 = new d("UNDERLYING_VIEW", 2);
        f34747c = dVar3;
        f34748d = new d[]{dVar, dVar2, dVar3};
    }

    public d() {
        throw null;
    }

    public static d valueOf(String str) {
        return (d) Enum.valueOf(d.class, str);
    }

    public static d[] values() {
        return (d[]) f34748d.clone();
    }
}
