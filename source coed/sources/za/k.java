package za;

import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.Shader;

/* JADX INFO: loaded from: classes3.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f37415a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f37416b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f37417c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f37418d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f37419e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f37420f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public LinearGradient f37421g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public LinearGradient f37422h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Rect f37423i = new Rect();
    public final Paint j;

    public k() {
        Paint paint = new Paint();
        this.j = paint;
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        paint.setDither(true);
    }

    public final LinearGradient a(int i10, int i11) {
        float f10 = (i10 - i11) - this.f37420f;
        return new LinearGradient(f10 - this.f37419e, 0.0f, f10, 0.0f, -16777216, 0, Shader.TileMode.CLAMP);
    }

    public final LinearGradient b(int i10, int i11) {
        float f10 = (i10 - i11) - this.f37420f;
        return new LinearGradient(0.0f, f10 - this.f37419e, 0.0f, f10, -16777216, 0, Shader.TileMode.CLAMP);
    }
}
