package k2;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f26163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final f f26164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final f f26165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ f[] f26166d;

    /* JADX INFO: Fake field, exist only in values array */
    f EF0;

    static {
        f fVar = new f("REPLACE", 0);
        f fVar2 = new f("KEEP", 1);
        f26163a = fVar2;
        f fVar3 = new f("APPEND", 2);
        f26164b = fVar3;
        f fVar4 = new f("APPEND_OR_REPLACE", 3);
        f26165c = fVar4;
        f26166d = new f[]{fVar, fVar2, fVar3, fVar4};
    }

    public f() {
        throw null;
    }

    public static f valueOf(String str) {
        return (f) Enum.valueOf(f.class, str);
    }

    public static f[] values() {
        return (f[]) f26166d.clone();
    }
}
