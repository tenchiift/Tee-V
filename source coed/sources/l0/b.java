package l0;

import android.graphics.Insets;
import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f27035e = new b(0, 0, 0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27036a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f27037b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f27038c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27039d;

    public static class a {
        public static Insets a(int i10, int i11, int i12, int i13) {
            return Insets.of(i10, i11, i12, i13);
        }
    }

    public b(int i10, int i11, int i12, int i13) {
        this.f27036a = i10;
        this.f27037b = i11;
        this.f27038c = i12;
        this.f27039d = i13;
    }

    public static b a(b bVar, b bVar2) {
        return c(Math.max(bVar.f27036a, bVar2.f27036a), Math.max(bVar.f27037b, bVar2.f27037b), Math.max(bVar.f27038c, bVar2.f27038c), Math.max(bVar.f27039d, bVar2.f27039d));
    }

    public static b b(b bVar, b bVar2) {
        return c(Math.min(bVar.f27036a, bVar2.f27036a), Math.min(bVar.f27037b, bVar2.f27037b), Math.min(bVar.f27038c, bVar2.f27038c), Math.min(bVar.f27039d, bVar2.f27039d));
    }

    public static b c(int i10, int i11, int i12, int i13) {
        return (i10 == 0 && i11 == 0 && i12 == 0 && i13 == 0) ? f27035e : new b(i10, i11, i12, i13);
    }

    public static b d(Insets insets) {
        return c(insets.left, insets.top, insets.right, insets.bottom);
    }

    public final Insets e() {
        return a.a(this.f27036a, this.f27037b, this.f27038c, this.f27039d);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || b.class != obj.getClass()) {
            return false;
        }
        b bVar = (b) obj;
        return this.f27039d == bVar.f27039d && this.f27036a == bVar.f27036a && this.f27038c == bVar.f27038c && this.f27037b == bVar.f27037b;
    }

    public final int hashCode() {
        return (((((this.f27036a * 31) + this.f27037b) * 31) + this.f27038c) * 31) + this.f27039d;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Insets{left=");
        sb2.append(this.f27036a);
        sb2.append(", top=");
        sb2.append(this.f27037b);
        sb2.append(", right=");
        sb2.append(this.f27038c);
        sb2.append(", bottom=");
        return y.f(sb2, this.f27039d, '}');
    }
}
