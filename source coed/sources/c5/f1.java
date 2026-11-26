package c5;

import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class f1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final f1 f4992d = new f1(1.0f);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f4993a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f4994b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4995c;

    public f1(float f10) {
        this(f10, 1.0f);
    }

    public f1(float f10, float f11) {
        d7.a.b(f10 > 0.0f);
        d7.a.b(f11 > 0.0f);
        this.f4993a = f10;
        this.f4994b = f11;
        this.f4995c = Math.round(f10 * 1000.0f);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && f1.class == obj.getClass()) {
            f1 f1Var = (f1) obj;
            if (this.f4993a == f1Var.f4993a && this.f4994b == f1Var.f4994b) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Float.floatToRawIntBits(this.f4994b) + ((Float.floatToRawIntBits(this.f4993a) + 527) * 31);
    }

    public final String toString() {
        Object[] objArr = {Float.valueOf(this.f4993a), Float.valueOf(this.f4994b)};
        int i10 = d7.j0.f21513a;
        return String.format(Locale.US, "PlaybackParameters(speed=%.2f, pitch=%.2f)", objArr);
    }
}
