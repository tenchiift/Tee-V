package he;

import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Logger f23997c = Logger.getLogger(a.class.getName());

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f23998a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23999b;

    public a(String str, int i10) {
        this.f23998a = str;
        this.f23999b = i10;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return Integer.compare(this.f23999b, ((d) obj).getPriority());
    }

    @Override // he.d
    public final String getName() {
        return this.f23998a;
    }

    @Override // he.d
    public final int getPriority() {
        return this.f23999b;
    }
}
