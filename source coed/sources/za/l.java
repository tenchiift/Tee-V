package za;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes3.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final l f37424a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final /* synthetic */ l[] f37425b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ jc.a f37426c;

    static {
        l lVar = new l("STANDARD", 0);
        f37424a = lVar;
        l[] lVarArr = {lVar, new l("CIRCULAR", 1), new l("CONTINUOUS", 2)};
        f37425b = lVarArr;
        f37426c = new jc.a(lVarArr);
    }

    public l() {
        throw null;
    }

    public static l valueOf(String str) {
        return (l) Enum.valueOf(l.class, str);
    }

    public static l[] values() {
        return (l[]) f37425b.clone();
    }
}
