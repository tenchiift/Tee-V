package l9;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f27525a;

    public a(float f10) {
        this.f27525a = f10;
    }

    @Override // l9.d
    public final float a(RectF rectF) {
        return this.f27525a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof a) && this.f27525a == ((a) obj).f27525a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f27525a)});
    }

    public final String toString() {
        return this.f27525a + "px";
    }
}
