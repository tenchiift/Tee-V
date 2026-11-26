package com.huawei.openalliance.ad.ppskit.views;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.utils.dh;

/* JADX INFO: loaded from: classes3.dex */
public abstract class g extends ClipDrawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19656a = "HwEclipseClipDrawable";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19657b = 10000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Drawable f19658c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Paint f19659d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Bitmap f19660e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Bitmap f19661f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Canvas f19662g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private PorterDuffXfermode f19663h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f19664i;

    public g(Drawable drawable, int i10, int i11) {
        super(drawable, i10, i11);
        a(drawable);
    }

    private void a() {
        if (this.f19660e != null) {
            return;
        }
        b();
    }

    private void a(Drawable drawable) {
        Paint paint = new Paint();
        this.f19659d = paint;
        paint.setAntiAlias(true);
        this.f19659d.setColor(-16711936);
        this.f19658c = drawable;
        a(PorterDuff.Mode.SRC_IN);
        this.f19664i = dh.l();
    }

    private void b() {
        Rect bounds = getBounds();
        if (bounds.width() <= 0 || bounds.height() <= 0) {
            return;
        }
        Bitmap bitmap = this.f19660e;
        if (bitmap != null) {
            bitmap.recycle();
        }
        this.f19660e = Bitmap.createBitmap(bounds.width(), bounds.height(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(this.f19660e);
        this.f19658c.setBounds(bounds);
        int level = this.f19658c.getLevel();
        this.f19658c.setLevel(10000);
        this.f19658c.draw(canvas);
        this.f19658c.setLevel(level);
    }

    private void c() {
        Rect bounds = getBounds();
        if (bounds.width() <= 0 || bounds.height() <= 0) {
            return;
        }
        Bitmap bitmap = this.f19661f;
        if (bitmap != null) {
            bitmap.recycle();
        }
        this.f19661f = Bitmap.createBitmap(bounds.width(), bounds.height(), Bitmap.Config.ARGB_8888);
        this.f19662g = new Canvas(this.f19661f);
    }

    private void d() {
        Canvas canvas;
        c();
        Path pathB = b(getLevel());
        if (pathB == null || (canvas = this.f19662g) == null) {
            Log.e(f19656a, "getClipPath fail.");
        } else {
            canvas.drawPath(pathB, this.f19659d);
        }
    }

    public void a(int i10) {
        this.f19659d.setColor(i10);
    }

    public void a(PorterDuff.Mode mode) {
        this.f19663h = new PorterDuffXfermode(mode);
    }

    public abstract Path b(int i10);

    @Override // android.graphics.drawable.ClipDrawable, android.graphics.drawable.DrawableWrapper, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (canvas == null) {
            return;
        }
        a();
        d();
        if (this.f19660e == null || this.f19661f == null) {
            return;
        }
        Rect bounds = getBounds();
        if (this.f19664i) {
            canvas.scale(-1.0f, 1.0f, bounds.width() / 2.0f, bounds.height() / 2.0f);
        }
        int iSaveLayer = canvas.saveLayer(0.0f, 0.0f, bounds.width(), bounds.height(), null);
        canvas.drawBitmap(this.f19661f, 0.0f, 0.0f, this.f19659d);
        this.f19659d.setXfermode(this.f19663h);
        canvas.drawBitmap(this.f19660e, 0.0f, 0.0f, this.f19659d);
        this.f19659d.setXfermode(null);
        canvas.restoreToCount(iSaveLayer);
    }

    @Override // android.graphics.drawable.Drawable
    public void setBounds(int i10, int i11, int i12, int i13) {
        super.setBounds(i10, i11, i12, i13);
        this.f19658c.setBounds(i10, i11, i12, i13);
        if (this.f19660e != null) {
            b();
        }
        if (this.f19661f != null) {
            c();
            Path pathB = b(getLevel());
            if (pathB != null) {
                this.f19662g.drawPath(pathB, this.f19659d);
            } else {
                Log.e(f19656a, "getClipPath fail.");
            }
        }
    }
}
