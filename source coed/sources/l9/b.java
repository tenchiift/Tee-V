package l9;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f27526a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f27527b;

    public b(float f10, d dVar) {
        while (dVar instanceof b) {
            dVar = ((b) dVar).f27526a;
            f10 += ((b) dVar).f27527b;
        }
        this.f27526a = dVar;
        this.f27527b = f10;
    }

    @Override // l9.d
    public final float a(RectF rectF) {
        return Math.max(0.0f, this.f27526a.a(rectF) + this.f27527b);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f27526a.equals(bVar.f27526a) && this.f27527b == bVar.f27527b;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f27526a, Float.valueOf(this.f27527b)});
    }
}
