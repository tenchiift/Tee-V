package b3;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Movie;
import android.graphics.Paint;
import android.graphics.Picture;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import androidx.appcompat.view.menu.r;
import i3.f;
import java.util.ArrayList;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes.dex */
public final class b extends Drawable implements Animatable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Movie f4418a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Bitmap.Config f4419b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f4420c;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Canvas f4425h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Bitmap f4426i;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f4428l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f4429m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f4430n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f4431o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f4432p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Picture f4434r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f4436t;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Paint f4421d = new Paint(3);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f4422e = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Rect f4423f = new Rect();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Rect f4424g = new Rect();
    public float j = 1.0f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f4427k = 1.0f;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f4433q = -1;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public k3.a f4435s = k3.a.f26202a;

    public b(Movie movie, Bitmap.Config config, f fVar) {
        this.f4418a = movie;
        this.f4419b = config;
        this.f4420c = fVar;
        if (m3.c.a(config)) {
            throw new IllegalArgumentException("Bitmap config must not be hardware.");
        }
    }

    public final void a(Canvas canvas) {
        Paint paint = this.f4421d;
        Canvas canvas2 = this.f4425h;
        Bitmap bitmap = this.f4426i;
        if (canvas2 == null || bitmap == null) {
            return;
        }
        canvas2.drawColor(0, PorterDuff.Mode.CLEAR);
        int iSave = canvas2.save();
        try {
            float f10 = this.j;
            canvas2.scale(f10, f10);
            this.f4418a.draw(canvas2, 0.0f, 0.0f, paint);
            Picture picture = this.f4434r;
            if (picture != null) {
                picture.draw(canvas2);
            }
            canvas2.restoreToCount(iSave);
            int iSave2 = canvas.save();
            try {
                canvas.translate(this.f4428l, this.f4429m);
                float f11 = this.f4427k;
                canvas.scale(f11, f11);
                canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
            } finally {
                canvas.restoreToCount(iSave2);
            }
        } catch (Throwable th2) {
            canvas2.restoreToCount(iSave);
            throw th2;
        }
    }

    public final void b(Rect rect) {
        Rect rect2 = this.f4423f;
        if (l.a(rect2, rect)) {
            return;
        }
        rect2.set(rect);
        int iWidth = rect.width();
        int iHeight = rect.height();
        Movie movie = this.f4418a;
        int iWidth2 = movie.width();
        int iHeight2 = movie.height();
        if (iWidth2 <= 0 || iHeight2 <= 0) {
            return;
        }
        f fVar = this.f4420c;
        double dG = a4.c.g(iWidth2, iHeight2, iWidth, iHeight, fVar);
        if (!this.f4436t && dG > 1.0d) {
            dG = 1.0d;
        }
        float f10 = (float) dG;
        this.j = f10;
        int i10 = (int) (iWidth2 * f10);
        int i11 = (int) (f10 * iHeight2);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i10, i11, this.f4419b);
        Bitmap bitmap = this.f4426i;
        if (bitmap != null) {
            bitmap.recycle();
        }
        this.f4426i = bitmapCreateBitmap;
        this.f4425h = new Canvas(bitmapCreateBitmap);
        if (this.f4436t) {
            this.f4427k = 1.0f;
            this.f4428l = 0.0f;
            this.f4429m = 0.0f;
            return;
        }
        float fG = (float) a4.c.g(i10, i11, iWidth, iHeight, fVar);
        this.f4427k = fG;
        float f11 = iWidth - (i10 * fG);
        float f12 = 2;
        this.f4428l = (f11 / f12) + rect.left;
        this.f4429m = ((iHeight - (fG * i11)) / f12) + rect.top;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        boolean z10;
        Movie movie = this.f4418a;
        int iDuration = movie.duration();
        if (iDuration == 0) {
            iDuration = 0;
            z10 = false;
        } else {
            if (this.f4430n) {
                this.f4432p = SystemClock.uptimeMillis();
            }
            int i10 = (int) (this.f4432p - this.f4431o);
            int i11 = i10 / iDuration;
            int i12 = this.f4433q;
            z10 = i12 == -1 || i11 <= i12;
            if (z10) {
                iDuration = i10 - (i11 * iDuration);
            }
        }
        movie.setTime(iDuration);
        if (this.f4436t) {
            int width = canvas.getWidth();
            int height = canvas.getHeight();
            Rect rect = this.f4424g;
            rect.set(0, 0, width, height);
            b(rect);
            int iSave = canvas.save();
            try {
                float f10 = 1 / this.j;
                canvas.scale(f10, f10);
                a(canvas);
                canvas.restoreToCount(iSave);
            } catch (Throwable th2) {
                canvas.restoreToCount(iSave);
                throw th2;
            }
        } else {
            b(getBounds());
            a(canvas);
        }
        if (this.f4430n && z10) {
            invalidateSelf();
        } else {
            stop();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f4418a.height();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f4418a.width();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        if (this.f4421d.getAlpha() != 255) {
            return -3;
        }
        k3.a aVar = this.f4435s;
        if (aVar != k3.a.f26203b) {
            return (aVar == k3.a.f26202a && this.f4418a.isOpaque()) ? -1 : -3;
        }
        return -1;
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        return this.f4430n;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        if (i10 < 0 || i10 >= 256) {
            throw new IllegalArgumentException(r.f(i10, "Invalid alpha: ").toString());
        }
        this.f4421d.setAlpha(i10);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f4421d.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        if (this.f4430n) {
            return;
        }
        this.f4430n = true;
        this.f4431o = SystemClock.uptimeMillis();
        ArrayList arrayList = this.f4422e;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            ((e2.c) arrayList.get(i10)).b(this);
        }
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        if (this.f4430n) {
            this.f4430n = false;
            ArrayList arrayList = this.f4422e;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                ((e2.c) arrayList.get(i10)).a(this);
            }
        }
    }
}
