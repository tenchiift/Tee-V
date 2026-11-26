package oa;

/* JADX INFO: loaded from: classes3.dex */
public enum i {
    NATIVE("native"),
    JAVASCRIPT("javascript"),
    NONE("none");


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f29786a;

    i(String str) {
        this.f29786a = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f29786a;
    }
}
