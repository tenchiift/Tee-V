package bd;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f4601a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f4602b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f4603c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ a[] f4604d;

    static {
        a aVar = new a("SUSPEND", 0);
        f4601a = aVar;
        a aVar2 = new a("DROP_OLDEST", 1);
        f4602b = aVar2;
        a aVar3 = new a("DROP_LATEST", 2);
        f4603c = aVar3;
        f4604d = new a[]{aVar, aVar2, aVar3};
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f4604d.clone();
    }
}
