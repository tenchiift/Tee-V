package hc;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f23978a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f23979b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f23980c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ a[] f23981d;

    static {
        a aVar = new a("COROUTINE_SUSPENDED", 0);
        f23978a = aVar;
        a aVar2 = new a("UNDECIDED", 1);
        f23979b = aVar2;
        a aVar3 = new a("RESUMED", 2);
        f23980c = aVar3;
        f23981d = new a[]{aVar, aVar2, aVar3};
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f23981d.clone();
    }
}
