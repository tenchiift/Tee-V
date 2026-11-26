package k3;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f26202a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f26203b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ a[] f26204c;

    static {
        a aVar = new a("UNCHANGED", 0);
        f26202a = aVar;
        a aVar2 = new a("TRANSLUCENT", 1);
        a aVar3 = new a("OPAQUE", 2);
        f26203b = aVar3;
        f26204c = new a[]{aVar, aVar2, aVar3};
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f26204c.clone();
    }
}
