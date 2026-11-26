package l9;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import android.util.StateSet;
import c5.t;
import com.google.android.material.button.MaterialButton;
import j$.util.Objects;
import java.util.BitSet;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class h extends Drawable implements m0.c, o {
    public static final Paint F;
    public static final e[] G;
    public d1.f A;
    public final d1.e[] B;
    public float[] C;
    public float[] D;
    public d E;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f27529a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c f27530b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n.f[] f27531c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n.f[] f27532d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final BitSet f27533e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f27534f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f27535g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Matrix f27536h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Path f27537i;
    public final Path j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final RectF f27538k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RectF f27539l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Region f27540m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Region f27541n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Paint f27542o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Paint f27543p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final k9.a f27544q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final b f27545r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final l f27546s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public PorterDuffColorFilter f27547t;
    public PorterDuffColorFilter u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f27548v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final RectF f27549w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final boolean f27550x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f27551y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public k f27552z;

    public class a implements k.b {
        public a() {
        }

        @Override // l9.k.b
        public final l9.d a(l9.d dVar) {
            return dVar instanceof i ? dVar : new l9.b(-h.this.j(), dVar);
        }
    }

    public class b {
        public b() {
        }
    }

    public static class c extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public k f27555a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public q f27556b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public b9.a f27557c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public ColorStateList f27558d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public ColorStateList f27559e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public ColorStateList f27560f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public PorterDuff.Mode f27561g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public Rect f27562h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final float f27563i;
        public float j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public float f27564k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f27565l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public float f27566m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public float f27567n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f27568o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f27569p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public final Paint.Style f27570q;

        public c(c cVar) {
            this.f27558d = null;
            this.f27559e = null;
            this.f27560f = null;
            this.f27561g = PorterDuff.Mode.SRC_IN;
            this.f27562h = null;
            this.f27563i = 1.0f;
            this.j = 1.0f;
            this.f27565l = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f27566m = 0.0f;
            this.f27567n = 0.0f;
            this.f27568o = 0;
            this.f27569p = 0;
            this.f27570q = Paint.Style.FILL_AND_STROKE;
            this.f27555a = cVar.f27555a;
            this.f27556b = cVar.f27556b;
            this.f27557c = cVar.f27557c;
            this.f27564k = cVar.f27564k;
            this.f27558d = cVar.f27558d;
            this.f27559e = cVar.f27559e;
            this.f27561g = cVar.f27561g;
            this.f27560f = cVar.f27560f;
            this.f27565l = cVar.f27565l;
            this.f27563i = cVar.f27563i;
            this.f27569p = cVar.f27569p;
            this.j = cVar.j;
            this.f27566m = cVar.f27566m;
            this.f27567n = cVar.f27567n;
            this.f27568o = cVar.f27568o;
            this.f27570q = cVar.f27570q;
            if (cVar.f27562h != null) {
                this.f27562h = new Rect(cVar.f27562h);
            }
        }

        public c(k kVar) {
            this.f27558d = null;
            this.f27559e = null;
            this.f27560f = null;
            this.f27561g = PorterDuff.Mode.SRC_IN;
            this.f27562h = null;
            this.f27563i = 1.0f;
            this.j = 1.0f;
            this.f27565l = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f27566m = 0.0f;
            this.f27567n = 0.0f;
            this.f27568o = 0;
            this.f27569p = 0;
            this.f27570q = Paint.Style.FILL_AND_STROKE;
            this.f27555a = kVar;
            this.f27557c = null;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable() {
            h hVar = new h(this);
            hVar.f27534f = true;
            hVar.f27535g = true;
            return hVar;
        }
    }

    public interface d {
    }

    public static class e extends k7.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27571a;

        public e(int i10) {
            this.f27571a = i10;
        }

        @Override // k7.c
        public final float l(o oVar) {
            float[] fArr = ((h) oVar).C;
            if (fArr != null) {
                return fArr[this.f27571a];
            }
            return 0.0f;
        }

        @Override // k7.c
        public final void r(o oVar, float f10) {
            h hVar = (h) oVar;
            float[] fArr = hVar.C;
            if (fArr != null) {
                int i10 = this.f27571a;
                if (fArr[i10] != f10) {
                    fArr[i10] = f10;
                    d dVar = hVar.E;
                    if (dVar != null) {
                        float fI = hVar.i();
                        MaterialButton materialButton = (MaterialButton) ((t) dVar).f5242b;
                        int i11 = (int) (fI * 0.11f);
                        if (materialButton.f11498x != i11) {
                            materialButton.f11498x = i11;
                            materialButton.j();
                            materialButton.invalidate();
                        }
                    }
                    hVar.invalidateSelf();
                }
            }
        }
    }

    static {
        new j();
        new j();
        new j();
        new j();
        new f();
        new f();
        new f();
        new f();
        int i10 = 0;
        a4.b.h(0);
        Paint paint = new Paint(1);
        F = paint;
        paint.setColor(-1);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        G = new e[4];
        while (true) {
            e[] eVarArr = G;
            if (i10 >= eVarArr.length) {
                return;
            }
            eVarArr[i10] = new e(i10);
            i10++;
        }
    }

    public h() {
        this(new k());
    }

    public h(Context context, AttributeSet attributeSet, int i10, int i11) {
        this(k.c(context, attributeSet, i10, i11).a());
    }

    public h(c cVar) {
        this.f27529a = new a();
        this.f27531c = new n.f[4];
        this.f27532d = new n.f[4];
        this.f27533e = new BitSet(8);
        this.f27536h = new Matrix();
        this.f27537i = new Path();
        this.j = new Path();
        this.f27538k = new RectF();
        this.f27539l = new RectF();
        this.f27540m = new Region();
        this.f27541n = new Region();
        Paint paint = new Paint(1);
        this.f27542o = paint;
        Paint paint2 = new Paint(1);
        this.f27543p = paint2;
        this.f27544q = new k9.a();
        this.f27546s = Looper.getMainLooper().getThread() == Thread.currentThread() ? l.a.f27606a : new l();
        this.f27549w = new RectF();
        this.f27550x = true;
        this.f27551y = true;
        this.B = new d1.e[4];
        this.f27530b = cVar;
        paint2.setStyle(Paint.Style.STROKE);
        paint.setStyle(Paint.Style.FILL);
        s();
        q(getState());
        this.f27545r = new b();
    }

    public h(k kVar) {
        this(new c(kVar));
    }

    public static float c(RectF rectF, k kVar, float[] fArr) {
        if (fArr == null) {
            if (kVar.f(rectF)) {
                return kVar.f27577e.a(rectF);
            }
            return -1.0f;
        }
        if (fArr.length > 1) {
            float f10 = fArr[0];
            for (int i10 = 1; i10 < fArr.length; i10++) {
                if (fArr[i10] != f10) {
                    return -1.0f;
                }
            }
        }
        if (kVar.e()) {
            return fArr[0];
        }
        return -1.0f;
    }

    public final void b(RectF rectF, Path path) {
        c cVar = this.f27530b;
        this.f27546s.a(cVar.f27555a, this.C, cVar.j, rectF, this.f27545r, path);
        if (this.f27530b.f27563i != 1.0f) {
            Matrix matrix = this.f27536h;
            matrix.reset();
            float f10 = this.f27530b.f27563i;
            matrix.setScale(f10, f10, rectF.width() / 2.0f, rectF.height() / 2.0f);
            path.transform(matrix);
        }
        path.computeBounds(this.f27549w, true);
    }

    public final int d(int i10) {
        int i11;
        c cVar = this.f27530b;
        float f10 = cVar.f27567n + 0.0f + cVar.f27566m;
        b9.a aVar = cVar.f27557c;
        if (aVar == null || !aVar.f4567a || l0.a.i(i10, SnappyFramed.STREAM_IDENTIFIER_FLAG) != aVar.f4570d) {
            return i10;
        }
        float f11 = aVar.f4571e;
        float fMin = (f11 <= 0.0f || f10 <= 0.0f) ? 0.0f : Math.min(((((float) Math.log1p(f10 / f11)) * 4.5f) + 2.0f) / 100.0f, 1.0f);
        int iAlpha = Color.alpha(i10);
        int iG = ah.a.g(l0.a.i(i10, SnappyFramed.STREAM_IDENTIFIER_FLAG), fMin, aVar.f4568b);
        if (fMin > 0.0f && (i11 = aVar.f4569c) != 0) {
            iG = l0.a.g(l0.a.i(i11, b9.a.f4566f), iG);
        }
        return l0.a.i(iG, iAlpha);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0099  */
    /* JADX WARN: Code duplicated, block: B:32:0x009f  */
    /* JADX WARN: Code duplicated, block: B:36:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:37:0x00da  */
    /* JADX WARN: Code duplicated, block: B:39:0x00fc A[ADDED_TO_REGION] */
    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Paint paint;
        int iWidth;
        PorterDuffColorFilter porterDuffColorFilter = this.f27547t;
        Paint paint2 = this.f27542o;
        paint2.setColorFilter(porterDuffColorFilter);
        int alpha = paint2.getAlpha();
        int i10 = this.f27530b.f27565l;
        paint2.setAlpha(((i10 + (i10 >>> 7)) * alpha) >>> 8);
        PorterDuffColorFilter porterDuffColorFilter2 = this.u;
        Paint paint3 = this.f27543p;
        paint3.setColorFilter(porterDuffColorFilter2);
        paint3.setStrokeWidth(this.f27530b.f27564k);
        int alpha2 = paint3.getAlpha();
        int i11 = this.f27530b.f27565l;
        paint3.setAlpha(((i11 + (i11 >>> 7)) * alpha2) >>> 8);
        Paint.Style style = this.f27530b.f27570q;
        if (style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.FILL) {
            boolean z10 = this.f27534f;
            paint = paint2;
            Path path = this.f27537i;
            if (z10) {
                b(h(), path);
                this.f27534f = false;
            }
            c cVar = this.f27530b;
            cVar.getClass();
            if (cVar.f27568o > 0 && !cVar.f27555a.f(h())) {
                float[] fArr = this.C;
                if (fArr != null) {
                    int i12 = 1;
                    if (fArr.length > 1) {
                        float f10 = fArr[0];
                        while (true) {
                            if (i12 < fArr.length) {
                                if (fArr[i12] == f10) {
                                    i12++;
                                }
                            } else if (!this.f27530b.f27555a.e()) {
                            }
                            if (!path.isConvex()) {
                                canvas.save();
                                double d10 = 0;
                                canvas.translate((int) (Math.sin(Math.toRadians(d10)) * ((double) this.f27530b.f27569p)), (int) (Math.cos(Math.toRadians(d10)) * ((double) this.f27530b.f27569p)));
                                if (!this.f27550x) {
                                    RectF rectF = this.f27549w;
                                    iWidth = (int) (rectF.width() - getBounds().width());
                                    int iHeight = (int) (rectF.height() - getBounds().height());
                                    if (iWidth >= 0) {
                                    }
                                    throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
                                }
                                e(canvas);
                                canvas.restore();
                            }
                        }
                    } else if (!this.f27530b.f27555a.e()) {
                        if (!path.isConvex() && Build.VERSION.SDK_INT < 29) {
                            canvas.save();
                            double d11 = 0;
                            canvas.translate((int) (Math.sin(Math.toRadians(d11)) * ((double) this.f27530b.f27569p)), (int) (Math.cos(Math.toRadians(d11)) * ((double) this.f27530b.f27569p)));
                            if (!this.f27550x) {
                                e(canvas);
                                canvas.restore();
                            } else {
                                RectF rectF2 = this.f27549w;
                                iWidth = (int) (rectF2.width() - getBounds().width());
                                int iHeight2 = (int) (rectF2.height() - getBounds().height());
                                if (iWidth >= 0 || iHeight2 < 0) {
                                    throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
                                }
                                Bitmap bitmapCreateBitmap = Bitmap.createBitmap((this.f27530b.f27568o * 2) + ((int) rectF2.width()) + iWidth, (this.f27530b.f27568o * 2) + ((int) rectF2.height()) + iHeight2, Bitmap.Config.ARGB_8888);
                                Canvas canvas2 = new Canvas(bitmapCreateBitmap);
                                float f11 = (getBounds().left - this.f27530b.f27568o) - iWidth;
                                float f12 = (getBounds().top - this.f27530b.f27568o) - iHeight2;
                                canvas2.translate(-f11, -f12);
                                e(canvas2);
                                canvas.drawBitmap(bitmapCreateBitmap, f11, f12, (Paint) null);
                                bitmapCreateBitmap.recycle();
                                canvas.restore();
                            }
                        }
                    }
                } else if (!path.isConvex()) {
                    canvas.save();
                    double d12 = 0;
                    canvas.translate((int) (Math.sin(Math.toRadians(d12)) * ((double) this.f27530b.f27569p)), (int) (Math.cos(Math.toRadians(d12)) * ((double) this.f27530b.f27569p)));
                    if (!this.f27550x) {
                        RectF rectF3 = this.f27549w;
                        iWidth = (int) (rectF3.width() - getBounds().width());
                        int iHeight3 = (int) (rectF3.height() - getBounds().height());
                        if (iWidth >= 0) {
                        }
                        throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
                    }
                    e(canvas);
                    canvas.restore();
                }
            }
            f(canvas, paint, path, this.f27530b.f27555a, this.C, h());
        } else {
            paint = paint2;
        }
        if (k()) {
            if (this.f27535g) {
                this.f27552z = this.f27530b.f27555a.h(this.f27529a);
                float[] fArr2 = this.C;
                if (fArr2 != null) {
                    if (this.D == null) {
                        this.D = new float[fArr2.length];
                    }
                    float fJ = j();
                    int i13 = 0;
                    while (true) {
                        float[] fArr3 = this.C;
                        if (i13 >= fArr3.length) {
                            break;
                        }
                        this.D[i13] = Math.max(0.0f, fArr3[i13] - fJ);
                        i13++;
                    }
                } else {
                    this.D = null;
                }
                k kVar = this.f27552z;
                float[] fArr4 = this.D;
                float f13 = this.f27530b.j;
                RectF rectFH = h();
                RectF rectF4 = this.f27539l;
                rectF4.set(rectFH);
                float fJ2 = j();
                rectF4.inset(fJ2, fJ2);
                this.f27546s.a(kVar, fArr4, f13, rectF4, null, this.j);
                this.f27535g = false;
            }
            g(canvas);
        }
        paint.setAlpha(alpha);
        paint3.setAlpha(alpha2);
    }

    public final void e(Canvas canvas) {
        if (this.f27533e.cardinality() > 0) {
            Log.w("h", "Compatibility shadow requested but can't be drawn for all operations in this shape.");
        }
        int i10 = this.f27530b.f27569p;
        Path path = this.f27537i;
        k9.a aVar = this.f27544q;
        if (i10 != 0) {
            canvas.drawPath(path, aVar.f26421a);
        }
        for (int i11 = 0; i11 < 4; i11++) {
            n.f fVar = this.f27531c[i11];
            int i12 = this.f27530b.f27568o;
            Matrix matrix = n.f.f27631b;
            fVar.a(matrix, aVar, i12, canvas);
            this.f27532d[i11].a(matrix, aVar, this.f27530b.f27568o, canvas);
        }
        if (this.f27550x) {
            double d10 = 0;
            int iSin = (int) (Math.sin(Math.toRadians(d10)) * ((double) this.f27530b.f27569p));
            int iCos = (int) (Math.cos(Math.toRadians(d10)) * ((double) this.f27530b.f27569p));
            canvas.translate(-iSin, -iCos);
            canvas.drawPath(path, F);
            canvas.translate(iSin, iCos);
        }
    }

    public final void f(Canvas canvas, Paint paint, Path path, k kVar, float[] fArr, RectF rectF) {
        float fC = c(rectF, kVar, fArr);
        if (fC < 0.0f) {
            canvas.drawPath(path, paint);
        } else {
            float f10 = fC * this.f27530b.j;
            canvas.drawRoundRect(rectF, f10, f10, paint);
        }
    }

    public void g(Canvas canvas) {
        k kVar = this.f27552z;
        float[] fArr = this.D;
        RectF rectFH = h();
        RectF rectF = this.f27539l;
        rectF.set(rectFH);
        float fJ = j();
        rectF.inset(fJ, fJ);
        f(canvas, this.f27543p, this.j, kVar, fArr, rectF);
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.f27530b.f27565l;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        return this.f27530b;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(Outline outline) {
        this.f27530b.getClass();
        RectF rectFH = h();
        if (rectFH.isEmpty()) {
            return;
        }
        float fC = c(rectFH, this.f27530b.f27555a, this.C);
        if (fC >= 0.0f) {
            outline.setRoundRect(getBounds(), fC * this.f27530b.j);
            return;
        }
        boolean z10 = this.f27534f;
        Path path = this.f27537i;
        if (z10) {
            b(rectFH, path);
            this.f27534f = false;
        }
        int i10 = Build.VERSION.SDK_INT;
        if (i10 >= 30) {
            a9.c.b.a(outline, path);
            return;
        }
        if (i10 >= 29) {
            try {
                a9.c.a.a(outline, path);
            } catch (IllegalArgumentException unused) {
            }
        } else if (path.isConvex()) {
            a9.c.a.a(outline, path);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean getPadding(Rect rect) {
        Rect rect2 = this.f27530b.f27562h;
        if (rect2 == null) {
            return super.getPadding(rect);
        }
        rect.set(rect2);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final Region getTransparentRegion() {
        Rect bounds = getBounds();
        Region region = this.f27540m;
        region.set(bounds);
        RectF rectFH = h();
        Path path = this.f27537i;
        b(rectFH, path);
        Region region2 = this.f27541n;
        region2.setPath(path, region);
        region.op(region2, Region.Op.DIFFERENCE);
        return region;
    }

    public final RectF h() {
        Rect bounds = getBounds();
        RectF rectF = this.f27538k;
        rectF.set(bounds);
        return rectF;
    }

    public final float i() {
        float[] fArr = this.C;
        if (fArr != null) {
            return (((fArr[3] + fArr[2]) - fArr[1]) - fArr[0]) / 2.0f;
        }
        RectF rectFH = h();
        k kVar = this.f27530b.f27555a;
        l lVar = this.f27546s;
        lVar.getClass();
        float fA = kVar.f27577e.a(rectFH);
        k kVar2 = this.f27530b.f27555a;
        lVar.getClass();
        float fA2 = kVar2.f27580h.a(rectFH) + fA;
        k kVar3 = this.f27530b.f27555a;
        lVar.getClass();
        float fA3 = fA2 - kVar3.f27579g.a(rectFH);
        k kVar4 = this.f27530b.f27555a;
        lVar.getClass();
        return (fA3 - kVar4.f27578f.a(rectFH)) / 2.0f;
    }

    @Override // android.graphics.drawable.Drawable
    public final void invalidateSelf() {
        this.f27534f = true;
        this.f27535g = true;
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        if (super.isStateful()) {
            return true;
        }
        ColorStateList colorStateList = this.f27530b.f27560f;
        if (colorStateList != null && colorStateList.isStateful()) {
            return true;
        }
        this.f27530b.getClass();
        ColorStateList colorStateList2 = this.f27530b.f27559e;
        if (colorStateList2 != null && colorStateList2.isStateful()) {
            return true;
        }
        ColorStateList colorStateList3 = this.f27530b.f27558d;
        if (colorStateList3 != null && colorStateList3.isStateful()) {
            return true;
        }
        q qVar = this.f27530b.f27556b;
        return qVar != null && qVar.d();
    }

    public final float j() {
        if (k()) {
            return this.f27543p.getStrokeWidth() / 2.0f;
        }
        return 0.0f;
    }

    public final boolean k() {
        Paint.Style style = this.f27530b.f27570q;
        return (style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.STROKE) && this.f27543p.getStrokeWidth() > 0.0f;
    }

    public final void l(Context context) {
        this.f27530b.f27557c = new b9.a(context);
        t();
    }

    public final void m(d1.f fVar) {
        if (this.A == fVar) {
            return;
        }
        this.A = fVar;
        int i10 = 0;
        while (true) {
            d1.e[] eVarArr = this.B;
            if (i10 >= eVarArr.length) {
                r(getState(), true);
                invalidateSelf();
                return;
            }
            if (eVarArr[i10] == null) {
                eVarArr[i10] = new d1.e(this, G[i10]);
            }
            d1.e eVar = eVarArr[i10];
            d1.f fVar2 = new d1.f();
            fVar2.a((float) fVar.f21286b);
            double d10 = fVar.f21285a;
            fVar2.b((float) (d10 * d10));
            eVar.f21283s = fVar2;
            i10++;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable mutate() {
        this.f27530b = new c(this.f27530b);
        return this;
    }

    public final void n(float f10) {
        c cVar = this.f27530b;
        if (cVar.f27567n != f10) {
            cVar.f27567n = f10;
            t();
        }
    }

    public final void o(ColorStateList colorStateList) {
        c cVar = this.f27530b;
        if (cVar.f27558d != colorStateList) {
            cVar.f27558d = colorStateList;
            onStateChange(getState());
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void onBoundsChange(Rect rect) {
        this.f27534f = true;
        this.f27535g = true;
        super.onBoundsChange(rect);
        if (this.f27530b.f27556b != null && !rect.isEmpty()) {
            r(getState(), this.f27551y);
        }
        this.f27551y = rect.isEmpty();
    }

    @Override // android.graphics.drawable.Drawable, d9.g.b
    public boolean onStateChange(int[] iArr) {
        if (this.f27530b.f27556b != null) {
            r(iArr, false);
        }
        boolean z10 = q(iArr) || s();
        if (z10) {
            invalidateSelf();
        }
        return z10;
    }

    public final void p(q qVar) {
        c cVar = this.f27530b;
        if (cVar.f27556b != qVar) {
            cVar.f27556b = qVar;
            r(getState(), true);
            invalidateSelf();
        }
    }

    public final boolean q(int[] iArr) {
        boolean z10;
        Paint paint;
        int color;
        int colorForState;
        Paint paint2;
        int color2;
        int colorForState2;
        if (this.f27530b.f27558d == null || color2 == (colorForState2 = this.f27530b.f27558d.getColorForState(iArr, (color2 = (paint2 = this.f27542o).getColor())))) {
            z10 = false;
        } else {
            paint2.setColor(colorForState2);
            z10 = true;
        }
        if (this.f27530b.f27559e == null || color == (colorForState = this.f27530b.f27559e.getColorForState(iArr, (color = (paint = this.f27543p).getColor())))) {
            return z10;
        }
        paint.setColor(colorForState);
        return true;
    }

    public final void r(int[] iArr, boolean z10) {
        k kVarA;
        l9.d dVar;
        int i10;
        RectF rectFH = h();
        if (this.f27530b.f27556b == null || rectFH.isEmpty()) {
            return;
        }
        boolean z11 = z10 | (this.A == null);
        if (this.C == null) {
            this.C = new float[4];
        }
        q qVar = this.f27530b.f27556b;
        k[] kVarArr = qVar.f27640d;
        int i11 = qVar.f27637a;
        int[][] iArr2 = qVar.f27639c;
        p pVar = qVar.f27644h;
        p pVar2 = qVar.f27643g;
        p pVar3 = qVar.f27642f;
        p pVar4 = qVar.f27641e;
        int i12 = 0;
        while (true) {
            if (i12 >= i11) {
                i12 = -1;
                break;
            } else if (StateSet.stateSetMatches(iArr2[i12], iArr)) {
                break;
            } else {
                i12++;
            }
        }
        if (i12 < 0) {
            int[] iArr3 = StateSet.WILD_CARD;
            int i13 = 0;
            while (true) {
                if (i13 >= i11) {
                    i10 = -1;
                    break;
                } else {
                    if (StateSet.stateSetMatches(iArr2[i13], iArr3)) {
                        i10 = i13;
                        break;
                    }
                    i13++;
                }
            }
            i12 = i10;
        }
        if (pVar4 == null && pVar3 == null && pVar2 == null && pVar == null) {
            kVarA = kVarArr[i12];
        } else {
            k.a aVarG = kVarArr[i12].g();
            if (pVar4 != null) {
                aVarG.f27588e = pVar4.c(iArr);
            }
            if (pVar3 != null) {
                aVarG.f27589f = pVar3.c(iArr);
            }
            if (pVar2 != null) {
                aVarG.f27591h = pVar2.c(iArr);
            }
            if (pVar != null) {
                aVarG.f27590g = pVar.c(iArr);
            }
            kVarA = aVarG.a();
        }
        int i14 = 0;
        while (i14 < 4) {
            this.f27546s.getClass();
            if (i14 == 1) {
                dVar = kVarA.f27579g;
            } else if (i14 != 2) {
                dVar = i14 != 3 ? kVarA.f27578f : kVarA.f27577e;
            } else {
                dVar = kVarA.f27580h;
            }
            float fA = dVar.a(rectFH);
            if (z11) {
                this.C[i14] = fA;
            }
            d1.e[] eVarArr = this.B;
            d1.e eVar = eVarArr[i14];
            if (eVar != null) {
                eVar.d(fA);
                if (z11) {
                    eVarArr[i14].e();
                }
            }
            i14++;
        }
        if (z11) {
            invalidateSelf();
        }
    }

    public final boolean s() {
        PorterDuffColorFilter porterDuffColorFilter;
        PorterDuffColorFilter porterDuffColorFilter2 = this.f27547t;
        PorterDuffColorFilter porterDuffColorFilter3 = this.u;
        c cVar = this.f27530b;
        ColorStateList colorStateList = cVar.f27560f;
        PorterDuff.Mode mode = cVar.f27561g;
        if (colorStateList == null || mode == null) {
            int color = this.f27542o.getColor();
            int iD = d(color);
            this.f27548v = iD;
            porterDuffColorFilter = iD != color ? new PorterDuffColorFilter(iD, PorterDuff.Mode.SRC_IN) : null;
        } else {
            int iD2 = d(colorStateList.getColorForState(getState(), 0));
            this.f27548v = iD2;
            porterDuffColorFilter = new PorterDuffColorFilter(iD2, mode);
        }
        this.f27547t = porterDuffColorFilter;
        this.f27530b.getClass();
        this.u = null;
        this.f27530b.getClass();
        return (Objects.equals(porterDuffColorFilter2, this.f27547t) && Objects.equals(porterDuffColorFilter3, this.u)) ? false : true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i10) {
        c cVar = this.f27530b;
        if (cVar.f27565l != i10) {
            cVar.f27565l = i10;
            super.invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f27530b.getClass();
        super.invalidateSelf();
    }

    @Override // l9.o
    public final void setShapeAppearanceModel(k kVar) {
        c cVar = this.f27530b;
        cVar.f27555a = kVar;
        cVar.f27556b = null;
        this.C = null;
        this.D = null;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i10) {
        setTintList(ColorStateList.valueOf(i10));
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(ColorStateList colorStateList) {
        this.f27530b.f27560f = colorStateList;
        s();
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(PorterDuff.Mode mode) {
        c cVar = this.f27530b;
        if (cVar.f27561g != mode) {
            cVar.f27561g = mode;
            s();
            super.invalidateSelf();
        }
    }

    public final void t() {
        c cVar = this.f27530b;
        float f10 = cVar.f27567n + 0.0f;
        cVar.f27568o = (int) Math.ceil(0.75f * f10);
        this.f27530b.f27569p = (int) Math.ceil(f10 * 0.25f);
        s();
        super.invalidateSelf();
    }
}
