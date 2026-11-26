package l9;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class i implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f27572a;

    public i(float f10) {
        this.f27572a = f10;
    }

    @Override // l9.d
    public final float a(RectF rectF) {
        return Math.min(rectF.width(), rectF.height()) * this.f27572a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof i) && this.f27572a == ((i) obj).f27572a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f27572a)});
    }

    public final String toString() {
        return a0.g.c(new StringBuilder(), (int) (this.f27572a * 100.0f), "%");
    }
}
