package ea;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import l7.i;

/* JADX INFO: loaded from: classes.dex */
public final class d implements l7.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f22454a;

    public d() {
        this.f22454a = new fa.f();
    }

    public void a(Exception exc) {
        fa.f fVar = (fa.f) this.f22454a;
        synchronized (fVar.f22798a) {
            try {
                if (!fVar.f22799b) {
                    fVar.f22799b = true;
                    fVar.f22801d = exc;
                    fVar.f22798a.notifyAll();
                    fVar.f();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void b(Object obj) {
        fa.f fVar = (fa.f) this.f22454a;
        synchronized (fVar.f22798a) {
            try {
                if (!fVar.f22799b) {
                    fVar.f22799b = true;
                    fVar.f22800c = obj;
                    fVar.f22798a.notifyAll();
                    fVar.f();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // l7.a
    public void f(Bitmap bitmap) {
        Bitmap bitmap2 = null;
        if (bitmap != null) {
            int width = bitmap.getWidth();
            int height = bitmap.getHeight();
            float f10 = width;
            int i10 = (int) (((9.0f * f10) / 16.0f) + 0.5f);
            float f11 = (i10 - height) / 2;
            RectF rectF = new RectF(0.0f, f11, f10, height + f11);
            Bitmap.Config config = bitmap.getConfig();
            if (config == null) {
                config = Bitmap.Config.ARGB_8888;
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(width, i10, config);
            new Canvas(bitmapCreateBitmap).drawBitmap(bitmap, (Rect) null, rectF, (Paint) null);
            bitmap2 = bitmapCreateBitmap;
        }
        ((i) this.f22454a).i(bitmap2, 0);
    }
}
