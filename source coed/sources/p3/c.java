package p3;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c f30779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f30780b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f30781c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ c[] f30782d;

    static {
        c cVar = new c("DEFAULT", 0);
        f30779a = cVar;
        c cVar2 = new c("VERY_LOW", 1);
        f30780b = cVar2;
        c cVar3 = new c("HIGHEST", 2);
        f30781c = cVar3;
        f30782d = new c[]{cVar, cVar2, cVar3};
    }

    public c() {
        throw null;
    }

    public static c valueOf(String str) {
        return (c) Enum.valueOf(c.class, str);
    }

    public static c[] values() {
        return (c[]) f30782d.clone();
    }
}
