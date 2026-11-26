package oa;

/* JADX INFO: loaded from: classes3.dex */
public enum e {
    HTML("html"),
    /* JADX INFO: Fake field, exist only in values array */
    NATIVE("native"),
    JAVASCRIPT("javascript");


    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f29762a;

    e(String str) {
        this.f29762a = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f29762a;
    }
}
