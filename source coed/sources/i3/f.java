package i3;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f24194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f f24195b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ f[] f24196c;

    static {
        f fVar = new f("FILL", 0);
        f24194a = fVar;
        f fVar2 = new f("FIT", 1);
        f24195b = fVar2;
        f24196c = new f[]{fVar, fVar2};
    }

    public f() {
        throw null;
    }

    public static f valueOf(String str) {
        return (f) Enum.valueOf(f.class, str);
    }

    public static f[] values() {
        return (f[]) f24196c.clone();
    }
}
