package e7;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final q f22432e = new q(0, 1.0f, 0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f22433a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22434b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f22435c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f22436d;

    public q(int i10, float f10, int i11, int i12) {
        this.f22433a = i10;
        this.f22434b = i11;
        this.f22435c = i12;
        this.f22436d = f10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof q) {
            q qVar = (q) obj;
            if (this.f22433a == qVar.f22433a && this.f22434b == qVar.f22434b && this.f22435c == qVar.f22435c && this.f22436d == qVar.f22436d) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Float.floatToRawIntBits(this.f22436d) + ((((((217 + this.f22433a) * 31) + this.f22434b) * 31) + this.f22435c) * 31);
    }
}
