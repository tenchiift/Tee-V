package k2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f26144a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f26145b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ a[] f26146c;

    static {
        a aVar = new a("EXPONENTIAL", 0);
        f26144a = aVar;
        a aVar2 = new a("LINEAR", 1);
        f26145b = aVar2;
        f26146c = new a[]{aVar, aVar2};
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f26146c.clone();
    }
}
