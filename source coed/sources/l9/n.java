package l9;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Shader;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Deprecated
    public float f27609a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @Deprecated
    public float f27610b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @Deprecated
    public float f27611c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @Deprecated
    public float f27612d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @Deprecated
    public float f27613e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @Deprecated
    public float f27614f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f27615g = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f27616h = new ArrayList();

    public static class a extends f {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c f27617c;

        public a(c cVar) {
            this.f27617c = cVar;
        }

        @Override // l9.n.f
        public final void a(Matrix matrix, k9.a aVar, int i10, Canvas canvas) {
            char c10;
            c cVar = this.f27617c;
            float f10 = cVar.f27626f;
            float f11 = cVar.f27627g;
            RectF rectF = new RectF(cVar.f27622b, cVar.f27623c, cVar.f27624d, cVar.f27625e);
            Paint paint = aVar.f26422b;
            boolean z10 = f11 < 0.0f;
            Path path = aVar.f26427g;
            int[] iArr = k9.a.f26419k;
            if (z10) {
                iArr[0] = 0;
                iArr[1] = aVar.f26426f;
                iArr[2] = aVar.f26425e;
                iArr[3] = aVar.f26424d;
                c10 = 1;
            } else {
                path.rewind();
                c10 = 1;
                path.moveTo(rectF.centerX(), rectF.centerY());
                path.arcTo(rectF, f10, f11);
                path.close();
                float f12 = -i10;
                rectF.inset(f12, f12);
                iArr[0] = 0;
                iArr[1] = aVar.f26424d;
                iArr[2] = aVar.f26425e;
                iArr[3] = aVar.f26426f;
            }
            float fWidth = rectF.width() / 2.0f;
            if (fWidth <= 0.0f) {
                return;
            }
            float f13 = 1.0f - (i10 / fWidth);
            float[] fArr = k9.a.f26420l;
            fArr[c10] = f13;
            fArr[2] = ((1.0f - f13) / 2.0f) + f13;
            paint.setShader(new RadialGradient(rectF.centerX(), rectF.centerY(), fWidth, iArr, fArr, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.concat(matrix);
            canvas.scale(1.0f, rectF.height() / rectF.width());
            if (!z10) {
                canvas.clipPath(path, Region.Op.DIFFERENCE);
                canvas.drawPath(path, aVar.f26428h);
            }
            canvas.drawArc(rectF, f10, f11, true, paint);
            canvas.restore();
        }
    }

    public static class b extends f {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final d f27618c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final float f27619d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final float f27620e;

        public b(d dVar, float f10, float f11) {
            this.f27618c = dVar;
            this.f27619d = f10;
            this.f27620e = f11;
        }

        @Override // l9.n.f
        public final void a(Matrix matrix, k9.a aVar, int i10, Canvas canvas) {
            d dVar = this.f27618c;
            float f10 = dVar.f27629c;
            float f11 = this.f27620e;
            float f12 = dVar.f27628b;
            float f13 = this.f27619d;
            RectF rectF = new RectF(0.0f, 0.0f, (float) Math.hypot(f10 - f11, f12 - f13), 0.0f);
            Matrix matrix2 = this.f27632a;
            matrix2.set(matrix);
            matrix2.preTranslate(f13, f11);
            matrix2.preRotate(b());
            aVar.getClass();
            rectF.bottom += i10;
            rectF.offset(0.0f, -i10);
            int i11 = aVar.f26426f;
            int[] iArr = k9.a.f26418i;
            iArr[0] = i11;
            iArr[1] = aVar.f26425e;
            iArr[2] = aVar.f26424d;
            Paint paint = aVar.f26423c;
            float f14 = rectF.left;
            paint.setShader(new LinearGradient(f14, rectF.top, f14, rectF.bottom, iArr, k9.a.j, Shader.TileMode.CLAMP));
            canvas.save();
            canvas.concat(matrix2);
            canvas.drawRect(rectF, paint);
            canvas.restore();
        }

        public final float b() {
            d dVar = this.f27618c;
            return (float) Math.toDegrees(Math.atan((dVar.f27629c - this.f27620e) / (dVar.f27628b - this.f27619d)));
        }
    }

    public static class c extends e {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static final RectF f27621h = new RectF();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        @Deprecated
        public final float f27622b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        @Deprecated
        public final float f27623c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        @Deprecated
        public final float f27624d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        @Deprecated
        public final float f27625e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        @Deprecated
        public float f27626f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        @Deprecated
        public float f27627g;

        public c(float f10, float f11, float f12, float f13) {
            this.f27622b = f10;
            this.f27623c = f11;
            this.f27624d = f12;
            this.f27625e = f13;
        }

        @Override // l9.n.e
        public final void a(Matrix matrix, Path path) {
            Matrix matrix2 = this.f27630a;
            matrix.invert(matrix2);
            path.transform(matrix2);
            float f10 = this.f27624d;
            float f11 = this.f27625e;
            RectF rectF = f27621h;
            rectF.set(this.f27622b, this.f27623c, f10, f11);
            path.arcTo(rectF, this.f27626f, this.f27627g, false);
            path.transform(matrix);
        }
    }

    public static class d extends e {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f27628b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f27629c;

        @Override // l9.n.e
        public final void a(Matrix matrix, Path path) {
            Matrix matrix2 = this.f27630a;
            matrix.invert(matrix2);
            path.transform(matrix2);
            path.lineTo(this.f27628b, this.f27629c);
            path.transform(matrix);
        }
    }

    public static abstract class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Matrix f27630a = new Matrix();

        public abstract void a(Matrix matrix, Path path);
    }

    public static abstract class f {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final Matrix f27631b = new Matrix();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Matrix f27632a = new Matrix();

        public abstract void a(Matrix matrix, k9.a aVar, int i10, Canvas canvas);
    }

    public n() {
        d(0.0f, 0.0f, 270.0f, 0.0f);
    }

    public final void a(float f10) {
        float f11 = this.f27613e;
        if (f11 == f10) {
            return;
        }
        float f12 = ((f10 - f11) + 360.0f) % 360.0f;
        if (f12 > 180.0f) {
            return;
        }
        float f13 = this.f27611c;
        float f14 = this.f27612d;
        c cVar = new c(f13, f14, f13, f14);
        cVar.f27626f = this.f27613e;
        cVar.f27627g = f12;
        this.f27616h.add(new a(cVar));
        this.f27613e = f10;
    }

    public final void b(Matrix matrix, Path path) {
        ArrayList arrayList = this.f27615g;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            ((e) arrayList.get(i10)).a(matrix, path);
        }
    }

    public final void c(float f10, float f11) {
        d dVar = new d();
        dVar.f27628b = f10;
        dVar.f27629c = f11;
        this.f27615g.add(dVar);
        b bVar = new b(dVar, this.f27611c, this.f27612d);
        float fB = bVar.b() + 270.0f;
        float fB2 = bVar.b() + 270.0f;
        a(fB);
        this.f27616h.add(bVar);
        this.f27613e = fB2;
        this.f27611c = f10;
        this.f27612d = f11;
    }

    public final void d(float f10, float f11, float f12, float f13) {
        this.f27609a = f10;
        this.f27610b = f11;
        this.f27611c = f10;
        this.f27612d = f11;
        this.f27613e = f12;
        this.f27614f = (f12 + f13) % 360.0f;
        this.f27615g.clear();
        this.f27616h.clear();
    }
}
