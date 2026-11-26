package l9;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f27528a;

    public c(float f10) {
        this.f27528a = f10;
    }

    @Override // l9.d
    public final float a(RectF rectF) {
        return androidx.appcompat.widget.i.g(this.f27528a, 0.0f, Math.min(rectF.width() / 2.0f, rectF.height() / 2.0f));
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof c) && this.f27528a == ((c) obj).f27528a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f27528a)});
    }
}
