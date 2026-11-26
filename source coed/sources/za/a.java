package za;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f37392a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f37393b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ a[] f37394c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ jc.a f37395d;

    static {
        a aVar = new a("NONE", 0);
        f37392a = aVar;
        a aVar2 = new a("MAX", 1);
        a aVar3 = new a("MIN_MAX", 2);
        f37393b = aVar3;
        a[] aVarArr = {aVar, aVar2, aVar3};
        f37394c = aVarArr;
        f37395d = new jc.a(aVarArr);
    }

    public a() {
        throw null;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f37394c.clone();
    }
}
