package ie;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f24569a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24570b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f24571c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f24572d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f24573e;

    public b(int i10, byte[] bArr) {
        this.f24569a = i10;
        this.f24570b = bArr.length;
        this.f24571c = bArr;
    }

    public b(byte[] bArr) {
        a.b bVar = a.b.UNKNOWN;
        this.f24569a = 3;
        this.f24570b = bArr.length;
        this.f24571c = bArr;
    }

    public abstract StringBuilder a();

    public abstract a.b b();

    public abstract CharSequence c();

    public final String toString() {
        if (this.f24572d == null) {
            this.f24572d = c().toString();
        }
        return this.f24572d;
    }
}
