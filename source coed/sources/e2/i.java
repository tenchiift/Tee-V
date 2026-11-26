package e2;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import k0.j;
import org.iq80.snappy.SnappyFramed;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class i extends e2.h {
    public static final PorterDuff.Mode j = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g f21970b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public PorterDuffColorFilter f21971c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ColorFilter f21972d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21973e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f21974f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float[] f21975g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Matrix f21976h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Rect f21977i;

    public static class a extends e {
    }

    public static class b extends e {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public k0.d f21978d;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public k0.d f21980f;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f21979e = 0.0f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public float f21981g = 1.0f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f21982h = 1.0f;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f21983i = 0.0f;
        public float j = 1.0f;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public float f21984k = 0.0f;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Paint.Cap f21985l = Paint.Cap.BUTT;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public Paint.Join f21986m = Paint.Join.MITER;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public float f21987n = 4.0f;

        @Override // e2.i.d
        public final boolean a() {
            return this.f21980f.b() || this.f21978d.b();
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0036  */
        /* JADX WARN: Code duplicated, block: B:7:0x001c  */
        @Override // e2.i.d
        public final boolean b(int[] iArr) {
            boolean z10;
            k0.d dVar = this.f21980f;
            boolean z11 = true;
            if (dVar.b()) {
                ColorStateList colorStateList = dVar.f26103b;
                int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
                if (colorForState != dVar.f26104c) {
                    dVar.f26104c = colorForState;
                    z10 = true;
                } else {
                    z10 = false;
                }
            } else {
                z10 = false;
            }
            k0.d dVar2 = this.f21978d;
            if (dVar2.b()) {
                ColorStateList colorStateList2 = dVar2.f26103b;
                int colorForState2 = colorStateList2.getColorForState(iArr, colorStateList2.getDefaultColor());
                if (colorForState2 != dVar2.f26104c) {
                    dVar2.f26104c = colorForState2;
                } else {
                    z11 = false;
                }
            } else {
                z11 = false;
            }
            return z10 | z11;
        }

        public float getFillAlpha() {
            return this.f21982h;
        }

        public int getFillColor() {
            return this.f21980f.f26104c;
        }

        public float getStrokeAlpha() {
            return this.f21981g;
        }

        public int getStrokeColor() {
            return this.f21978d.f26104c;
        }

        public float getStrokeWidth() {
            return this.f21979e;
        }

        public float getTrimPathEnd() {
            return this.j;
        }

        public float getTrimPathOffset() {
            return this.f21984k;
        }

        public float getTrimPathStart() {
            return this.f21983i;
        }

        public void setFillAlpha(float f10) {
            this.f21982h = f10;
        }

        public void setFillColor(int i10) {
            this.f21980f.f26104c = i10;
        }

        public void setStrokeAlpha(float f10) {
            this.f21981g = f10;
        }

        public void setStrokeColor(int i10) {
            this.f21978d.f26104c = i10;
        }

        public void setStrokeWidth(float f10) {
            this.f21979e = f10;
        }

        public void setTrimPathEnd(float f10) {
            this.j = f10;
        }

        public void setTrimPathOffset(float f10) {
            this.f21984k = f10;
        }

        public void setTrimPathStart(float f10) {
            this.f21983i = f10;
        }
    }

    public static class c extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Matrix f21988a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList<d> f21989b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f21990c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f21991d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public float f21992e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public float f21993f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public float f21994g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f21995h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f21996i;
        public final Matrix j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f21997k;

        public c() {
            this.f21988a = new Matrix();
            this.f21989b = new ArrayList<>();
            this.f21990c = 0.0f;
            this.f21991d = 0.0f;
            this.f21992e = 0.0f;
            this.f21993f = 1.0f;
            this.f21994g = 1.0f;
            this.f21995h = 0.0f;
            this.f21996i = 0.0f;
            this.j = new Matrix();
            this.f21997k = null;
        }

        public c(c cVar, v.a<String, Object> aVar) {
            e aVar2;
            this.f21988a = new Matrix();
            this.f21989b = new ArrayList<>();
            this.f21990c = 0.0f;
            this.f21991d = 0.0f;
            this.f21992e = 0.0f;
            this.f21993f = 1.0f;
            this.f21994g = 1.0f;
            this.f21995h = 0.0f;
            this.f21996i = 0.0f;
            Matrix matrix = new Matrix();
            this.j = matrix;
            this.f21997k = null;
            this.f21990c = cVar.f21990c;
            this.f21991d = cVar.f21991d;
            this.f21992e = cVar.f21992e;
            this.f21993f = cVar.f21993f;
            this.f21994g = cVar.f21994g;
            this.f21995h = cVar.f21995h;
            this.f21996i = cVar.f21996i;
            String str = cVar.f21997k;
            this.f21997k = str;
            if (str != null) {
                aVar.put(str, this);
            }
            matrix.set(cVar.j);
            ArrayList<d> arrayList = cVar.f21989b;
            for (int i10 = 0; i10 < arrayList.size(); i10++) {
                d dVar = arrayList.get(i10);
                if (dVar instanceof c) {
                    this.f21989b.add(new c((c) dVar, aVar));
                } else {
                    if (dVar instanceof b) {
                        b bVar = (b) dVar;
                        b bVar2 = new b(bVar);
                        bVar2.f21979e = 0.0f;
                        bVar2.f21981g = 1.0f;
                        bVar2.f21982h = 1.0f;
                        bVar2.f21983i = 0.0f;
                        bVar2.j = 1.0f;
                        bVar2.f21984k = 0.0f;
                        bVar2.f21985l = Paint.Cap.BUTT;
                        bVar2.f21986m = Paint.Join.MITER;
                        bVar2.f21987n = 4.0f;
                        bVar2.f21978d = bVar.f21978d;
                        bVar2.f21979e = bVar.f21979e;
                        bVar2.f21981g = bVar.f21981g;
                        bVar2.f21980f = bVar.f21980f;
                        bVar2.f22000c = bVar.f22000c;
                        bVar2.f21982h = bVar.f21982h;
                        bVar2.f21983i = bVar.f21983i;
                        bVar2.j = bVar.j;
                        bVar2.f21984k = bVar.f21984k;
                        bVar2.f21985l = bVar.f21985l;
                        bVar2.f21986m = bVar.f21986m;
                        bVar2.f21987n = bVar.f21987n;
                        aVar2 = bVar2;
                    } else {
                        if (!(dVar instanceof a)) {
                            throw new IllegalStateException("Unknown object in the tree!");
                        }
                        aVar2 = new a((a) dVar);
                    }
                    this.f21989b.add(aVar2);
                    String str2 = aVar2.f21999b;
                    if (str2 != null) {
                        aVar.put(str2, aVar2);
                    }
                }
            }
        }

        @Override // e2.i.d
        public final boolean a() {
            int i10 = 0;
            while (true) {
                ArrayList<d> arrayList = this.f21989b;
                if (i10 >= arrayList.size()) {
                    return false;
                }
                if (arrayList.get(i10).a()) {
                    return true;
                }
                i10++;
            }
        }

        @Override // e2.i.d
        public final boolean b(int[] iArr) {
            int i10 = 0;
            boolean zB = false;
            while (true) {
                ArrayList<d> arrayList = this.f21989b;
                if (i10 >= arrayList.size()) {
                    return zB;
                }
                zB |= arrayList.get(i10).b(iArr);
                i10++;
            }
        }

        public final void c() {
            Matrix matrix = this.j;
            matrix.reset();
            matrix.postTranslate(-this.f21991d, -this.f21992e);
            matrix.postScale(this.f21993f, this.f21994g);
            matrix.postRotate(this.f21990c, 0.0f, 0.0f);
            matrix.postTranslate(this.f21995h + this.f21991d, this.f21996i + this.f21992e);
        }

        public String getGroupName() {
            return this.f21997k;
        }

        public Matrix getLocalMatrix() {
            return this.j;
        }

        public float getPivotX() {
            return this.f21991d;
        }

        public float getPivotY() {
            return this.f21992e;
        }

        public float getRotation() {
            return this.f21990c;
        }

        public float getScaleX() {
            return this.f21993f;
        }

        public float getScaleY() {
            return this.f21994g;
        }

        public float getTranslateX() {
            return this.f21995h;
        }

        public float getTranslateY() {
            return this.f21996i;
        }

        public void setPivotX(float f10) {
            if (f10 != this.f21991d) {
                this.f21991d = f10;
                c();
            }
        }

        public void setPivotY(float f10) {
            if (f10 != this.f21992e) {
                this.f21992e = f10;
                c();
            }
        }

        public void setRotation(float f10) {
            if (f10 != this.f21990c) {
                this.f21990c = f10;
                c();
            }
        }

        public void setScaleX(float f10) {
            if (f10 != this.f21993f) {
                this.f21993f = f10;
                c();
            }
        }

        public void setScaleY(float f10) {
            if (f10 != this.f21994g) {
                this.f21994g = f10;
                c();
            }
        }

        public void setTranslateX(float f10) {
            if (f10 != this.f21995h) {
                this.f21995h = f10;
                c();
            }
        }

        public void setTranslateY(float f10) {
            if (f10 != this.f21996i) {
                this.f21996i = f10;
                c();
            }
        }
    }

    public static abstract class d {
        public boolean a() {
            return false;
        }

        public boolean b(int[] iArr) {
            return false;
        }
    }

    public static abstract class e extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public l0.d.a[] f21998a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f21999b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22000c;

        public e() {
            this.f21998a = null;
            this.f22000c = 0;
        }

        public e(e eVar) {
            this.f21998a = null;
            this.f22000c = 0;
            this.f21999b = eVar.f21999b;
            this.f21998a = l0.d.e(eVar.f21998a);
        }

        public l0.d.a[] getPathData() {
            return this.f21998a;
        }

        public String getPathName() {
            return this.f21999b;
        }

        public void setPathData(l0.d.a[] aVarArr) {
            if (!l0.d.a(this.f21998a, aVarArr)) {
                this.f21998a = l0.d.e(aVarArr);
                return;
            }
            l0.d.a[] aVarArr2 = this.f21998a;
            for (int i10 = 0; i10 < aVarArr.length; i10++) {
                aVarArr2[i10].f27041a = aVarArr[i10].f27041a;
                int i11 = 0;
                while (true) {
                    float[] fArr = aVarArr[i10].f27042b;
                    if (i11 < fArr.length) {
                        aVarArr2[i10].f27042b[i11] = fArr[i11];
                        i11++;
                    }
                }
            }
        }
    }

    public static class f {

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public static final Matrix f22001p = new Matrix();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Path f22002a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Path f22003b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Matrix f22004c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Paint f22005d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Paint f22006e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public PathMeasure f22007f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final c f22008g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public float f22009h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public float f22010i;
        public float j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public float f22011k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f22012l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public String f22013m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public Boolean f22014n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final v.a<String, Object> f22015o;

        public f() {
            this.f22004c = new Matrix();
            this.f22009h = 0.0f;
            this.f22010i = 0.0f;
            this.j = 0.0f;
            this.f22011k = 0.0f;
            this.f22012l = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f22013m = null;
            this.f22014n = null;
            this.f22015o = new v.a<>();
            this.f22008g = new c();
            this.f22002a = new Path();
            this.f22003b = new Path();
        }

        public f(f fVar) {
            this.f22004c = new Matrix();
            this.f22009h = 0.0f;
            this.f22010i = 0.0f;
            this.j = 0.0f;
            this.f22011k = 0.0f;
            this.f22012l = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            this.f22013m = null;
            this.f22014n = null;
            v.a<String, Object> aVar = new v.a<>();
            this.f22015o = aVar;
            this.f22008g = new c(fVar.f22008g, aVar);
            this.f22002a = new Path(fVar.f22002a);
            this.f22003b = new Path(fVar.f22003b);
            this.f22009h = fVar.f22009h;
            this.f22010i = fVar.f22010i;
            this.j = fVar.j;
            this.f22011k = fVar.f22011k;
            this.f22012l = fVar.f22012l;
            this.f22013m = fVar.f22013m;
            String str = fVar.f22013m;
            if (str != null) {
                aVar.put(str, this);
            }
            this.f22014n = fVar.f22014n;
        }

        public final void a(c cVar, Matrix matrix, Canvas canvas, int i10, int i11) {
            int i12;
            float f10;
            int i13;
            float f11;
            Matrix matrix2 = cVar.f21988a;
            ArrayList<d> arrayList = cVar.f21989b;
            matrix2.set(matrix);
            Matrix matrix3 = cVar.f21988a;
            matrix3.preConcat(cVar.j);
            canvas.save();
            char c10 = 0;
            int i14 = 0;
            while (i14 < arrayList.size()) {
                d dVar = arrayList.get(i14);
                if (dVar instanceof c) {
                    a((c) dVar, matrix3, canvas, i10, i11);
                } else {
                    if (dVar instanceof e) {
                        e eVar = (e) dVar;
                        float f12 = i10 / this.j;
                        float f13 = i11 / this.f22011k;
                        float fMin = Math.min(f12, f13);
                        Matrix matrix4 = this.f22004c;
                        matrix4.set(matrix3);
                        matrix4.postScale(f12, f13);
                        float[] fArr = {0.0f, 1.0f, 1.0f, 0.0f};
                        matrix3.mapVectors(fArr);
                        float fHypot = (float) Math.hypot(fArr[c10], fArr[1]);
                        i12 = i14;
                        float fHypot2 = (float) Math.hypot(fArr[2], fArr[3]);
                        float f14 = (fArr[0] * fArr[3]) - (fArr[1] * fArr[2]);
                        float fMax = Math.max(fHypot, fHypot2);
                        float fAbs = fMax > 0.0f ? Math.abs(f14) / fMax : 0.0f;
                        if (fAbs != 0.0f) {
                            Path path = this.f22002a;
                            path.reset();
                            l0.d.a[] aVarArr = eVar.f21998a;
                            if (aVarArr != null) {
                                l0.d.a.b(aVarArr, path);
                            }
                            Path path2 = this.f22003b;
                            path2.reset();
                            if (eVar instanceof a) {
                                path2.setFillType(eVar.f22000c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                                path2.addPath(path, matrix4);
                                canvas.clipPath(path2);
                            } else {
                                b bVar = (b) eVar;
                                float f15 = bVar.f21983i;
                                if (f15 != 0.0f || bVar.j != 1.0f) {
                                    float f16 = bVar.f21984k;
                                    float f17 = (f15 + f16) % 1.0f;
                                    float f18 = (bVar.j + f16) % 1.0f;
                                    if (this.f22007f == null) {
                                        this.f22007f = new PathMeasure();
                                    }
                                    this.f22007f.setPath(path, false);
                                    float length = this.f22007f.getLength();
                                    float f19 = f17 * length;
                                    float f20 = f18 * length;
                                    path.reset();
                                    if (f19 > f20) {
                                        this.f22007f.getSegment(f19, length, path, true);
                                        f10 = 0.0f;
                                        this.f22007f.getSegment(0.0f, f20, path, true);
                                    } else {
                                        f10 = 0.0f;
                                        this.f22007f.getSegment(f19, f20, path, true);
                                    }
                                    path.rLineTo(f10, f10);
                                }
                                path2.addPath(path, matrix4);
                                k0.d dVar2 = bVar.f21980f;
                                if (dVar2.f26102a == null && dVar2.f26104c == 0) {
                                    i13 = 16777215;
                                    f11 = 255.0f;
                                } else {
                                    if (this.f22006e == null) {
                                        i13 = 16777215;
                                        Paint paint = new Paint(1);
                                        this.f22006e = paint;
                                        paint.setStyle(Paint.Style.FILL);
                                    } else {
                                        i13 = 16777215;
                                    }
                                    Paint paint2 = this.f22006e;
                                    Shader shader = dVar2.f26102a;
                                    if (shader != null) {
                                        shader.setLocalMatrix(matrix4);
                                        paint2.setShader(shader);
                                        paint2.setAlpha(Math.round(bVar.f21982h * 255.0f));
                                        f11 = 255.0f;
                                    } else {
                                        paint2.setShader(null);
                                        paint2.setAlpha(SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                        int i15 = dVar2.f26104c;
                                        float f21 = bVar.f21982h;
                                        PorterDuff.Mode mode = i.j;
                                        f11 = 255.0f;
                                        paint2.setColor((i15 & i13) | (((int) (Color.alpha(i15) * f21)) << 24));
                                    }
                                    paint2.setColorFilter(null);
                                    path2.setFillType(bVar.f22000c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                                    canvas.drawPath(path2, paint2);
                                }
                                k0.d dVar3 = bVar.f21978d;
                                if (dVar3.f26102a != null || dVar3.f26104c != 0) {
                                    if (this.f22005d == null) {
                                        Paint paint3 = new Paint(1);
                                        this.f22005d = paint3;
                                        paint3.setStyle(Paint.Style.STROKE);
                                    }
                                    Paint paint4 = this.f22005d;
                                    Paint.Join join = bVar.f21986m;
                                    if (join != null) {
                                        paint4.setStrokeJoin(join);
                                    }
                                    Paint.Cap cap = bVar.f21985l;
                                    if (cap != null) {
                                        paint4.setStrokeCap(cap);
                                    }
                                    paint4.setStrokeMiter(bVar.f21987n);
                                    Shader shader2 = dVar3.f26102a;
                                    if (shader2 != null) {
                                        shader2.setLocalMatrix(matrix4);
                                        paint4.setShader(shader2);
                                        paint4.setAlpha(Math.round(bVar.f21981g * f11));
                                    } else {
                                        paint4.setShader(null);
                                        paint4.setAlpha(SnappyFramed.STREAM_IDENTIFIER_FLAG);
                                        int i16 = dVar3.f26104c;
                                        float f22 = bVar.f21981g;
                                        PorterDuff.Mode mode2 = i.j;
                                        paint4.setColor((i16 & i13) | (((int) (Color.alpha(i16) * f22)) << 24));
                                    }
                                    paint4.setColorFilter(null);
                                    paint4.setStrokeWidth(bVar.f21979e * fMin * fAbs);
                                    canvas.drawPath(path2, paint4);
                                }
                            }
                        }
                    }
                    i14 = i12 + 1;
                    c10 = 0;
                }
                i12 = i14;
                i14 = i12 + 1;
                c10 = 0;
            }
            canvas.restore();
        }

        public float getAlpha() {
            return getRootAlpha() / 255.0f;
        }

        public int getRootAlpha() {
            return this.f22012l;
        }

        public void setAlpha(float f10) {
            setRootAlpha((int) (f10 * 255.0f));
        }

        public void setRootAlpha(int i10) {
            this.f22012l = i10;
        }
    }

    public static class g extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f22016a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public f f22017b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ColorStateList f22018c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public PorterDuff.Mode f22019d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f22020e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public Bitmap f22021f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ColorStateList f22022g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public PorterDuff.Mode f22023h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f22024i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f22025k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Paint f22026l;

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return this.f22016a;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            return new i(this);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            return new i(this);
        }
    }

    public static class h extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Drawable.ConstantState f22027a;

        public h(Drawable.ConstantState constantState) {
            this.f22027a = constantState;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final boolean canApplyTheme() {
            return this.f22027a.canApplyTheme();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return this.f22027a.getChangingConfigurations();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable() {
            i iVar = new i();
            iVar.f21969a = (VectorDrawable) this.f22027a.newDrawable();
            return iVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources) {
            i iVar = new i();
            iVar.f21969a = (VectorDrawable) this.f22027a.newDrawable(resources);
            return iVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public final Drawable newDrawable(Resources resources, Resources.Theme theme) {
            i iVar = new i();
            iVar.f21969a = (VectorDrawable) this.f22027a.newDrawable(resources, theme);
            return iVar;
        }
    }

    public i() {
        this.f21974f = true;
        this.f21975g = new float[9];
        this.f21976h = new Matrix();
        this.f21977i = new Rect();
        g gVar = new g();
        gVar.f22018c = null;
        gVar.f22019d = j;
        gVar.f22017b = new f();
        this.f21970b = gVar;
    }

    public i(g gVar) {
        this.f21974f = true;
        this.f21975g = new float[9];
        this.f21976h = new Matrix();
        this.f21977i = new Rect();
        this.f21970b = gVar;
        this.f21971c = a(gVar.f22018c, gVar.f22019d);
    }

    public final PorterDuffColorFilter a(ColorStateList colorStateList, PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean canApplyTheme() {
        Drawable drawable = this.f21969a;
        if (drawable == null) {
            return false;
        }
        drawable.canApplyTheme();
        return false;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Paint paint;
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.draw(canvas);
            return;
        }
        Rect rect = this.f21977i;
        copyBounds(rect);
        if (rect.width() <= 0 || rect.height() <= 0) {
            return;
        }
        ColorFilter colorFilter = this.f21972d;
        if (colorFilter == null) {
            colorFilter = this.f21971c;
        }
        Matrix matrix = this.f21976h;
        canvas.getMatrix(matrix);
        float[] fArr = this.f21975g;
        matrix.getValues(fArr);
        float fAbs = Math.abs(fArr[0]);
        float fAbs2 = Math.abs(fArr[4]);
        float fAbs3 = Math.abs(fArr[1]);
        float fAbs4 = Math.abs(fArr[3]);
        if (fAbs3 != 0.0f || fAbs4 != 0.0f) {
            fAbs = 1.0f;
            fAbs2 = 1.0f;
        }
        int iWidth = (int) (rect.width() * fAbs);
        int iHeight = (int) (rect.height() * fAbs2);
        int iMin = Math.min(2048, iWidth);
        int iMin2 = Math.min(2048, iHeight);
        if (iMin <= 0 || iMin2 <= 0) {
            return;
        }
        int iSave = canvas.save();
        canvas.translate(rect.left, rect.top);
        if (isAutoMirrored() && m0.a.b(this) == 1) {
            canvas.translate(rect.width(), 0.0f);
            canvas.scale(-1.0f, 1.0f);
        }
        rect.offsetTo(0, 0);
        g gVar = this.f21970b;
        Bitmap bitmap = gVar.f22021f;
        if (bitmap == null || iMin != bitmap.getWidth() || iMin2 != gVar.f22021f.getHeight()) {
            gVar.f22021f = Bitmap.createBitmap(iMin, iMin2, Bitmap.Config.ARGB_8888);
            gVar.f22025k = true;
        }
        if (this.f21974f) {
            g gVar2 = this.f21970b;
            if (gVar2.f22025k || gVar2.f22022g != gVar2.f22018c || gVar2.f22023h != gVar2.f22019d || gVar2.j != gVar2.f22020e || gVar2.f22024i != gVar2.f22017b.getRootAlpha()) {
                g gVar3 = this.f21970b;
                gVar3.f22021f.eraseColor(0);
                Canvas canvas2 = new Canvas(gVar3.f22021f);
                f fVar = gVar3.f22017b;
                fVar.a(fVar.f22008g, f.f22001p, canvas2, iMin, iMin2);
                g gVar4 = this.f21970b;
                gVar4.f22022g = gVar4.f22018c;
                gVar4.f22023h = gVar4.f22019d;
                gVar4.f22024i = gVar4.f22017b.getRootAlpha();
                gVar4.j = gVar4.f22020e;
                gVar4.f22025k = false;
            }
        } else {
            g gVar5 = this.f21970b;
            gVar5.f22021f.eraseColor(0);
            Canvas canvas3 = new Canvas(gVar5.f22021f);
            f fVar2 = gVar5.f22017b;
            fVar2.a(fVar2.f22008g, f.f22001p, canvas3, iMin, iMin2);
        }
        g gVar6 = this.f21970b;
        if (gVar6.f22017b.getRootAlpha() >= 255 && colorFilter == null) {
            paint = null;
        } else {
            if (gVar6.f22026l == null) {
                Paint paint2 = new Paint();
                gVar6.f22026l = paint2;
                paint2.setFilterBitmap(true);
            }
            gVar6.f22026l.setAlpha(gVar6.f22017b.getRootAlpha());
            gVar6.f22026l.setColorFilter(colorFilter);
            paint = gVar6.f22026l;
        }
        canvas.drawBitmap(gVar6.f22021f, (Rect) null, rect, paint);
        canvas.restoreToCount(iSave);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getAlpha() : this.f21970b.f22017b.getRootAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getChangingConfigurations() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getChangingConfigurations() : super.getChangingConfigurations() | this.f21970b.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getColorFilter() : this.f21972d;
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        if (this.f21969a != null && Build.VERSION.SDK_INT >= 24) {
            return new h(this.f21969a.getConstantState());
        }
        this.f21970b.f22016a = getChangingConfigurations();
        return this.f21970b;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getIntrinsicHeight() : (int) this.f21970b.f22017b.f22010i;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.getIntrinsicWidth() : (int) this.f21970b.f22017b.f22009h;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.getOpacity();
        }
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet) throws XmlPullParserException, IOException {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.inflate(resources, xmlPullParser, attributeSet);
        } else {
            inflate(resources, xmlPullParser, attributeSet, null);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        Paint.Cap cap;
        Paint.Join join;
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.inflate(resources, xmlPullParser, attributeSet, theme);
            return;
        }
        g gVar = this.f21970b;
        gVar.f22017b = new f();
        TypedArray typedArrayE = j.e(resources, theme, attributeSet, e2.a.f21941a);
        g gVar2 = this.f21970b;
        f fVar = gVar2.f22017b;
        int i10 = !j.d(xmlPullParser, "tintMode") ? -1 : typedArrayE.getInt(6, -1);
        PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
        if (i10 == 3) {
            mode = PorterDuff.Mode.SRC_OVER;
        } else if (i10 != 5) {
            if (i10 != 9) {
                switch (i10) {
                    case 14:
                        mode = PorterDuff.Mode.MULTIPLY;
                        break;
                    case 15:
                        mode = PorterDuff.Mode.SCREEN;
                        break;
                    case 16:
                        mode = PorterDuff.Mode.ADD;
                        break;
                }
            } else {
                mode = PorterDuff.Mode.SRC_ATOP;
            }
        }
        gVar2.f22019d = mode;
        ColorStateList colorStateListA = null;
        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "tint") != null) {
            TypedValue typedValue = new TypedValue();
            typedArrayE.getValue(1, typedValue);
            int i11 = typedValue.type;
            if (i11 == 2) {
                throw new UnsupportedOperationException("Failed to resolve attribute at index 1: " + typedValue);
            }
            if (i11 < 28 || i11 > 31) {
                Resources resources2 = typedArrayE.getResources();
                int resourceId = typedArrayE.getResourceId(1, 0);
                ThreadLocal<TypedValue> threadLocal = k0.c.f26101a;
                try {
                    colorStateListA = k0.c.a(resources2, resources2.getXml(resourceId), theme);
                } catch (Exception e10) {
                    Log.e("CSLCompat", "Failed to inflate ColorStateList.", e10);
                }
            } else {
                colorStateListA = ColorStateList.valueOf(typedValue.data);
            }
        }
        ColorStateList colorStateList = colorStateListA;
        if (colorStateList != null) {
            gVar2.f22018c = colorStateList;
        }
        boolean z10 = gVar2.f22020e;
        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "autoMirrored") != null) {
            z10 = typedArrayE.getBoolean(5, z10);
        }
        gVar2.f22020e = z10;
        float f10 = fVar.j;
        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "viewportWidth") != null) {
            f10 = typedArrayE.getFloat(7, f10);
        }
        fVar.j = f10;
        float f11 = fVar.f22011k;
        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "viewportHeight") != null) {
            f11 = typedArrayE.getFloat(8, f11);
        }
        fVar.f22011k = f11;
        if (fVar.j <= 0.0f) {
            throw new XmlPullParserException(typedArrayE.getPositionDescription() + "<vector> tag requires viewportWidth > 0");
        }
        if (f11 <= 0.0f) {
            throw new XmlPullParserException(typedArrayE.getPositionDescription() + "<vector> tag requires viewportHeight > 0");
        }
        fVar.f22009h = typedArrayE.getDimension(3, fVar.f22009h);
        float dimension = typedArrayE.getDimension(2, fVar.f22010i);
        fVar.f22010i = dimension;
        if (fVar.f22009h <= 0.0f) {
            throw new XmlPullParserException(typedArrayE.getPositionDescription() + "<vector> tag requires width > 0");
        }
        if (dimension <= 0.0f) {
            throw new XmlPullParserException(typedArrayE.getPositionDescription() + "<vector> tag requires height > 0");
        }
        float alpha = fVar.getAlpha();
        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "alpha") != null) {
            alpha = typedArrayE.getFloat(4, alpha);
        }
        fVar.setAlpha(alpha);
        String string = typedArrayE.getString(0);
        if (string != null) {
            fVar.f22013m = string;
            fVar.f22015o.put(string, fVar);
        }
        typedArrayE.recycle();
        gVar.f22016a = getChangingConfigurations();
        gVar.f22025k = true;
        g gVar3 = this.f21970b;
        f fVar2 = gVar3.f22017b;
        ArrayDeque arrayDeque = new ArrayDeque();
        c cVar = fVar2.f22008g;
        v.a<String, Object> aVar = fVar2.f22015o;
        arrayDeque.push(cVar);
        int eventType = xmlPullParser.getEventType();
        int depth = xmlPullParser.getDepth() + 1;
        boolean z11 = true;
        for (int i12 = 1; eventType != i12 && (xmlPullParser.getDepth() >= depth || eventType != 3); i12 = 1) {
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                c cVar2 = (c) arrayDeque.peek();
                if ("path".equals(name)) {
                    b bVar = new b();
                    TypedArray typedArrayE2 = j.e(resources, theme, attributeSet, e2.a.f21943c);
                    if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "pathData") != null) {
                        String string2 = typedArrayE2.getString(0);
                        if (string2 != null) {
                            bVar.f21999b = string2;
                        }
                        String string3 = typedArrayE2.getString(2);
                        if (string3 != null) {
                            bVar.f21998a = l0.d.c(string3);
                        }
                        bVar.f21980f = j.b(typedArrayE2, xmlPullParser, theme, "fillColor", 1);
                        float f12 = bVar.f21982h;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "fillAlpha") != null) {
                            f12 = typedArrayE2.getFloat(12, f12);
                        }
                        bVar.f21982h = f12;
                        int i13 = xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "strokeLineCap") != null ? typedArrayE2.getInt(8, -1) : -1;
                        Paint.Cap cap2 = bVar.f21985l;
                        if (i13 == 0) {
                            cap = Paint.Cap.BUTT;
                        } else if (i13 != 1) {
                            cap = i13 != 2 ? cap2 : Paint.Cap.SQUARE;
                        } else {
                            cap = Paint.Cap.ROUND;
                        }
                        bVar.f21985l = cap;
                        int i14 = xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "strokeLineJoin") != null ? typedArrayE2.getInt(9, -1) : -1;
                        Paint.Join join2 = bVar.f21986m;
                        if (i14 == 0) {
                            join = Paint.Join.MITER;
                        } else if (i14 != 1) {
                            join = i14 != 2 ? join2 : Paint.Join.BEVEL;
                        } else {
                            join = Paint.Join.ROUND;
                        }
                        bVar.f21986m = join;
                        float f13 = bVar.f21987n;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "strokeMiterLimit") != null) {
                            f13 = typedArrayE2.getFloat(10, f13);
                        }
                        bVar.f21987n = f13;
                        bVar.f21978d = j.b(typedArrayE2, xmlPullParser, theme, "strokeColor", 3);
                        float f14 = bVar.f21981g;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "strokeAlpha") != null) {
                            f14 = typedArrayE2.getFloat(11, f14);
                        }
                        bVar.f21981g = f14;
                        float f15 = bVar.f21979e;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "strokeWidth") != null) {
                            f15 = typedArrayE2.getFloat(4, f15);
                        }
                        bVar.f21979e = f15;
                        float f16 = bVar.j;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "trimPathEnd") != null) {
                            f16 = typedArrayE2.getFloat(6, f16);
                        }
                        bVar.j = f16;
                        float f17 = bVar.f21984k;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "trimPathOffset") != null) {
                            f17 = typedArrayE2.getFloat(7, f17);
                        }
                        bVar.f21984k = f17;
                        float f18 = bVar.f21983i;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "trimPathStart") != null) {
                            f18 = typedArrayE2.getFloat(5, f18);
                        }
                        bVar.f21983i = f18;
                        int i15 = bVar.f22000c;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "fillType") != null) {
                            i15 = typedArrayE2.getInt(13, i15);
                        }
                        bVar.f22000c = i15;
                    }
                    typedArrayE2.recycle();
                    cVar2.f21989b.add(bVar);
                    if (bVar.getPathName() != null) {
                        aVar.put(bVar.getPathName(), bVar);
                    }
                    gVar3.f22016a = gVar3.f22016a;
                    z11 = false;
                } else {
                    depth = depth;
                    if ("clip-path".equals(name)) {
                        a aVar2 = new a();
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "pathData") != null) {
                            TypedArray typedArrayE3 = j.e(resources, theme, attributeSet, e2.a.f21944d);
                            String string4 = typedArrayE3.getString(0);
                            if (string4 != null) {
                                aVar2.f21999b = string4;
                            }
                            String string5 = typedArrayE3.getString(1);
                            if (string5 != null) {
                                aVar2.f21998a = l0.d.c(string5);
                            }
                            aVar2.f22000c = !j.d(xmlPullParser, "fillType") ? 0 : typedArrayE3.getInt(2, 0);
                            typedArrayE3.recycle();
                        }
                        cVar2.f21989b.add(aVar2);
                        if (aVar2.getPathName() != null) {
                            aVar.put(aVar2.getPathName(), aVar2);
                        }
                        gVar3.f22016a = gVar3.f22016a;
                    } else if ("group".equals(name)) {
                        c cVar3 = new c();
                        TypedArray typedArrayE4 = j.e(resources, theme, attributeSet, e2.a.f21942b);
                        float f19 = cVar3.f21990c;
                        if (j.d(xmlPullParser, "rotation")) {
                            f19 = typedArrayE4.getFloat(5, f19);
                        }
                        cVar3.f21990c = f19;
                        cVar3.f21991d = typedArrayE4.getFloat(1, cVar3.f21991d);
                        cVar3.f21992e = typedArrayE4.getFloat(2, cVar3.f21992e);
                        float f20 = cVar3.f21993f;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "scaleX") != null) {
                            f20 = typedArrayE4.getFloat(3, f20);
                        }
                        cVar3.f21993f = f20;
                        float f21 = cVar3.f21994g;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "scaleY") != null) {
                            f21 = typedArrayE4.getFloat(4, f21);
                        }
                        cVar3.f21994g = f21;
                        float f22 = cVar3.f21995h;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "translateX") != null) {
                            f22 = typedArrayE4.getFloat(6, f22);
                        }
                        cVar3.f21995h = f22;
                        float f23 = cVar3.f21996i;
                        if (xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res/android", "translateY") != null) {
                            f23 = typedArrayE4.getFloat(7, f23);
                        }
                        cVar3.f21996i = f23;
                        String string6 = typedArrayE4.getString(0);
                        if (string6 != null) {
                            cVar3.f21997k = string6;
                        }
                        cVar3.c();
                        typedArrayE4.recycle();
                        cVar2.f21989b.add(cVar3);
                        arrayDeque.push(cVar3);
                        if (cVar3.getGroupName() != null) {
                            aVar.put(cVar3.getGroupName(), cVar3);
                        }
                        gVar3.f22016a = gVar3.f22016a;
                    }
                }
            } else {
                depth = depth;
                if (eventType == 3 && "group".equals(xmlPullParser.getName())) {
                    arrayDeque.pop();
                }
            }
            eventType = xmlPullParser.next();
            depth = depth;
        }
        if (z11) {
            throw new XmlPullParserException("no path defined");
        }
        this.f21971c = a(gVar.f22018c, gVar.f22019d);
    }

    @Override // android.graphics.drawable.Drawable
    public final void invalidateSelf() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.invalidateSelf();
        } else {
            super.invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isAutoMirrored() {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.isAutoMirrored() : this.f21970b.f22020e;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.isStateful();
        }
        if (super.isStateful()) {
            return true;
        }
        g gVar = this.f21970b;
        if (gVar == null) {
            return false;
        }
        f fVar = gVar.f22017b;
        if (fVar.f22014n == null) {
            fVar.f22014n = Boolean.valueOf(fVar.f22008g.a());
        }
        if (fVar.f22014n.booleanValue()) {
            return true;
        }
        ColorStateList colorStateList = this.f21970b.f22018c;
        return colorStateList != null && colorStateList.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable mutate() {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.mutate();
            return this;
        }
        if (!this.f21973e && super.mutate() == this) {
            g gVar = this.f21970b;
            g gVar2 = new g();
            gVar2.f22018c = null;
            gVar2.f22019d = j;
            if (gVar != null) {
                gVar2.f22016a = gVar.f22016a;
                f fVar = new f(gVar.f22017b);
                gVar2.f22017b = fVar;
                if (gVar.f22017b.f22006e != null) {
                    fVar.f22006e = new Paint(gVar.f22017b.f22006e);
                }
                if (gVar.f22017b.f22005d != null) {
                    gVar2.f22017b.f22005d = new Paint(gVar.f22017b.f22005d);
                }
                gVar2.f22018c = gVar.f22018c;
                gVar2.f22019d = gVar.f22019d;
                gVar2.f22020e = gVar.f22020e;
            }
            this.f21970b = gVar2;
            this.f21973e = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        boolean z10;
        PorterDuff.Mode mode;
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            return drawable.setState(iArr);
        }
        g gVar = this.f21970b;
        ColorStateList colorStateList = gVar.f22018c;
        if (colorStateList == null || (mode = gVar.f22019d) == null) {
            z10 = false;
        } else {
            this.f21971c = a(colorStateList, mode);
            invalidateSelf();
            z10 = true;
        }
        f fVar = gVar.f22017b;
        if (fVar.f22014n == null) {
            fVar.f22014n = Boolean.valueOf(fVar.f22008g.a());
        }
        if (fVar.f22014n.booleanValue()) {
            boolean zB = gVar.f22017b.f22008g.b(iArr);
            gVar.f22025k |= zB;
            if (zB) {
                invalidateSelf();
                return true;
            }
        }
        return z10;
    }

    @Override // android.graphics.drawable.Drawable
    public final void scheduleSelf(Runnable runnable, long j10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.scheduleSelf(runnable, j10);
        } else {
            super.scheduleSelf(runnable, j10);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setAlpha(i10);
        } else if (this.f21970b.f22017b.getRootAlpha() != i10) {
            this.f21970b.f22017b.setRootAlpha(i10);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAutoMirrored(boolean z10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setAutoMirrored(z10);
        } else {
            this.f21970b.f22020e = z10;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setColorFilter(colorFilter);
        } else {
            this.f21972d = colorFilter;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTint(int i10) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            m0.a.d(drawable, i10);
        } else {
            setTintList(ColorStateList.valueOf(i10));
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setTintList(colorStateList);
            return;
        }
        g gVar = this.f21970b;
        if (gVar.f22018c != colorStateList) {
            gVar.f22018c = colorStateList;
            this.f21971c = a(colorStateList, gVar.f22019d);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.setTintMode(mode);
            return;
        }
        g gVar = this.f21970b;
        if (gVar.f22019d != mode) {
            gVar.f22019d = mode;
            this.f21971c = a(gVar.f22018c, mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z10, boolean z11) {
        Drawable drawable = this.f21969a;
        return drawable != null ? drawable.setVisible(z10, z11) : super.setVisible(z10, z11);
    }

    @Override // android.graphics.drawable.Drawable
    public final void unscheduleSelf(Runnable runnable) {
        Drawable drawable = this.f21969a;
        if (drawable != null) {
            drawable.unscheduleSelf(runnable);
        } else {
            super.unscheduleSelf(runnable);
        }
    }
}
