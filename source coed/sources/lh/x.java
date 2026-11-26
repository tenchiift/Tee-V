package lh;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;

/* JADX INFO: loaded from: classes4.dex */
public final class x extends Drawable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f27989c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bitmap f27990a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Bitmap f27991b;

    public static final class a {
        public static Drawable a(Drawable drawable) {
            Bitmap bitmap;
            if (drawable == null) {
                return null;
            }
            return (Build.VERSION.SDK_INT < 26 || !(drawable instanceof BitmapDrawable) || (bitmap = ((BitmapDrawable) drawable).getBitmap()) == null || bitmap.getConfig() != Bitmap.Config.HARDWARE) ? drawable : new x(bitmap);
        }
    }

    public x(Bitmap bitmap) {
        this.f27990a = bitmap;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        boolean zIsHardwareAccelerated = canvas.isHardwareAccelerated();
        Bitmap bitmapCopy = this.f27990a;
        if (!zIsHardwareAccelerated) {
            Bitmap bitmap = this.f27991b;
            if (bitmap == null) {
                bitmapCopy = bitmapCopy.copy(Bitmap.Config.ARGB_8888, false);
                this.f27991b = bitmapCopy;
            } else {
                bitmapCopy = bitmap;
            }
        }
        canvas.drawBitmap(bitmapCopy, (Rect) null, getBounds(), (Paint) null);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f27990a.getHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f27990a.getWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
    }
}
