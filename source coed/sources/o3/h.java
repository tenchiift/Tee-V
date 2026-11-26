package o3;

import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.DashPathEffect;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.util.Base64;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import java.util.Set;
import java.util.Stack;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static HashSet<String> f29523g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Canvas f29524a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o3.g f29525b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public g f29526c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Stack<g> f29527d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Stack<o3.g.i0> f29528e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Stack<Matrix> f29529f;

    public class a implements o3.g.w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f29530a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f29531b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f29532c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public b f29533d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f29534e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f29535f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f29536g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f29537h;

        public a(h hVar, o3.g.v vVar) {
            ArrayList arrayList = new ArrayList();
            this.f29530a = arrayList;
            this.f29533d = null;
            this.f29534e = false;
            this.f29535f = true;
            this.f29536g = -1;
            if (vVar == null) {
                return;
            }
            vVar.h(this);
            if (this.f29537h) {
                this.f29533d.b((b) arrayList.get(this.f29536g));
                arrayList.set(this.f29536g, this.f29533d);
                this.f29537h = false;
            }
            b bVar = this.f29533d;
            if (bVar != null) {
                arrayList.add(bVar);
            }
        }

        @Override // o3.g.w
        public final void a(float f10, float f11, float f12, float f13) {
            this.f29533d.a(f10, f11);
            this.f29530a.add(this.f29533d);
            this.f29533d = new b(f12, f13, f12 - f10, f13 - f11);
            this.f29537h = false;
        }

        @Override // o3.g.w
        public final void b(float f10, float f11) {
            boolean z10 = this.f29537h;
            ArrayList arrayList = this.f29530a;
            if (z10) {
                this.f29533d.b((b) arrayList.get(this.f29536g));
                arrayList.set(this.f29536g, this.f29533d);
                this.f29537h = false;
            }
            b bVar = this.f29533d;
            if (bVar != null) {
                arrayList.add(bVar);
            }
            this.f29531b = f10;
            this.f29532c = f11;
            this.f29533d = new b(f10, f11, 0.0f, 0.0f);
            this.f29536g = arrayList.size();
        }

        @Override // o3.g.w
        public final void c(float f10, float f11, float f12, float f13, float f14, float f15) {
            if (this.f29535f || this.f29534e) {
                this.f29533d.a(f10, f11);
                this.f29530a.add(this.f29533d);
                this.f29534e = false;
            }
            this.f29533d = new b(f14, f15, f14 - f12, f15 - f13);
            this.f29537h = false;
        }

        @Override // o3.g.w
        public final void close() {
            this.f29530a.add(this.f29533d);
            e(this.f29531b, this.f29532c);
            this.f29537h = true;
        }

        @Override // o3.g.w
        public final void d(float f10, float f11, float f12, boolean z10, boolean z11, float f13, float f14) {
            this.f29534e = true;
            this.f29535f = false;
            b bVar = this.f29533d;
            h.a(bVar.f29538a, bVar.f29539b, f10, f11, f12, z10, z11, f13, f14, this);
            this.f29535f = true;
            this.f29537h = false;
        }

        @Override // o3.g.w
        public final void e(float f10, float f11) {
            this.f29533d.a(f10, f11);
            this.f29530a.add(this.f29533d);
            b bVar = this.f29533d;
            this.f29533d = new b(f10, f11, f10 - bVar.f29538a, f11 - bVar.f29539b);
            this.f29537h = false;
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final float f29538a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f29539b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f29540c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public float f29541d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f29542e = false;

        public b(float f10, float f11, float f12, float f13) {
            this.f29540c = 0.0f;
            this.f29541d = 0.0f;
            this.f29538a = f10;
            this.f29539b = f11;
            double dSqrt = Math.sqrt((f13 * f13) + (f12 * f12));
            if (dSqrt != 0.0d) {
                this.f29540c = (float) (((double) f12) / dSqrt);
                this.f29541d = (float) (((double) f13) / dSqrt);
            }
        }

        public final void a(float f10, float f11) {
            float f12 = f10 - this.f29538a;
            float f13 = f11 - this.f29539b;
            double dSqrt = Math.sqrt((f13 * f13) + (f12 * f12));
            if (dSqrt != 0.0d) {
                f12 = (float) (((double) f12) / dSqrt);
                f13 = (float) (((double) f13) / dSqrt);
            }
            float f14 = this.f29540c;
            if (f12 != (-f14) || f13 != (-this.f29541d)) {
                this.f29540c = f14 + f12;
                this.f29541d += f13;
            } else {
                this.f29542e = true;
                this.f29540c = -f13;
                this.f29541d = f12;
            }
        }

        public final void b(b bVar) {
            float f10 = bVar.f29540c;
            float f11 = this.f29540c;
            if (f10 == (-f11)) {
                float f12 = bVar.f29541d;
                if (f12 == (-this.f29541d)) {
                    this.f29542e = true;
                    this.f29540c = -f12;
                    this.f29541d = bVar.f29540c;
                    return;
                }
            }
            this.f29540c = f11 + f10;
            this.f29541d += bVar.f29541d;
        }

        public final String toString() {
            return "(" + this.f29538a + "," + this.f29539b + " " + this.f29540c + "," + this.f29541d + ")";
        }
    }

    public class c implements o3.g.w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Path f29543a = new Path();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f29544b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public float f29545c;

        public c(o3.g.v vVar) {
            if (vVar == null) {
                return;
            }
            vVar.h(this);
        }

        @Override // o3.g.w
        public final void a(float f10, float f11, float f12, float f13) {
            this.f29543a.quadTo(f10, f11, f12, f13);
            this.f29544b = f12;
            this.f29545c = f13;
        }

        @Override // o3.g.w
        public final void b(float f10, float f11) {
            this.f29543a.moveTo(f10, f11);
            this.f29544b = f10;
            this.f29545c = f11;
        }

        @Override // o3.g.w
        public final void c(float f10, float f11, float f12, float f13, float f14, float f15) {
            this.f29543a.cubicTo(f10, f11, f12, f13, f14, f15);
            this.f29544b = f14;
            this.f29545c = f15;
        }

        @Override // o3.g.w
        public final void close() {
            this.f29543a.close();
        }

        @Override // o3.g.w
        public final void d(float f10, float f11, float f12, boolean z10, boolean z11, float f13, float f14) {
            h.a(this.f29544b, this.f29545c, f10, f11, f12, z10, z11, f13, f14, this);
            this.f29544b = f13;
            this.f29545c = f14;
        }

        @Override // o3.g.w
        public final void e(float f10, float f11) {
            this.f29543a.lineTo(f10, f11);
            this.f29544b = f10;
            this.f29545c = f11;
        }
    }

    public class d extends e {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Path f29546d;

        public d(Path path, float f10) {
            super(f10, 0.0f);
            this.f29546d = path;
        }

        @Override // o3.h.e, o3.h.i
        public final void b(String str) {
            h hVar = h.this;
            if (hVar.W()) {
                g gVar = hVar.f29526c;
                if (gVar.f29556b) {
                    hVar.f29524a.drawTextOnPath(str, this.f29546d, this.f29548a, this.f29549b, gVar.f29558d);
                }
                g gVar2 = hVar.f29526c;
                if (gVar2.f29557c) {
                    hVar.f29524a.drawTextOnPath(str, this.f29546d, this.f29548a, this.f29549b, gVar2.f29559e);
                }
            }
            this.f29548a = hVar.f29526c.f29558d.measureText(str) + this.f29548a;
        }
    }

    public class e extends i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f29548a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f29549b;

        public e(float f10, float f11) {
            this.f29548a = f10;
            this.f29549b = f11;
        }

        @Override // o3.h.i
        public void b(String str) {
            h hVar = h.this;
            if (hVar.W()) {
                g gVar = hVar.f29526c;
                if (gVar.f29556b) {
                    hVar.f29524a.drawText(str, this.f29548a, this.f29549b, gVar.f29558d);
                }
                g gVar2 = hVar.f29526c;
                if (gVar2.f29557c) {
                    hVar.f29524a.drawText(str, this.f29548a, this.f29549b, gVar2.f29559e);
                }
            }
            this.f29548a = hVar.f29526c.f29558d.measureText(str) + this.f29548a;
        }
    }

    public class f extends i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f29551a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f29552b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Path f29553c;

        public f(float f10, float f11, Path path) {
            this.f29551a = f10;
            this.f29552b = f11;
            this.f29553c = path;
        }

        @Override // o3.h.i
        public final boolean a(o3.g.x0 x0Var) {
            if (!(x0Var instanceof o3.g.y0)) {
                return true;
            }
            Log.w("SVGAndroidRenderer", "Using <textPath> elements in a clip path is not supported.");
            return false;
        }

        @Override // o3.h.i
        public final void b(String str) {
            String str2;
            h hVar = h.this;
            if (hVar.W()) {
                Path path = new Path();
                str2 = str;
                hVar.f29526c.f29558d.getTextPath(str2, 0, str.length(), this.f29551a, this.f29552b, path);
                this.f29553c.addPath(path);
            } else {
                str2 = str;
            }
            this.f29551a = hVar.f29526c.f29558d.measureText(str2) + this.f29551a;
        }
    }

    public class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final o3.g.d0 f29555a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f29556b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f29557c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Paint f29558d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Paint f29559e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public o3.g.a f29560f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public o3.g.a f29561g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f29562h;

        public g() {
            Paint paint = new Paint();
            this.f29558d = paint;
            paint.setFlags(193);
            paint.setHinting(0);
            paint.setStyle(Paint.Style.FILL);
            Typeface typeface = Typeface.DEFAULT;
            paint.setTypeface(typeface);
            Paint paint2 = new Paint();
            this.f29559e = paint2;
            paint2.setFlags(193);
            paint2.setHinting(0);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setTypeface(typeface);
            this.f29555a = o3.g.d0.a();
        }

        public g(g gVar) {
            this.f29556b = gVar.f29556b;
            this.f29557c = gVar.f29557c;
            this.f29558d = new Paint(gVar.f29558d);
            this.f29559e = new Paint(gVar.f29559e);
            o3.g.a aVar = gVar.f29560f;
            if (aVar != null) {
                this.f29560f = new o3.g.a(aVar);
            }
            o3.g.a aVar2 = gVar.f29561g;
            if (aVar2 != null) {
                this.f29561g = new o3.g.a(aVar2);
            }
            this.f29562h = gVar.f29562h;
            try {
                this.f29555a = (o3.g.d0) gVar.f29555a.clone();
            } catch (CloneNotSupportedException e10) {
                Log.e("SVGAndroidRenderer", "Unexpected clone error", e10);
                this.f29555a = o3.g.d0.a();
            }
        }
    }

    /* JADX INFO: renamed from: o3.h$h, reason: collision with other inner class name */
    public class C0293h extends i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f29563a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final float f29564b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final RectF f29565c = new RectF();

        public C0293h(float f10, float f11) {
            this.f29563a = f10;
            this.f29564b = f11;
        }

        @Override // o3.h.i
        public final boolean a(o3.g.x0 x0Var) {
            if (!(x0Var instanceof o3.g.y0)) {
                return true;
            }
            o3.g.y0 y0Var = (o3.g.y0) x0Var;
            o3.g.k0 k0VarD = x0Var.f29467a.d(y0Var.f29516n);
            if (k0VarD == null) {
                h.o("TextPath path reference '%s' not found", y0Var.f29516n);
                return false;
            }
            o3.g.u uVar = (o3.g.u) k0VarD;
            c cVar = new c(uVar.f29501o);
            Matrix matrix = uVar.f29456n;
            Path path = cVar.f29543a;
            if (matrix != null) {
                path.transform(matrix);
            }
            RectF rectF = new RectF();
            path.computeBounds(rectF, true);
            this.f29565c.union(rectF);
            return false;
        }

        @Override // o3.h.i
        public final void b(String str) {
            h hVar = h.this;
            if (hVar.W()) {
                Rect rect = new Rect();
                hVar.f29526c.f29558d.getTextBounds(str, 0, str.length(), rect);
                RectF rectF = new RectF(rect);
                rectF.offset(this.f29563a, this.f29564b);
                this.f29565c.union(rectF);
            }
            this.f29563a = hVar.f29526c.f29558d.measureText(str) + this.f29563a;
        }
    }

    public abstract class i {
        public boolean a(o3.g.x0 x0Var) {
            return true;
        }

        public abstract void b(String str);
    }

    public class j extends i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f29567a = 0.0f;

        public j() {
        }

        @Override // o3.h.i
        public final void b(String str) {
            this.f29567a = h.this.f29526c.f29558d.measureText(str) + this.f29567a;
        }
    }

    public h(Canvas canvas) {
        this.f29524a = canvas;
    }

    public static Path A(o3.g.y yVar) {
        Path path = new Path();
        float[] fArr = yVar.f29515o;
        path.moveTo(fArr[0], fArr[1]);
        int i10 = 2;
        while (true) {
            float[] fArr2 = yVar.f29515o;
            if (i10 >= fArr2.length) {
                break;
            }
            path.lineTo(fArr2[i10], fArr2[i10 + 1]);
            i10 += 2;
        }
        if (yVar instanceof o3.g.z) {
            path.close();
        }
        if (yVar.f29455h == null) {
            yVar.f29455h = c(path);
        }
        return path;
    }

    public static void O(g gVar, boolean z10, o3.g.n0 n0Var) {
        int i10;
        o3.g.d0 d0Var = gVar.f29555a;
        float fFloatValue = (z10 ? d0Var.f29367d : d0Var.f29369f).floatValue();
        if (n0Var instanceof o3.g.e) {
            i10 = ((o3.g.e) n0Var).f29430a;
        } else if (!(n0Var instanceof o3.g.f)) {
            return;
        } else {
            i10 = gVar.f29555a.f29376n.f29430a;
        }
        int i11 = i(i10, fFloatValue);
        if (z10) {
            gVar.f29558d.setColor(i11);
        } else {
            gVar.f29559e.setColor(i11);
        }
    }

    public static void a(float f10, float f11, float f12, float f13, float f14, boolean z10, boolean z11, float f15, float f16, o3.g.w wVar) {
        if (f10 == f15 && f11 == f16) {
            return;
        }
        if (f12 == 0.0f || f13 == 0.0f) {
            wVar.e(f15, f16);
            return;
        }
        float fAbs = Math.abs(f12);
        float fAbs2 = Math.abs(f13);
        double radians = Math.toRadians(((double) f14) % 360.0d);
        double dCos = Math.cos(radians);
        double dSin = Math.sin(radians);
        double d10 = ((double) (f10 - f15)) / 2.0d;
        double d11 = ((double) (f11 - f16)) / 2.0d;
        double d12 = (dSin * d11) + (dCos * d10);
        double d13 = (dCos * d11) + ((-dSin) * d10);
        double d14 = fAbs * fAbs;
        double d15 = fAbs2 * fAbs2;
        double d16 = d12 * d12;
        double d17 = d13 * d13;
        double d18 = (d17 / d15) + (d16 / d14);
        if (d18 > 0.99999d) {
            double dSqrt = Math.sqrt(d18) * 1.00001d;
            fAbs = (float) (((double) fAbs) * dSqrt);
            fAbs2 = (float) (dSqrt * ((double) fAbs2));
            d14 = fAbs * fAbs;
            d15 = fAbs2 * fAbs2;
        }
        double d19 = z10 == z11 ? -1.0d : 1.0d;
        double d20 = d14 * d15;
        double d21 = d14 * d17;
        double d22 = d15 * d16;
        double d23 = ((d20 - d21) - d22) / (d21 + d22);
        if (d23 < 0.0d) {
            d23 = 0.0d;
        }
        double dSqrt2 = Math.sqrt(d23) * d19;
        double d24 = fAbs;
        double d25 = fAbs2;
        double d26 = ((d24 * d13) / d25) * dSqrt2;
        double d27 = dSqrt2 * (-((d25 * d12) / d24));
        double d28 = ((dCos * d26) - (dSin * d27)) + (((double) (f10 + f15)) / 2.0d);
        double d29 = (dCos * d27) + (dSin * d26) + (((double) (f11 + f16)) / 2.0d);
        double d30 = (d12 - d26) / d24;
        double d31 = (d13 - d27) / d25;
        double d32 = ((-d12) - d26) / d24;
        double d33 = ((-d13) - d27) / d25;
        double d34 = (d31 * d31) + (d30 * d30);
        double dAcos = Math.acos(d30 / Math.sqrt(d34)) * (d31 < 0.0d ? -1.0d : 1.0d);
        double dSqrt3 = Math.sqrt(((d33 * d33) + (d32 * d32)) * d34);
        double d35 = (d31 * d33) + (d30 * d32);
        double d36 = d35 / dSqrt3;
        double dAcos2 = ((d30 * d33) - (d31 * d32) < 0.0d ? -1.0d : 1.0d) * (d36 < -1.0d ? 3.141592653589793d : d36 > 1.0d ? 0.0d : Math.acos(d36));
        if (!z11 && dAcos2 > 0.0d) {
            dAcos2 -= 6.283185307179586d;
        } else if (z11 && dAcos2 < 0.0d) {
            dAcos2 += 6.283185307179586d;
        }
        double d37 = dAcos2 % 6.283185307179586d;
        double d38 = dAcos % 6.283185307179586d;
        int iCeil = (int) Math.ceil((Math.abs(d37) * 2.0d) / 3.141592653589793d);
        double d39 = d37 / ((double) iCeil);
        double d40 = d39 / 2.0d;
        double dSin2 = (Math.sin(d40) * 1.3333333333333333d) / (Math.cos(d40) + 1.0d);
        int i10 = iCeil * 6;
        float[] fArr = new float[i10];
        int i11 = 0;
        int i12 = 0;
        while (i11 < iCeil) {
            double d41 = d38;
            double d42 = (((double) i11) * d39) + d41;
            double dCos2 = Math.cos(d42);
            double dSin3 = Math.sin(d42);
            int i13 = i11;
            int i14 = i12;
            fArr[i14] = (float) (dCos2 - (dSin2 * dSin3));
            fArr[i12 + 1] = (float) ((dCos2 * dSin2) + dSin3);
            double d43 = d42 + d39;
            double dCos3 = Math.cos(d43);
            double dSin4 = Math.sin(d43);
            fArr[i14 + 2] = (float) ((dSin2 * dSin4) + dCos3);
            fArr[i14 + 3] = (float) (dSin4 - (dSin2 * dCos3));
            fArr[i14 + 4] = (float) dCos3;
            i12 = i14 + 6;
            fArr[i14 + 5] = (float) dSin4;
            i11 = i13 + 1;
            d38 = d41;
            iCeil = iCeil;
        }
        Matrix matrix = new Matrix();
        matrix.postScale(fAbs, fAbs2);
        matrix.postRotate(f14);
        matrix.postTranslate((float) d28, (float) d29);
        matrix.mapPoints(fArr);
        fArr[i10 - 2] = f15;
        fArr[i10 - 1] = f16;
        for (int i15 = 0; i15 < i10; i15 += 6) {
            wVar.c(fArr[i15], fArr[i15 + 1], fArr[i15 + 2], fArr[i15 + 3], fArr[i15 + 4], fArr[i15 + 5]);
        }
    }

    public static o3.g.a c(Path path) {
        RectF rectF = new RectF();
        path.computeBounds(rectF, true);
        return new o3.g.a(rectF.left, rectF.top, rectF.width(), rectF.height());
    }

    /* JADX WARN: Code restructure failed: missing block: B:26:0x0060, code lost:
    
        if (r6 != 9) goto L31;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static android.graphics.Matrix e(o3.g.a r9, o3.g.a r10, o3.e r11) {
        /*
            android.graphics.Matrix r0 = new android.graphics.Matrix
            r0.<init>()
            if (r11 == 0) goto L8c
            o3.e$a r1 = r11.f29318a
            if (r1 != 0) goto Ld
            goto L8c
        Ld:
            float r2 = r9.f29340c
            float r3 = r10.f29340c
            float r2 = r2 / r3
            float r3 = r9.f29341d
            float r4 = r10.f29341d
            float r3 = r3 / r4
            float r4 = r10.f29338a
            float r4 = -r4
            float r5 = r10.f29339b
            float r5 = -r5
            o3.e r6 = o3.e.f29316c
            boolean r6 = r11.equals(r6)
            if (r6 == 0) goto L33
            float r10 = r9.f29338a
            float r9 = r9.f29339b
            r0.preTranslate(r10, r9)
            r0.preScale(r2, r3)
            r0.preTranslate(r4, r5)
            return r0
        L33:
            o3.e$b r11 = r11.f29319b
            o3.e$b r6 = o3.e.b.f29331b
            if (r11 != r6) goto L3e
            float r11 = java.lang.Math.max(r2, r3)
            goto L42
        L3e:
            float r11 = java.lang.Math.min(r2, r3)
        L42:
            float r2 = r9.f29340c
            float r2 = r2 / r11
            float r3 = r9.f29341d
            float r3 = r3 / r11
            int r6 = r1.ordinal()
            r7 = 2
            r8 = 1073741824(0x40000000, float:2.0)
            if (r6 == r7) goto L68
            r7 = 3
            if (r6 == r7) goto L63
            r7 = 5
            if (r6 == r7) goto L68
            r7 = 6
            if (r6 == r7) goto L63
            r7 = 8
            if (r6 == r7) goto L68
            r7 = 9
            if (r6 == r7) goto L63
            goto L6d
        L63:
            float r6 = r10.f29340c
            float r6 = r6 - r2
        L66:
            float r4 = r4 - r6
            goto L6d
        L68:
            float r6 = r10.f29340c
            float r6 = r6 - r2
            float r6 = r6 / r8
            goto L66
        L6d:
            int r1 = r1.ordinal()
            switch(r1) {
                case 4: goto L7a;
                case 5: goto L7a;
                case 6: goto L7a;
                case 7: goto L75;
                case 8: goto L75;
                case 9: goto L75;
                default: goto L74;
            }
        L74:
            goto L7f
        L75:
            float r10 = r10.f29341d
            float r10 = r10 - r3
        L78:
            float r5 = r5 - r10
            goto L7f
        L7a:
            float r10 = r10.f29341d
            float r10 = r10 - r3
            float r10 = r10 / r8
            goto L78
        L7f:
            float r10 = r9.f29338a
            float r9 = r9.f29339b
            r0.preTranslate(r10, r9)
            r0.preScale(r11, r11)
            r0.preTranslate(r4, r5)
        L8c:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: o3.h.e(o3.g$a, o3.g$a, o3.e):android.graphics.Matrix");
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:16:0x0029  */
    public static Typeface h(String str, Integer num, o3.g.d0.b bVar) {
        int i10;
        boolean z10 = bVar == o3.g.d0.b.f29392b;
        if (num.intValue() > 500) {
            i10 = z10 ? 3 : 1;
        } else {
            i10 = z10 ? 2 : 0;
        }
        str.getClass();
        switch (str) {
            case "sans-serif":
                return Typeface.create(Typeface.SANS_SERIF, i10);
            case "monospace":
                return Typeface.create(Typeface.MONOSPACE, i10);
            case "fantasy":
                return Typeface.create(Typeface.SANS_SERIF, i10);
            case "serif":
                return Typeface.create(Typeface.SERIF, i10);
            case "cursive":
                return Typeface.create(Typeface.SANS_SERIF, i10);
            default:
                return null;
        }
    }

    public static int i(int i10, float f10) {
        int i11 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        int iRound = Math.round(((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) * f10);
        if (iRound < 0) {
            i11 = 0;
        } else if (iRound <= 255) {
            i11 = iRound;
        }
        return (i10 & 16777215) | (i11 << 24);
    }

    public static void o(String str, Object... objArr) {
        Log.e("SVGAndroidRenderer", String.format(str, objArr));
    }

    public static void q(o3.g.i iVar, String str) {
        o3.g.k0 k0VarD = iVar.f29467a.d(str);
        if (k0VarD == null) {
            Log.w("SVGAndroidRenderer", "Gradient reference '" + str + "' not found");
            return;
        }
        if (!(k0VarD instanceof o3.g.i)) {
            o("Gradient href attributes must point to other gradient elements", new Object[0]);
            return;
        }
        if (k0VarD == iVar) {
            o("Circular reference in gradient href attribute '%s'", str);
            return;
        }
        o3.g.i iVar2 = (o3.g.i) k0VarD;
        if (iVar.f29449i == null) {
            iVar.f29449i = iVar2.f29449i;
        }
        if (iVar.j == null) {
            iVar.j = iVar2.j;
        }
        if (iVar.f29450k == null) {
            iVar.f29450k = iVar2.f29450k;
        }
        if (iVar.f29448h.isEmpty()) {
            iVar.f29448h = iVar2.f29448h;
        }
        try {
            if (iVar instanceof o3.g.l0) {
                o3.g.l0 l0Var = (o3.g.l0) iVar;
                o3.g.l0 l0Var2 = (o3.g.l0) k0VarD;
                if (l0Var.f29463m == null) {
                    l0Var.f29463m = l0Var2.f29463m;
                }
                if (l0Var.f29464n == null) {
                    l0Var.f29464n = l0Var2.f29464n;
                }
                if (l0Var.f29465o == null) {
                    l0Var.f29465o = l0Var2.f29465o;
                }
                if (l0Var.f29466p == null) {
                    l0Var.f29466p = l0Var2.f29466p;
                }
            } else {
                r((o3.g.p0) iVar, (o3.g.p0) k0VarD);
            }
        } catch (ClassCastException unused) {
        }
        String str2 = iVar2.f29451l;
        if (str2 != null) {
            q(iVar, str2);
        }
    }

    public static void r(o3.g.p0 p0Var, o3.g.p0 p0Var2) {
        if (p0Var.f29482m == null) {
            p0Var.f29482m = p0Var2.f29482m;
        }
        if (p0Var.f29483n == null) {
            p0Var.f29483n = p0Var2.f29483n;
        }
        if (p0Var.f29484o == null) {
            p0Var.f29484o = p0Var2.f29484o;
        }
        if (p0Var.f29485p == null) {
            p0Var.f29485p = p0Var2.f29485p;
        }
        if (p0Var.f29486q == null) {
            p0Var.f29486q = p0Var2.f29486q;
        }
    }

    public static void s(o3.g.x xVar, String str) {
        o3.g.k0 k0VarD = xVar.f29467a.d(str);
        if (k0VarD == null) {
            Log.w("SVGAndroidRenderer", "Pattern reference '" + str + "' not found");
            return;
        }
        if (!(k0VarD instanceof o3.g.x)) {
            o("Pattern href attributes must point to other pattern elements", new Object[0]);
            return;
        }
        if (k0VarD == xVar) {
            o("Circular reference in pattern href attribute '%s'", str);
            return;
        }
        o3.g.x xVar2 = (o3.g.x) k0VarD;
        if (xVar.f29508p == null) {
            xVar.f29508p = xVar2.f29508p;
        }
        if (xVar.f29509q == null) {
            xVar.f29509q = xVar2.f29509q;
        }
        if (xVar.f29510r == null) {
            xVar.f29510r = xVar2.f29510r;
        }
        if (xVar.f29511s == null) {
            xVar.f29511s = xVar2.f29511s;
        }
        if (xVar.f29512t == null) {
            xVar.f29512t = xVar2.f29512t;
        }
        if (xVar.u == null) {
            xVar.u = xVar2.u;
        }
        if (xVar.f29513v == null) {
            xVar.f29513v = xVar2.f29513v;
        }
        if (xVar.f29436i.isEmpty()) {
            xVar.f29436i = xVar2.f29436i;
        }
        if (xVar.f29492o == null) {
            xVar.f29492o = xVar2.f29492o;
        }
        if (xVar.f29477n == null) {
            xVar.f29477n = xVar2.f29477n;
        }
        String str2 = xVar2.f29514w;
        if (str2 != null) {
            s(xVar, str2);
        }
    }

    public static boolean x(o3.g.d0 d0Var, long j10) {
        return (j10 & d0Var.f29364a) != 0;
    }

    public final Path B(o3.g.a0 a0Var) {
        float fD;
        float fE;
        o3.g.o oVar = a0Var.f29346s;
        if (oVar == null && a0Var.f29347t == null) {
            fD = 0.0f;
            fE = 0.0f;
        } else {
            if (oVar == null) {
                fD = a0Var.f29347t.e(this);
            } else if (a0Var.f29347t == null) {
                fD = oVar.d(this);
            } else {
                fD = oVar.d(this);
                fE = a0Var.f29347t.e(this);
            }
            fE = fD;
        }
        float fMin = Math.min(fD, a0Var.f29344q.d(this) / 2.0f);
        float fMin2 = Math.min(fE, a0Var.f29345r.e(this) / 2.0f);
        o3.g.o oVar2 = a0Var.f29342o;
        float fD2 = oVar2 != null ? oVar2.d(this) : 0.0f;
        o3.g.o oVar3 = a0Var.f29343p;
        float fE2 = oVar3 != null ? oVar3.e(this) : 0.0f;
        float fD3 = a0Var.f29344q.d(this);
        float fE3 = a0Var.f29345r.e(this);
        if (a0Var.f29455h == null) {
            a0Var.f29455h = new o3.g.a(fD2, fE2, fD3, fE3);
        }
        float f10 = fD3 + fD2;
        float f11 = fE2 + fE3;
        Path path = new Path();
        if (fMin == 0.0f || fMin2 == 0.0f) {
            path.moveTo(fD2, fE2);
            path.lineTo(f10, fE2);
            path.lineTo(f10, f11);
            path.lineTo(fD2, f11);
            path.lineTo(fD2, fE2);
        } else {
            float f12 = fMin * 0.5522848f;
            float f13 = 0.5522848f * fMin2;
            float f14 = fE2 + fMin2;
            path.moveTo(fD2, f14);
            float f15 = f14 - f13;
            float f16 = fD2 + fMin;
            float f17 = f16 - f12;
            path.cubicTo(fD2, f15, f17, fE2, f16, fE2);
            float f18 = f10 - fMin;
            path.lineTo(f18, fE2);
            float f19 = f18 + f12;
            path.cubicTo(f19, fE2, f10, f15, f10, f14);
            float f20 = f11 - fMin2;
            path.lineTo(f10, f20);
            float f21 = f20 + f13;
            path.cubicTo(f10, f21, f19, f11, f18, f11);
            path.lineTo(f16, f11);
            float f22 = fD2;
            path.cubicTo(f17, f11, f22, f21, fD2, f20);
            path.lineTo(f22, f14);
        }
        path.close();
        return path;
    }

    public final o3.g.a C(o3.g.o oVar, o3.g.o oVar2, o3.g.o oVar3, o3.g.o oVar4) {
        float fD = oVar != null ? oVar.d(this) : 0.0f;
        float fE = oVar2 != null ? oVar2.e(this) : 0.0f;
        g gVar = this.f29526c;
        o3.g.a aVar = gVar.f29561g;
        if (aVar == null) {
            aVar = gVar.f29560f;
        }
        return new o3.g.a(fD, fE, oVar3 != null ? oVar3.d(this) : aVar.f29340c, oVar4 != null ? oVar4.e(this) : aVar.f29341d);
    }

    @TargetApi(19)
    public final Path D(o3.g.j0 j0Var, boolean z10) {
        Path pathA;
        Path pathB;
        this.f29527d.push(this.f29526c);
        g gVar = new g(this.f29526c);
        this.f29526c = gVar;
        U(gVar, j0Var);
        if (!k() || !W()) {
            this.f29526c = this.f29527d.pop();
            return null;
        }
        if (j0Var instanceof o3.g.d1) {
            if (!z10) {
                o("<use> elements inside a <clipPath> cannot reference another <use>", new Object[0]);
            }
            o3.g.d1 d1Var = (o3.g.d1) j0Var;
            o3.g.k0 k0VarD = j0Var.f29467a.d(d1Var.f29423o);
            if (k0VarD == null) {
                o("Use reference '%s' not found", d1Var.f29423o);
                this.f29526c = this.f29527d.pop();
                return null;
            }
            if (!(k0VarD instanceof o3.g.j0)) {
                this.f29526c = this.f29527d.pop();
                return null;
            }
            pathA = D((o3.g.j0) k0VarD, false);
            if (pathA != null) {
                if (d1Var.f29455h == null) {
                    d1Var.f29455h = c(pathA);
                }
                Matrix matrix = d1Var.f29462n;
                if (matrix != null) {
                    pathA.transform(matrix);
                }
                if (this.f29526c.f29555a.E != null && (pathB = b(j0Var, j0Var.f29455h)) != null) {
                    pathA.op(pathB, Path.Op.INTERSECT);
                }
                this.f29526c = this.f29527d.pop();
                return pathA;
            }
            return null;
        }
        if (j0Var instanceof o3.g.k) {
            o3.g.k kVar = (o3.g.k) j0Var;
            if (j0Var instanceof o3.g.u) {
                c cVar = new c(((o3.g.u) j0Var).f29501o);
                o3.g.a aVar = j0Var.f29455h;
                Path path = cVar.f29543a;
                if (aVar == null) {
                    j0Var.f29455h = c(path);
                }
                pathA = path;
            } else if (j0Var instanceof o3.g.a0) {
                pathA = B((o3.g.a0) j0Var);
            } else if (j0Var instanceof o3.g.c) {
                pathA = y((o3.g.c) j0Var);
            } else if (j0Var instanceof o3.g.h) {
                pathA = z((o3.g.h) j0Var);
            } else {
                pathA = j0Var instanceof o3.g.y ? A((o3.g.y) j0Var) : null;
            }
            if (pathA != null) {
                if (kVar.f29455h == null) {
                    kVar.f29455h = c(pathA);
                }
                Matrix matrix2 = kVar.f29456n;
                if (matrix2 != null) {
                    pathA.transform(matrix2);
                }
                pathA.setFillType(w());
            }
            return null;
        }
        if (!(j0Var instanceof o3.g.v0)) {
            o("Invalid %s element found in clipPath definition", j0Var.o());
            return null;
        }
        o3.g.v0 v0Var = (o3.g.v0) j0Var;
        ArrayList arrayList = v0Var.f29519n;
        float fE = 0.0f;
        float fD = (arrayList == null || arrayList.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29519n.get(0)).d(this);
        ArrayList arrayList2 = v0Var.f29520o;
        float fE2 = (arrayList2 == null || arrayList2.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29520o.get(0)).e(this);
        ArrayList arrayList3 = v0Var.f29521p;
        float fD2 = (arrayList3 == null || arrayList3.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29521p.get(0)).d(this);
        ArrayList arrayList4 = v0Var.f29522q;
        if (arrayList4 != null && arrayList4.size() != 0) {
            fE = ((o3.g.o) v0Var.f29522q.get(0)).e(this);
        }
        if (this.f29526c.f29555a.u != o3.g.d0.f.f29407a) {
            float fD3 = d(v0Var);
            if (this.f29526c.f29555a.u == o3.g.d0.f.f29408b) {
                fD3 /= 2.0f;
            }
            fD -= fD3;
        }
        if (v0Var.f29455h == null) {
            C0293h c0293h = new C0293h(fD, fE2);
            n(v0Var, c0293h);
            RectF rectF = c0293h.f29565c;
            v0Var.f29455h = new o3.g.a(rectF.left, rectF.top, rectF.width(), rectF.height());
        }
        Path path2 = new Path();
        n(v0Var, new f(fD + fD2, fE2 + fE, path2));
        Matrix matrix3 = v0Var.f29507r;
        if (matrix3 != null) {
            path2.transform(matrix3);
        }
        path2.setFillType(w());
        pathA = path2;
        if (this.f29526c.f29555a.E != null) {
            pathA.op(pathB, Path.Op.INTERSECT);
        }
        this.f29526c = this.f29527d.pop();
        return pathA;
    }

    public final void E(o3.g.a aVar) {
        if (this.f29526c.f29555a.G != null) {
            Paint paint = new Paint();
            PorterDuff.Mode mode = PorterDuff.Mode.DST_IN;
            paint.setXfermode(new PorterDuffXfermode(mode));
            Canvas canvas = this.f29524a;
            canvas.saveLayer(null, paint, 31);
            Paint paint2 = new Paint();
            paint2.setColorFilter(new ColorMatrixColorFilter(new ColorMatrix(new float[]{0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.2127f, 0.7151f, 0.0722f, 0.0f, 0.0f})));
            canvas.saveLayer(null, paint2, 31);
            o3.g.r rVar = (o3.g.r) this.f29525b.d(this.f29526c.f29555a.G);
            M(rVar, aVar);
            canvas.restore();
            Paint paint3 = new Paint();
            paint3.setXfermode(new PorterDuffXfermode(mode));
            canvas.saveLayer(null, paint3, 31);
            M(rVar, aVar);
            canvas.restore();
            canvas.restore();
        }
        P();
    }

    public final boolean F() {
        o3.g.k0 k0VarD;
        if (this.f29526c.f29555a.f29375m.floatValue() >= 1.0f && this.f29526c.f29555a.G == null) {
            return false;
        }
        int iFloatValue = (int) (this.f29526c.f29555a.f29375m.floatValue() * 256.0f);
        if (iFloatValue < 0) {
            iFloatValue = 0;
        } else if (iFloatValue > 255) {
            iFloatValue = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        }
        this.f29524a.saveLayerAlpha(null, iFloatValue, 31);
        this.f29527d.push(this.f29526c);
        g gVar = new g(this.f29526c);
        this.f29526c = gVar;
        String str = gVar.f29555a.G;
        if (str != null && ((k0VarD = this.f29525b.d(str)) == null || !(k0VarD instanceof o3.g.r))) {
            o("Mask reference '%s' not found", this.f29526c.f29555a.G);
            this.f29526c.f29555a.G = null;
        }
        return true;
    }

    public final void G(o3.g.e0 e0Var, o3.g.a aVar, o3.g.a aVar2, o3.e eVar) {
        if (aVar.f29340c == 0.0f || aVar.f29341d == 0.0f) {
            return;
        }
        if (eVar == null && (eVar = e0Var.f29477n) == null) {
            eVar = o3.e.f29317d;
        }
        U(this.f29526c, e0Var);
        if (k()) {
            g gVar = this.f29526c;
            gVar.f29560f = aVar;
            if (!gVar.f29555a.f29383v.booleanValue()) {
                o3.g.a aVar3 = this.f29526c.f29560f;
                N(aVar3.f29338a, aVar3.f29339b, aVar3.f29340c, aVar3.f29341d);
            }
            f(e0Var, this.f29526c.f29560f);
            Canvas canvas = this.f29524a;
            if (aVar2 != null) {
                canvas.concat(e(this.f29526c.f29560f, aVar2, eVar));
                this.f29526c.f29561g = e0Var.f29492o;
            } else {
                o3.g.a aVar4 = this.f29526c.f29560f;
                canvas.translate(aVar4.f29338a, aVar4.f29339b);
            }
            boolean zF = F();
            V();
            I(e0Var, true);
            if (zF) {
                E(e0Var.f29455h);
            }
            S(e0Var);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void H(o3.g.m0 m0Var) {
        o3.g.o oVar;
        String str;
        int iIndexOf;
        Set<String> setB;
        o3.g.o oVar2;
        Boolean bool;
        if (m0Var instanceof o3.g.s) {
            return;
        }
        Q();
        if ((m0Var instanceof o3.g.k0) && (bool = ((o3.g.k0) m0Var).f29458d) != null) {
            this.f29526c.f29562h = bool.booleanValue();
        }
        if (m0Var instanceof o3.g.e0) {
            o3.g.e0 e0Var = (o3.g.e0) m0Var;
            G(e0Var, C(e0Var.f29431p, e0Var.f29432q, e0Var.f29433r, e0Var.f29434s), e0Var.f29492o, e0Var.f29477n);
        } else {
            Bitmap bitmapDecodeByteArray = null;
            float fE = 0.0f;
            if (m0Var instanceof o3.g.d1) {
                o3.g.d1 d1Var = (o3.g.d1) m0Var;
                o3.g.c1 c1Var = o3.g.c1.f29361e;
                Canvas canvas = this.f29524a;
                o3.g.o oVar3 = d1Var.f29426r;
                if ((oVar3 == null || !oVar3.g()) && ((oVar2 = d1Var.f29427s) == null || !oVar2.g())) {
                    U(this.f29526c, d1Var);
                    if (k()) {
                        o3.g.m0 m0VarD = d1Var.f29467a.d(d1Var.f29423o);
                        if (m0VarD == null) {
                            o("Use reference '%s' not found", d1Var.f29423o);
                        } else {
                            Matrix matrix = d1Var.f29462n;
                            if (matrix != null) {
                                canvas.concat(matrix);
                            }
                            o3.g.o oVar4 = d1Var.f29424p;
                            float fD = oVar4 != null ? oVar4.d(this) : 0.0f;
                            o3.g.o oVar5 = d1Var.f29425q;
                            canvas.translate(fD, oVar5 != null ? oVar5.e(this) : 0.0f);
                            f(d1Var, d1Var.f29455h);
                            boolean zF = F();
                            this.f29528e.push(d1Var);
                            this.f29529f.push(this.f29524a.getMatrix());
                            if (m0VarD instanceof o3.g.e0) {
                                o3.g.e0 e0Var2 = (o3.g.e0) m0VarD;
                                o3.g.a aVarC = C(null, null, d1Var.f29426r, d1Var.f29427s);
                                Q();
                                G(e0Var2, aVarC, e0Var2.f29492o, e0Var2.f29477n);
                                P();
                            } else if (m0VarD instanceof o3.g.s0) {
                                o3.g.o oVar6 = d1Var.f29426r;
                                if (oVar6 == null) {
                                    oVar6 = new o3.g.o(100.0f, c1Var);
                                }
                                o3.g.o oVar7 = d1Var.f29427s;
                                if (oVar7 == null) {
                                    oVar7 = new o3.g.o(100.0f, c1Var);
                                }
                                o3.g.a aVarC2 = C(null, null, oVar6, oVar7);
                                Q();
                                o3.g.s0 s0Var = (o3.g.s0) m0VarD;
                                if (aVarC2.f29340c != 0.0f && aVarC2.f29341d != 0.0f) {
                                    o3.e eVar = s0Var.f29477n;
                                    if (eVar == null) {
                                        eVar = o3.e.f29317d;
                                    }
                                    U(this.f29526c, s0Var);
                                    g gVar = this.f29526c;
                                    gVar.f29560f = aVarC2;
                                    if (!gVar.f29555a.f29383v.booleanValue()) {
                                        o3.g.a aVar = this.f29526c.f29560f;
                                        N(aVar.f29338a, aVar.f29339b, aVar.f29340c, aVar.f29341d);
                                    }
                                    o3.g.a aVar2 = s0Var.f29492o;
                                    if (aVar2 != null) {
                                        canvas.concat(e(this.f29526c.f29560f, aVar2, eVar));
                                        this.f29526c.f29561g = s0Var.f29492o;
                                    } else {
                                        o3.g.a aVar3 = this.f29526c.f29560f;
                                        canvas.translate(aVar3.f29338a, aVar3.f29339b);
                                    }
                                    boolean zF2 = F();
                                    I(s0Var, true);
                                    if (zF2) {
                                        E(s0Var.f29455h);
                                    }
                                    S(s0Var);
                                }
                                P();
                            } else {
                                H(m0VarD);
                            }
                            this.f29528e.pop();
                            this.f29529f.pop();
                            if (zF) {
                                E(d1Var.f29455h);
                            }
                            S(d1Var);
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.r0) {
                o3.g.r0 r0Var = (o3.g.r0) m0Var;
                U(this.f29526c, r0Var);
                if (k()) {
                    Matrix matrix2 = r0Var.f29462n;
                    if (matrix2 != null) {
                        this.f29524a.concat(matrix2);
                    }
                    f(r0Var, r0Var.f29455h);
                    boolean zF3 = F();
                    String language = Locale.getDefault().getLanguage();
                    for (o3.g.m0 m0Var2 : r0Var.f29436i) {
                        if (m0Var2 instanceof o3.g.f0) {
                            o3.g.f0 f0Var = (o3.g.f0) m0Var2;
                            if (f0Var.c() == null && ((setB = f0Var.b()) == null || (!setB.isEmpty() && setB.contains(language)))) {
                                Set<String> setF = f0Var.f();
                                if (setF != null) {
                                    if (f29523g == null) {
                                        synchronized (h.class) {
                                            HashSet<String> hashSet = new HashSet<>();
                                            f29523g = hashSet;
                                            hashSet.add("Structure");
                                            f29523g.add("BasicStructure");
                                            f29523g.add("ConditionalProcessing");
                                            f29523g.add("Image");
                                            f29523g.add("Style");
                                            f29523g.add("ViewportAttribute");
                                            f29523g.add("Shape");
                                            f29523g.add("BasicText");
                                            f29523g.add("PaintAttribute");
                                            f29523g.add("BasicPaintAttribute");
                                            f29523g.add("OpacityAttribute");
                                            f29523g.add("BasicGraphicsAttribute");
                                            f29523g.add("Marker");
                                            f29523g.add("Gradient");
                                            f29523g.add("Pattern");
                                            f29523g.add("Clip");
                                            f29523g.add("BasicClip");
                                            f29523g.add("Mask");
                                            f29523g.add("View");
                                        }
                                    }
                                    if (setF.isEmpty() || !f29523g.containsAll(setF)) {
                                    }
                                }
                                Set<String> setM = f0Var.m();
                                if (setM == null) {
                                    Set<String> setN = f0Var.n();
                                    if (setN == null) {
                                        H(m0Var2);
                                        break;
                                    }
                                    setN.isEmpty();
                                } else {
                                    setM.isEmpty();
                                }
                            }
                        }
                    }
                    if (zF3) {
                        E(r0Var.f29455h);
                    }
                    S(r0Var);
                }
            } else if (m0Var instanceof o3.g.l) {
                o3.g.l lVar = (o3.g.l) m0Var;
                U(this.f29526c, lVar);
                if (k()) {
                    Matrix matrix3 = lVar.f29462n;
                    if (matrix3 != null) {
                        this.f29524a.concat(matrix3);
                    }
                    f(lVar, lVar.f29455h);
                    boolean zF4 = F();
                    I(lVar, true);
                    if (zF4) {
                        E(lVar.f29455h);
                    }
                    S(lVar);
                }
            } else if (m0Var instanceof o3.g.n) {
                o3.g.n nVar = (o3.g.n) m0Var;
                Canvas canvas2 = this.f29524a;
                o3.g.o oVar8 = nVar.f29472r;
                if (oVar8 != null && !oVar8.g() && (oVar = nVar.f29473s) != null && !oVar.g() && (str = nVar.f29469o) != null) {
                    o3.e eVar2 = nVar.f29477n;
                    if (eVar2 == null) {
                        eVar2 = o3.e.f29317d;
                    }
                    if (str.startsWith("data:") && str.length() >= 14 && (iIndexOf = str.indexOf(44)) >= 12 && ";base64".equals(str.substring(iIndexOf - 7, iIndexOf))) {
                        try {
                            byte[] bArrDecode = Base64.decode(str.substring(iIndexOf + 1), 0);
                            bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                        } catch (Exception e10) {
                            Log.e("SVGAndroidRenderer", "Could not decode bad Data URL", e10);
                        }
                    }
                    if (bitmapDecodeByteArray != null) {
                        o3.g.a aVar4 = new o3.g.a(0.0f, 0.0f, bitmapDecodeByteArray.getWidth(), bitmapDecodeByteArray.getHeight());
                        U(this.f29526c, nVar);
                        if (k() && W()) {
                            Matrix matrix4 = nVar.f29474t;
                            if (matrix4 != null) {
                                canvas2.concat(matrix4);
                            }
                            o3.g.o oVar9 = nVar.f29470p;
                            float fD2 = oVar9 != null ? oVar9.d(this) : 0.0f;
                            o3.g.o oVar10 = nVar.f29471q;
                            float fE2 = oVar10 != null ? oVar10.e(this) : 0.0f;
                            float fD3 = nVar.f29472r.d(this);
                            float fD4 = nVar.f29473s.d(this);
                            g gVar2 = this.f29526c;
                            gVar2.f29560f = new o3.g.a(fD2, fE2, fD3, fD4);
                            if (!gVar2.f29555a.f29383v.booleanValue()) {
                                o3.g.a aVar5 = this.f29526c.f29560f;
                                N(aVar5.f29338a, aVar5.f29339b, aVar5.f29340c, aVar5.f29341d);
                            }
                            nVar.f29455h = this.f29526c.f29560f;
                            S(nVar);
                            f(nVar, nVar.f29455h);
                            boolean zF5 = F();
                            V();
                            canvas2.save();
                            canvas2.concat(e(this.f29526c.f29560f, aVar4, eVar2));
                            canvas2.drawBitmap(bitmapDecodeByteArray, 0.0f, 0.0f, new Paint(this.f29526c.f29555a.M != o3.g.d0.e.f29405c ? 2 : 0));
                            canvas2.restore();
                            if (zF5) {
                                E(nVar.f29455h);
                            }
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.u) {
                o3.g.u uVar = (o3.g.u) m0Var;
                if (uVar.f29501o != null) {
                    U(this.f29526c, uVar);
                    if (k() && W()) {
                        g gVar3 = this.f29526c;
                        if (gVar3.f29557c || gVar3.f29556b) {
                            Matrix matrix5 = uVar.f29456n;
                            if (matrix5 != null) {
                                this.f29524a.concat(matrix5);
                            }
                            Path path = new c(uVar.f29501o).f29543a;
                            if (uVar.f29455h == null) {
                                uVar.f29455h = c(path);
                            }
                            S(uVar);
                            g(uVar);
                            f(uVar, uVar.f29455h);
                            boolean zF6 = F();
                            g gVar4 = this.f29526c;
                            if (gVar4.f29556b) {
                                o3.g.d0.a aVar6 = gVar4.f29555a.f29366c;
                                path.setFillType((aVar6 == null || aVar6 != o3.g.d0.a.f29389b) ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                                l(uVar, path);
                            }
                            if (this.f29526c.f29557c) {
                                m(path);
                            }
                            L(uVar);
                            if (zF6) {
                                E(uVar.f29455h);
                            }
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.a0) {
                o3.g.a0 a0Var = (o3.g.a0) m0Var;
                o3.g.o oVar11 = a0Var.f29344q;
                if (oVar11 != null && a0Var.f29345r != null && !oVar11.g() && !a0Var.f29345r.g()) {
                    U(this.f29526c, a0Var);
                    if (k() && W()) {
                        Matrix matrix6 = a0Var.f29456n;
                        if (matrix6 != null) {
                            this.f29524a.concat(matrix6);
                        }
                        Path pathB = B(a0Var);
                        S(a0Var);
                        g(a0Var);
                        f(a0Var, a0Var.f29455h);
                        boolean zF7 = F();
                        if (this.f29526c.f29556b) {
                            l(a0Var, pathB);
                        }
                        if (this.f29526c.f29557c) {
                            m(pathB);
                        }
                        if (zF7) {
                            E(a0Var.f29455h);
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.c) {
                o3.g.c cVar = (o3.g.c) m0Var;
                o3.g.o oVar12 = cVar.f29355q;
                if (oVar12 != null && !oVar12.g()) {
                    U(this.f29526c, cVar);
                    if (k() && W()) {
                        Matrix matrix7 = cVar.f29456n;
                        if (matrix7 != null) {
                            this.f29524a.concat(matrix7);
                        }
                        Path pathY = y(cVar);
                        S(cVar);
                        g(cVar);
                        f(cVar, cVar.f29455h);
                        boolean zF8 = F();
                        if (this.f29526c.f29556b) {
                            l(cVar, pathY);
                        }
                        if (this.f29526c.f29557c) {
                            m(pathY);
                        }
                        if (zF8) {
                            E(cVar.f29455h);
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.h) {
                o3.g.h hVar = (o3.g.h) m0Var;
                o3.g.o oVar13 = hVar.f29442q;
                if (oVar13 != null && hVar.f29443r != null && !oVar13.g() && !hVar.f29443r.g()) {
                    U(this.f29526c, hVar);
                    if (k() && W()) {
                        Matrix matrix8 = hVar.f29456n;
                        if (matrix8 != null) {
                            this.f29524a.concat(matrix8);
                        }
                        Path pathZ = z(hVar);
                        S(hVar);
                        g(hVar);
                        f(hVar, hVar.f29455h);
                        boolean zF9 = F();
                        if (this.f29526c.f29556b) {
                            l(hVar, pathZ);
                        }
                        if (this.f29526c.f29557c) {
                            m(pathZ);
                        }
                        if (zF9) {
                            E(hVar.f29455h);
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.p) {
                o3.g.p pVar = (o3.g.p) m0Var;
                U(this.f29526c, pVar);
                if (k() && W() && this.f29526c.f29557c) {
                    Matrix matrix9 = pVar.f29456n;
                    if (matrix9 != null) {
                        this.f29524a.concat(matrix9);
                    }
                    o3.g.o oVar14 = pVar.f29478o;
                    float fD5 = oVar14 == null ? 0.0f : oVar14.d(this);
                    o3.g.o oVar15 = pVar.f29479p;
                    float fE3 = oVar15 == null ? 0.0f : oVar15.e(this);
                    o3.g.o oVar16 = pVar.f29480q;
                    float fD6 = oVar16 == null ? 0.0f : oVar16.d(this);
                    o3.g.o oVar17 = pVar.f29481r;
                    fE = oVar17 != null ? oVar17.e(this) : 0.0f;
                    if (pVar.f29455h == null) {
                        pVar.f29455h = new o3.g.a(Math.min(fD5, fD6), Math.min(fE3, fE), Math.abs(fD6 - fD5), Math.abs(fE - fE3));
                    }
                    Path path2 = new Path();
                    path2.moveTo(fD5, fE3);
                    path2.lineTo(fD6, fE);
                    S(pVar);
                    g(pVar);
                    f(pVar, pVar.f29455h);
                    boolean zF10 = F();
                    m(path2);
                    L(pVar);
                    if (zF10) {
                        E(pVar.f29455h);
                    }
                }
            } else if (m0Var instanceof o3.g.z) {
                o3.g.z zVar = (o3.g.z) m0Var;
                U(this.f29526c, zVar);
                if (k() && W()) {
                    g gVar5 = this.f29526c;
                    if (gVar5.f29557c || gVar5.f29556b) {
                        Matrix matrix10 = zVar.f29456n;
                        if (matrix10 != null) {
                            this.f29524a.concat(matrix10);
                        }
                        if (zVar.f29515o.length >= 2) {
                            Path pathA = A(zVar);
                            S(zVar);
                            g(zVar);
                            f(zVar, zVar.f29455h);
                            boolean zF11 = F();
                            if (this.f29526c.f29556b) {
                                l(zVar, pathA);
                            }
                            if (this.f29526c.f29557c) {
                                m(pathA);
                            }
                            L(zVar);
                            if (zF11) {
                                E(zVar.f29455h);
                            }
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.y) {
                o3.g.y yVar = (o3.g.y) m0Var;
                U(this.f29526c, yVar);
                if (k() && W()) {
                    g gVar6 = this.f29526c;
                    if (gVar6.f29557c || gVar6.f29556b) {
                        Matrix matrix11 = yVar.f29456n;
                        if (matrix11 != null) {
                            this.f29524a.concat(matrix11);
                        }
                        if (yVar.f29515o.length >= 2) {
                            Path pathA2 = A(yVar);
                            S(yVar);
                            o3.g.d0.a aVar7 = this.f29526c.f29555a.f29366c;
                            pathA2.setFillType((aVar7 == null || aVar7 != o3.g.d0.a.f29389b) ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                            g(yVar);
                            f(yVar, yVar.f29455h);
                            boolean zF12 = F();
                            if (this.f29526c.f29556b) {
                                l(yVar, pathA2);
                            }
                            if (this.f29526c.f29557c) {
                                m(pathA2);
                            }
                            L(yVar);
                            if (zF12) {
                                E(yVar.f29455h);
                            }
                        }
                    }
                }
            } else if (m0Var instanceof o3.g.v0) {
                o3.g.v0 v0Var = (o3.g.v0) m0Var;
                U(this.f29526c, v0Var);
                if (k()) {
                    Matrix matrix12 = v0Var.f29507r;
                    if (matrix12 != null) {
                        this.f29524a.concat(matrix12);
                    }
                    ArrayList arrayList = v0Var.f29519n;
                    float fD7 = (arrayList == null || arrayList.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29519n.get(0)).d(this);
                    ArrayList arrayList2 = v0Var.f29520o;
                    float fE4 = (arrayList2 == null || arrayList2.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29520o.get(0)).e(this);
                    ArrayList arrayList3 = v0Var.f29521p;
                    float fD8 = (arrayList3 == null || arrayList3.size() == 0) ? 0.0f : ((o3.g.o) v0Var.f29521p.get(0)).d(this);
                    ArrayList arrayList4 = v0Var.f29522q;
                    if (arrayList4 != null && arrayList4.size() != 0) {
                        fE = ((o3.g.o) v0Var.f29522q.get(0)).e(this);
                    }
                    o3.g.d0.f fVarV = v();
                    if (fVarV != o3.g.d0.f.f29407a) {
                        float fD9 = d(v0Var);
                        if (fVarV == o3.g.d0.f.f29408b) {
                            fD9 /= 2.0f;
                        }
                        fD7 -= fD9;
                    }
                    if (v0Var.f29455h == null) {
                        C0293h c0293h = new C0293h(fD7, fE4);
                        n(v0Var, c0293h);
                        RectF rectF = c0293h.f29565c;
                        v0Var.f29455h = new o3.g.a(rectF.left, rectF.top, rectF.width(), c0293h.f29565c.height());
                    }
                    S(v0Var);
                    g(v0Var);
                    f(v0Var, v0Var.f29455h);
                    boolean zF13 = F();
                    n(v0Var, new e(fD7 + fD8, fE4 + fE));
                    if (zF13) {
                        E(v0Var.f29455h);
                    }
                }
            }
        }
        P();
    }

    public final void I(o3.g.g0 g0Var, boolean z10) {
        if (z10) {
            this.f29528e.push(g0Var);
            this.f29529f.push(this.f29524a.getMatrix());
        }
        Iterator<o3.g.m0> it = g0Var.f29436i.iterator();
        while (it.hasNext()) {
            H(it.next());
        }
        if (z10) {
            this.f29528e.pop();
            this.f29529f.pop();
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0028  */
    /* JADX WARN: Code duplicated, block: B:34:0x00ab  */
    public final void J(o3.g gVar, o3.f fVar) {
        boolean z10;
        boolean z11;
        ArrayList arrayList;
        o3.b.p pVar = gVar.f29336b;
        this.f29525b = gVar;
        o3.g.e0 e0Var = gVar.f29335a;
        if (e0Var == null) {
            Log.w("SVGAndroidRenderer", "Nothing to render. Document is empty.");
            return;
        }
        o3.g.a aVar = e0Var.f29492o;
        o3.e eVar = e0Var.f29477n;
        o3.b.p pVar2 = fVar.f29333a;
        if (pVar2 == null) {
            z10 = false;
        } else {
            ArrayList arrayList2 = pVar2.f29301a;
            if ((arrayList2 != null ? arrayList2.size() : 0) > 0) {
                z10 = true;
            } else {
                z10 = false;
            }
        }
        if (z10) {
            pVar.b(fVar.f29333a);
        }
        this.f29526c = new g();
        this.f29527d = new Stack<>();
        T(this.f29526c, o3.g.d0.a());
        g gVar2 = this.f29526c;
        gVar2.f29560f = null;
        gVar2.f29562h = false;
        this.f29527d.push(new g(gVar2));
        this.f29529f = new Stack<>();
        this.f29528e = new Stack<>();
        Boolean bool = e0Var.f29458d;
        if (bool != null) {
            this.f29526c.f29562h = bool.booleanValue();
        }
        Q();
        o3.g.a aVar2 = new o3.g.a(fVar.f29334b);
        o3.g.o oVar = e0Var.f29433r;
        if (oVar != null) {
            aVar2.f29340c = oVar.b(this, aVar2.f29340c);
        }
        o3.g.o oVar2 = e0Var.f29434s;
        if (oVar2 != null) {
            aVar2.f29341d = oVar2.b(this, aVar2.f29341d);
        }
        G(e0Var, aVar2, aVar, eVar);
        P();
        o3.b.p pVar3 = fVar.f29333a;
        if (pVar3 != null) {
            ArrayList arrayList3 = pVar3.f29301a;
            z11 = (arrayList3 != null ? arrayList3.size() : 0) > 0;
        }
        if (!z11 || (arrayList = pVar.f29301a) == null) {
            return;
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            if (((o3.b.o) it.next()).f29300c == o3.b.s.f29309b) {
                it.remove();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0033  */
    /* JADX WARN: Code duplicated, block: B:70:0x010e  */
    public final void K(o3.g.q qVar, b bVar) {
        float fFloatValue;
        float f10;
        float f11;
        float f12;
        Q();
        Float f13 = qVar.u;
        float f14 = 0.0f;
        if (f13 == null) {
            fFloatValue = 0.0f;
        } else if (Float.isNaN(f13.floatValue())) {
            float f15 = bVar.f29540c;
            if (f15 == 0.0f && bVar.f29541d == 0.0f) {
                fFloatValue = 0.0f;
            } else {
                fFloatValue = (float) Math.toDegrees(Math.atan2(bVar.f29541d, f15));
            }
        } else {
            fFloatValue = qVar.u.floatValue();
        }
        float fC = qVar.f29487p ? 1.0f : this.f29526c.f29555a.f29370g.c();
        this.f29526c = t(qVar);
        Matrix matrix = new Matrix();
        matrix.preTranslate(bVar.f29538a, bVar.f29539b);
        matrix.preRotate(fFloatValue);
        matrix.preScale(fC, fC);
        o3.g.o oVar = qVar.f29488q;
        float fD = oVar != null ? oVar.d(this) : 0.0f;
        o3.g.o oVar2 = qVar.f29489r;
        float fE = oVar2 != null ? oVar2.e(this) : 0.0f;
        o3.g.o oVar3 = qVar.f29490s;
        float fD2 = oVar3 != null ? oVar3.d(this) : 3.0f;
        o3.g.o oVar4 = qVar.f29491t;
        float fE2 = oVar4 != null ? oVar4.e(this) : 3.0f;
        o3.g.a aVar = qVar.f29492o;
        Canvas canvas = this.f29524a;
        if (aVar != null) {
            float fMax = fD2 / aVar.f29340c;
            float f16 = fE2 / aVar.f29341d;
            o3.e eVar = qVar.f29477n;
            if (eVar == null) {
                eVar = o3.e.f29317d;
            }
            boolean zEquals = eVar.equals(o3.e.f29316c);
            o3.e.a aVar2 = eVar.f29318a;
            if (!zEquals) {
                fMax = eVar.f29319b == o3.e.b.f29331b ? Math.max(fMax, f16) : Math.min(fMax, f16);
                f16 = fMax;
            }
            matrix.preTranslate((-fD) * fMax, (-fE) * f16);
            canvas.concat(matrix);
            o3.g.a aVar3 = qVar.f29492o;
            float f17 = aVar3.f29340c * fMax;
            float f18 = aVar3.f29341d * f16;
            int iOrdinal = aVar2.ordinal();
            if (iOrdinal == 2) {
                f10 = (fD2 - f17) / 2.0f;
                f11 = 0.0f - f10;
            } else {
                if (iOrdinal != 3) {
                    if (iOrdinal != 5) {
                        if (iOrdinal != 6) {
                            if (iOrdinal != 8) {
                                if (iOrdinal != 9) {
                                    f11 = 0.0f;
                                }
                            }
                        }
                    }
                    f10 = (fD2 - f17) / 2.0f;
                    f11 = 0.0f - f10;
                }
                f10 = fD2 - f17;
                f11 = 0.0f - f10;
            }
            switch (aVar2.ordinal()) {
                case 4:
                case 5:
                case 6:
                    f12 = (fE2 - f18) / 2.0f;
                    f14 = 0.0f - f12;
                    if (!this.f29526c.f29555a.f29383v.booleanValue()) {
                        N(f11, f14, fD2, fE2);
                    }
                    matrix.reset();
                    matrix.preScale(fMax, f16);
                    canvas.concat(matrix);
                    break;
                case 7:
                case 8:
                case 9:
                    f12 = fE2 - f18;
                    f14 = 0.0f - f12;
                    if (!this.f29526c.f29555a.f29383v.booleanValue()) {
                        N(f11, f14, fD2, fE2);
                    }
                    matrix.reset();
                    matrix.preScale(fMax, f16);
                    canvas.concat(matrix);
                    break;
                default:
                    if (!this.f29526c.f29555a.f29383v.booleanValue()) {
                        N(f11, f14, fD2, fE2);
                    }
                    matrix.reset();
                    matrix.preScale(fMax, f16);
                    canvas.concat(matrix);
                    break;
            }
        } else {
            matrix.preTranslate(-fD, -fE);
            canvas.concat(matrix);
            if (!this.f29526c.f29555a.f29383v.booleanValue()) {
                N(0.0f, 0.0f, fD2, fE2);
            }
        }
        boolean zF = F();
        I(qVar, false);
        if (zF) {
            E(qVar.f29455h);
        }
        P();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01df  */
    /* JADX WARN: Code duplicated, block: B:104:0x01d7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x016c  */
    /* JADX WARN: Code duplicated, block: B:83:0x0191  */
    /* JADX WARN: Code duplicated, block: B:85:0x019d  */
    /* JADX WARN: Code duplicated, block: B:87:0x01b6  */
    public final void L(o3.g.k kVar) {
        o3.g.q qVar;
        o3.g.q qVar2;
        o3.g.q qVar3;
        float f10;
        float f11;
        float f12;
        ArrayList arrayList;
        int size;
        b bVar;
        b bVar2;
        int i10;
        b bVar3;
        float f13;
        float f14;
        float f15;
        float f16;
        float f17;
        o3.g.d0 d0Var = this.f29526c.f29555a;
        String str = d0Var.f29385x;
        if (str == null && d0Var.f29386y == null && d0Var.f29387z == null) {
            return;
        }
        if (str == null) {
            qVar = null;
        } else {
            o3.g.k0 k0VarD = kVar.f29467a.d(str);
            if (k0VarD != null) {
                qVar = (o3.g.q) k0VarD;
            } else {
                o("Marker reference '%s' not found", this.f29526c.f29555a.f29385x);
                qVar = null;
            }
        }
        String str2 = this.f29526c.f29555a.f29386y;
        if (str2 == null) {
            qVar2 = null;
        } else {
            o3.g.k0 k0VarD2 = kVar.f29467a.d(str2);
            if (k0VarD2 != null) {
                qVar2 = (o3.g.q) k0VarD2;
            } else {
                o("Marker reference '%s' not found", this.f29526c.f29555a.f29386y);
                qVar2 = null;
            }
        }
        String str3 = this.f29526c.f29555a.f29387z;
        if (str3 == null) {
            qVar3 = null;
        } else {
            o3.g.k0 k0VarD3 = kVar.f29467a.d(str3);
            if (k0VarD3 != null) {
                qVar3 = (o3.g.q) k0VarD3;
            } else {
                o("Marker reference '%s' not found", this.f29526c.f29555a.f29387z);
                qVar3 = null;
            }
        }
        if (kVar instanceof o3.g.u) {
            arrayList = new a(this, ((o3.g.u) kVar).f29501o).f29530a;
        } else {
            if (!(kVar instanceof o3.g.p)) {
                o3.g.y yVar = (o3.g.y) kVar;
                int length = yVar.f29515o.length;
                if (length < 2) {
                    arrayList = null;
                } else {
                    ArrayList arrayList2 = new ArrayList();
                    float[] fArr = yVar.f29515o;
                    b bVar4 = new b(fArr[0], fArr[1], 0.0f, 0.0f);
                    int i11 = 2;
                    float f18 = 0.0f;
                    float f19 = 0.0f;
                    while (true) {
                        f10 = bVar4.f29539b;
                        f11 = 0.0f;
                        f12 = bVar4.f29538a;
                        if (i11 >= length) {
                            break;
                        }
                        float[] fArr2 = yVar.f29515o;
                        float f20 = fArr2[i11];
                        float f21 = fArr2[i11 + 1];
                        bVar4.a(f20, f21);
                        arrayList2.add(bVar4);
                        bVar4 = new b(f20, f21, f20 - f12, f21 - f10);
                        i11 += 2;
                        f19 = f21;
                        f18 = f20;
                    }
                    if (yVar instanceof o3.g.z) {
                        float[] fArr3 = yVar.f29515o;
                        float f22 = fArr3[0];
                        if (f18 != f22) {
                            float f23 = fArr3[1];
                            if (f19 != f23) {
                                bVar4.a(f22, f23);
                                arrayList2.add(bVar4);
                                b bVar5 = new b(f22, f23, f22 - f12, f23 - f10);
                                bVar5.b((b) arrayList2.get(0));
                                arrayList2.add(bVar5);
                                arrayList2.set(0, bVar5);
                            }
                        }
                    } else {
                        arrayList2.add(bVar4);
                    }
                    arrayList = arrayList2;
                }
                if (arrayList == null && (size = arrayList.size()) != 0) {
                    o3.g.d0 d0Var2 = this.f29526c.f29555a;
                    d0Var2.f29387z = null;
                    d0Var2.f29386y = null;
                    d0Var2.f29385x = null;
                    if (qVar != null) {
                        K(qVar, (b) arrayList.get(0));
                    }
                    if (qVar2 != null && arrayList.size() > 2) {
                        bVar = (b) arrayList.get(0);
                        bVar2 = (b) arrayList.get(1);
                        i10 = 1;
                        while (i10 < size - 1) {
                            i10++;
                            bVar3 = (b) arrayList.get(i10);
                            if (bVar2.f29542e) {
                                f13 = bVar2.f29540c;
                                f14 = bVar2.f29541d;
                                f15 = bVar2.f29538a;
                                float f24 = f15 - bVar.f29538a;
                                f16 = bVar2.f29539b;
                                f17 = ((f16 - bVar.f29539b) * f14) + (f24 * f13);
                                if (f17 == f11) {
                                    f17 = ((bVar3.f29538a - f15) * f13) + ((bVar3.f29539b - f16) * f14);
                                }
                                if (f17 <= f11 && (f17 != f11 || (f13 <= f11 && f14 < f11))) {
                                    bVar2.f29540c = -f13;
                                    bVar2.f29541d = -f14;
                                }
                            }
                            K(qVar2, bVar2);
                            bVar = bVar2;
                            bVar2 = bVar3;
                        }
                    }
                    if (qVar3 != null) {
                        K(qVar3, (b) arrayList.get(size - 1));
                    }
                }
                return;
            }
            o3.g.p pVar = (o3.g.p) kVar;
            o3.g.o oVar = pVar.f29478o;
            float fD = oVar != null ? oVar.d(this) : 0.0f;
            o3.g.o oVar2 = pVar.f29479p;
            float fE = oVar2 != null ? oVar2.e(this) : 0.0f;
            o3.g.o oVar3 = pVar.f29480q;
            float fD2 = oVar3 != null ? oVar3.d(this) : 0.0f;
            o3.g.o oVar4 = pVar.f29481r;
            float fE2 = oVar4 != null ? oVar4.e(this) : 0.0f;
            ArrayList arrayList3 = new ArrayList(2);
            float f25 = fD2 - fD;
            float f26 = fE2 - fE;
            arrayList3.add(new b(fD, fE, f25, f26));
            arrayList3.add(new b(fD2, fE2, f25, f26));
            arrayList = arrayList3;
        }
        f11 = 0.0f;
        if (arrayList == null) {
            return;
        }
        o3.g.d0 d0Var3 = this.f29526c.f29555a;
        d0Var3.f29387z = null;
        d0Var3.f29386y = null;
        d0Var3.f29385x = null;
        if (qVar != null) {
            K(qVar, (b) arrayList.get(0));
        }
        if (qVar2 != null) {
            bVar = (b) arrayList.get(0);
            bVar2 = (b) arrayList.get(1);
            i10 = 1;
            while (i10 < size - 1) {
                i10++;
                bVar3 = (b) arrayList.get(i10);
                if (bVar2.f29542e) {
                    f13 = bVar2.f29540c;
                    f14 = bVar2.f29541d;
                    f15 = bVar2.f29538a;
                    float f27 = f15 - bVar.f29538a;
                    f16 = bVar2.f29539b;
                    f17 = ((f16 - bVar.f29539b) * f14) + (f27 * f13);
                    if (f17 == f11) {
                        f17 = ((bVar3.f29538a - f15) * f13) + ((bVar3.f29539b - f16) * f14);
                    }
                    if (f17 <= f11) {
                        bVar2.f29540c = -f13;
                        bVar2.f29541d = -f14;
                    }
                }
                K(qVar2, bVar2);
                bVar = bVar2;
                bVar2 = bVar3;
            }
        }
        if (qVar3 != null) {
            K(qVar3, (b) arrayList.get(size - 1));
        }
    }

    public final void M(o3.g.r rVar, o3.g.a aVar) {
        float fD;
        float fE;
        Boolean bool = rVar.f29493n;
        if (bool == null || !bool.booleanValue()) {
            o3.g.o oVar = rVar.f29495p;
            float fB = oVar != null ? oVar.b(this, 1.0f) : 1.2f;
            o3.g.o oVar2 = rVar.f29496q;
            float fB2 = oVar2 != null ? oVar2.b(this, 1.0f) : 1.2f;
            fD = fB * aVar.f29340c;
            fE = fB2 * aVar.f29341d;
        } else {
            o3.g.o oVar3 = rVar.f29495p;
            fD = oVar3 != null ? oVar3.d(this) : aVar.f29340c;
            o3.g.o oVar4 = rVar.f29496q;
            fE = oVar4 != null ? oVar4.e(this) : aVar.f29341d;
        }
        if (fD == 0.0f || fE == 0.0f) {
            return;
        }
        Q();
        g gVarT = t(rVar);
        this.f29526c = gVarT;
        gVarT.f29555a.f29375m = Float.valueOf(1.0f);
        boolean zF = F();
        Canvas canvas = this.f29524a;
        canvas.save();
        Boolean bool2 = rVar.f29494o;
        if (bool2 != null && !bool2.booleanValue()) {
            canvas.translate(aVar.f29338a, aVar.f29339b);
            canvas.scale(aVar.f29340c, aVar.f29341d);
        }
        I(rVar, false);
        canvas.restore();
        if (zF) {
            E(aVar);
        }
        P();
    }

    public final void N(float f10, float f11, float f12, float f13) {
        float fD = f12 + f10;
        float fE = f13 + f11;
        o3.g.b bVar = this.f29526c.f29555a.f29384w;
        if (bVar != null) {
            f10 += bVar.f29351d.d(this);
            f11 += this.f29526c.f29555a.f29384w.f29348a.e(this);
            fD -= this.f29526c.f29555a.f29384w.f29349b.d(this);
            fE -= this.f29526c.f29555a.f29384w.f29350c.e(this);
        }
        this.f29524a.clipRect(f10, f11, fD, fE);
    }

    public final void P() {
        this.f29524a.restore();
        this.f29526c = this.f29527d.pop();
    }

    public final void Q() {
        this.f29524a.save();
        this.f29527d.push(this.f29526c);
        this.f29526c = new g(this.f29526c);
    }

    public final String R(String str, boolean z10, boolean z11) {
        if (this.f29526c.f29562h) {
            return str.replaceAll("[\\n\\t]", " ");
        }
        String strReplaceAll = str.replaceAll("\\n", "").replaceAll("\\t", " ");
        if (z10) {
            strReplaceAll = strReplaceAll.replaceAll("^\\s+", "");
        }
        if (z11) {
            strReplaceAll = strReplaceAll.replaceAll("\\s+$", "");
        }
        return strReplaceAll.replaceAll("\\s{2,}", " ");
    }

    public final void S(o3.g.j0 j0Var) {
        if (j0Var.f29468b == null || j0Var.f29455h == null) {
            return;
        }
        Matrix matrix = new Matrix();
        if (this.f29529f.peek().invert(matrix)) {
            o3.g.a aVar = j0Var.f29455h;
            float f10 = aVar.f29338a;
            float f11 = aVar.f29339b;
            float fA = aVar.a();
            o3.g.a aVar2 = j0Var.f29455h;
            float f12 = aVar2.f29339b;
            float fA2 = aVar2.a();
            float fB = j0Var.f29455h.b();
            o3.g.a aVar3 = j0Var.f29455h;
            float[] fArr = {f10, f11, fA, f12, fA2, fB, aVar3.f29338a, aVar3.b()};
            matrix.preConcat(this.f29524a.getMatrix());
            matrix.mapPoints(fArr);
            float f13 = fArr[0];
            float f14 = fArr[1];
            RectF rectF = new RectF(f13, f14, f13, f14);
            for (int i10 = 2; i10 <= 6; i10 += 2) {
                float f15 = fArr[i10];
                if (f15 < rectF.left) {
                    rectF.left = f15;
                }
                if (f15 > rectF.right) {
                    rectF.right = f15;
                }
                float f16 = fArr[i10 + 1];
                if (f16 < rectF.top) {
                    rectF.top = f16;
                }
                if (f16 > rectF.bottom) {
                    rectF.bottom = f16;
                }
            }
            o3.g.j0 j0Var2 = (o3.g.j0) this.f29528e.peek();
            o3.g.a aVar4 = j0Var2.f29455h;
            if (aVar4 == null) {
                float f17 = rectF.left;
                float f18 = rectF.top;
                j0Var2.f29455h = new o3.g.a(f17, f18, rectF.right - f17, rectF.bottom - f18);
                return;
            }
            float f19 = rectF.left;
            float f20 = rectF.top;
            float f21 = rectF.right - f19;
            float f22 = rectF.bottom - f20;
            if (f19 < aVar4.f29338a) {
                aVar4.f29338a = f19;
            }
            if (f20 < aVar4.f29339b) {
                aVar4.f29339b = f20;
            }
            if (f19 + f21 > aVar4.a()) {
                aVar4.f29340c = (f19 + f21) - aVar4.f29338a;
            }
            if (f20 + f22 > aVar4.b()) {
                aVar4.f29341d = (f20 + f22) - aVar4.f29339b;
            }
        }
    }

    public final void T(g gVar, o3.g.d0 d0Var) {
        if (x(d0Var, 4096L)) {
            gVar.f29555a.f29376n = d0Var.f29376n;
        }
        if (x(d0Var, 2048L)) {
            gVar.f29555a.f29375m = d0Var.f29375m;
        }
        boolean zX = x(d0Var, 1L);
        o3.g.e eVar = o3.g.e.f29429c;
        if (zX) {
            gVar.f29555a.f29365b = d0Var.f29365b;
            o3.g.n0 n0Var = d0Var.f29365b;
            gVar.f29556b = (n0Var == null || n0Var == eVar) ? false : true;
        }
        if (x(d0Var, 4L)) {
            gVar.f29555a.f29367d = d0Var.f29367d;
        }
        if (x(d0Var, 6149L)) {
            O(gVar, true, gVar.f29555a.f29365b);
        }
        if (x(d0Var, 2L)) {
            gVar.f29555a.f29366c = d0Var.f29366c;
        }
        if (x(d0Var, 8L)) {
            gVar.f29555a.f29368e = d0Var.f29368e;
            o3.g.n0 n0Var2 = d0Var.f29368e;
            gVar.f29557c = (n0Var2 == null || n0Var2 == eVar) ? false : true;
        }
        if (x(d0Var, 16L)) {
            gVar.f29555a.f29369f = d0Var.f29369f;
        }
        if (x(d0Var, 6168L)) {
            O(gVar, false, gVar.f29555a.f29368e);
        }
        if (x(d0Var, 34359738368L)) {
            gVar.f29555a.L = d0Var.L;
        }
        if (x(d0Var, 32L)) {
            o3.g.d0 d0Var2 = gVar.f29555a;
            o3.g.o oVar = d0Var.f29370g;
            d0Var2.f29370g = oVar;
            gVar.f29559e.setStrokeWidth(oVar.a(this));
        }
        if (x(d0Var, 64L)) {
            o3.g.d0 d0Var3 = gVar.f29555a;
            Paint paint = gVar.f29559e;
            d0Var3.f29371h = d0Var.f29371h;
            int iOrdinal = d0Var.f29371h.ordinal();
            if (iOrdinal == 0) {
                paint.setStrokeCap(Paint.Cap.BUTT);
            } else if (iOrdinal == 1) {
                paint.setStrokeCap(Paint.Cap.ROUND);
            } else if (iOrdinal == 2) {
                paint.setStrokeCap(Paint.Cap.SQUARE);
            }
        }
        if (x(d0Var, 128L)) {
            o3.g.d0 d0Var4 = gVar.f29555a;
            Paint paint2 = gVar.f29559e;
            d0Var4.f29372i = d0Var.f29372i;
            int iOrdinal2 = d0Var.f29372i.ordinal();
            if (iOrdinal2 == 0) {
                paint2.setStrokeJoin(Paint.Join.MITER);
            } else if (iOrdinal2 == 1) {
                paint2.setStrokeJoin(Paint.Join.ROUND);
            } else if (iOrdinal2 == 2) {
                paint2.setStrokeJoin(Paint.Join.BEVEL);
            }
        }
        if (x(d0Var, 256L)) {
            gVar.f29555a.j = d0Var.j;
            gVar.f29559e.setStrokeMiter(d0Var.j.floatValue());
        }
        if (x(d0Var, 512L)) {
            gVar.f29555a.f29373k = d0Var.f29373k;
        }
        if (x(d0Var, 1024L)) {
            gVar.f29555a.f29374l = d0Var.f29374l;
        }
        Typeface typefaceH = null;
        if (x(d0Var, 1536L)) {
            o3.g.d0 d0Var5 = gVar.f29555a;
            Paint paint3 = gVar.f29559e;
            o3.g.o[] oVarArr = d0Var5.f29373k;
            if (oVarArr == null) {
                paint3.setPathEffect(null);
            } else {
                int length = oVarArr.length;
                int i10 = length % 2 == 0 ? length : length * 2;
                float[] fArr = new float[i10];
                float f10 = 0.0f;
                for (int i11 = 0; i11 < i10; i11++) {
                    float fA = d0Var5.f29373k[i11 % length].a(this);
                    fArr[i11] = fA;
                    f10 += fA;
                }
                if (f10 == 0.0f) {
                    paint3.setPathEffect(null);
                } else {
                    float fA2 = d0Var5.f29374l.a(this);
                    if (fA2 < 0.0f) {
                        fA2 = (fA2 % f10) + f10;
                    }
                    paint3.setPathEffect(new DashPathEffect(fArr, fA2));
                }
            }
        }
        if (x(d0Var, 16384L)) {
            float textSize = this.f29526c.f29558d.getTextSize();
            gVar.f29555a.f29378p = d0Var.f29378p;
            gVar.f29558d.setTextSize(d0Var.f29378p.b(this, textSize));
            gVar.f29559e.setTextSize(d0Var.f29378p.b(this, textSize));
        }
        if (x(d0Var, 8192L)) {
            gVar.f29555a.f29377o = d0Var.f29377o;
        }
        if (x(d0Var, 32768L)) {
            if (d0Var.f29379q.intValue() == -1 && gVar.f29555a.f29379q.intValue() > 100) {
                o3.g.d0 d0Var6 = gVar.f29555a;
                d0Var6.f29379q = Integer.valueOf(d0Var6.f29379q.intValue() - 100);
            } else if (d0Var.f29379q.intValue() != 1 || gVar.f29555a.f29379q.intValue() >= 900) {
                gVar.f29555a.f29379q = d0Var.f29379q;
            } else {
                o3.g.d0 d0Var7 = gVar.f29555a;
                d0Var7.f29379q = Integer.valueOf(d0Var7.f29379q.intValue() + 100);
            }
        }
        if (x(d0Var, 65536L)) {
            gVar.f29555a.f29380r = d0Var.f29380r;
        }
        if (x(d0Var, 106496L)) {
            o3.g.d0 d0Var8 = gVar.f29555a;
            ArrayList arrayList = d0Var8.f29377o;
            if (arrayList != null && this.f29525b != null) {
                int size = arrayList.size();
                int i12 = 0;
                while (i12 < size) {
                    Object obj = arrayList.get(i12);
                    i12++;
                    typefaceH = h((String) obj, d0Var8.f29379q, d0Var8.f29380r);
                    if (typefaceH != null) {
                        break;
                    }
                }
            }
            if (typefaceH == null) {
                typefaceH = h("serif", d0Var8.f29379q, d0Var8.f29380r);
            }
            gVar.f29558d.setTypeface(typefaceH);
            gVar.f29559e.setTypeface(typefaceH);
        }
        if (x(d0Var, 131072L)) {
            o3.g.d0 d0Var9 = gVar.f29555a;
            Paint paint4 = gVar.f29559e;
            Paint paint5 = gVar.f29558d;
            d0Var9.f29381s = d0Var.f29381s;
            o3.g.d0.EnumC0291g enumC0291g = d0Var.f29381s;
            o3.g.d0.EnumC0291g enumC0291g2 = o3.g.d0.EnumC0291g.f29414d;
            paint5.setStrikeThruText(enumC0291g == enumC0291g2);
            o3.g.d0.EnumC0291g enumC0291g3 = d0Var.f29381s;
            o3.g.d0.EnumC0291g enumC0291g4 = o3.g.d0.EnumC0291g.f29412b;
            paint5.setUnderlineText(enumC0291g3 == enumC0291g4);
            paint4.setStrikeThruText(d0Var.f29381s == enumC0291g2);
            paint4.setUnderlineText(d0Var.f29381s == enumC0291g4);
        }
        if (x(d0Var, 68719476736L)) {
            gVar.f29555a.f29382t = d0Var.f29382t;
        }
        if (x(d0Var, 262144L)) {
            gVar.f29555a.u = d0Var.u;
        }
        if (x(d0Var, 524288L)) {
            gVar.f29555a.f29383v = d0Var.f29383v;
        }
        if (x(d0Var, 2097152L)) {
            gVar.f29555a.f29385x = d0Var.f29385x;
        }
        if (x(d0Var, 4194304L)) {
            gVar.f29555a.f29386y = d0Var.f29386y;
        }
        if (x(d0Var, 8388608L)) {
            gVar.f29555a.f29387z = d0Var.f29387z;
        }
        if (x(d0Var, 16777216L)) {
            gVar.f29555a.A = d0Var.A;
        }
        if (x(d0Var, 33554432L)) {
            gVar.f29555a.B = d0Var.B;
        }
        if (x(d0Var, 1048576L)) {
            gVar.f29555a.f29384w = d0Var.f29384w;
        }
        if (x(d0Var, 268435456L)) {
            gVar.f29555a.E = d0Var.E;
        }
        if (x(d0Var, 536870912L)) {
            gVar.f29555a.F = d0Var.F;
        }
        if (x(d0Var, aw.cN)) {
            gVar.f29555a.G = d0Var.G;
        }
        if (x(d0Var, 67108864L)) {
            gVar.f29555a.C = d0Var.C;
        }
        if (x(d0Var, 134217728L)) {
            gVar.f29555a.D = d0Var.D;
        }
        if (x(d0Var, 8589934592L)) {
            gVar.f29555a.J = d0Var.J;
        }
        if (x(d0Var, 17179869184L)) {
            gVar.f29555a.K = d0Var.K;
        }
        if (x(d0Var, 137438953472L)) {
            gVar.f29555a.M = d0Var.M;
        }
    }

    public final void U(g gVar, o3.g.k0 k0Var) {
        int i10 = 0;
        boolean z10 = k0Var.f29468b == null;
        o3.g.d0 d0Var = gVar.f29555a;
        Float fValueOf = Float.valueOf(1.0f);
        Boolean bool = Boolean.TRUE;
        d0Var.A = bool;
        if (!z10) {
            bool = Boolean.FALSE;
        }
        d0Var.f29383v = bool;
        d0Var.f29384w = null;
        d0Var.E = null;
        d0Var.f29375m = fValueOf;
        d0Var.C = o3.g.e.f29428b;
        d0Var.D = fValueOf;
        d0Var.G = null;
        d0Var.H = null;
        d0Var.I = fValueOf;
        d0Var.J = null;
        d0Var.K = fValueOf;
        d0Var.L = o3.g.d0.i.f29420a;
        o3.g.d0 d0Var2 = k0Var.f29459e;
        if (d0Var2 != null) {
            T(gVar, d0Var2);
        }
        ArrayList arrayList = this.f29525b.f29336b.f29301a;
        if (arrayList != null && !arrayList.isEmpty()) {
            ArrayList arrayList2 = this.f29525b.f29336b.f29301a;
            int size = arrayList2.size();
            while (i10 < size) {
                Object obj = arrayList2.get(i10);
                i10++;
                o3.b.o oVar = (o3.b.o) obj;
                if (o3.b.g(oVar.f29298a, k0Var)) {
                    T(gVar, oVar.f29299b);
                }
            }
        }
        o3.g.d0 d0Var3 = k0Var.f29460f;
        if (d0Var3 != null) {
            T(gVar, d0Var3);
        }
    }

    public final void V() {
        int i10;
        o3.g.d0 d0Var = this.f29526c.f29555a;
        o3.g.n0 n0Var = d0Var.J;
        if (n0Var instanceof o3.g.e) {
            i10 = ((o3.g.e) n0Var).f29430a;
        } else if (!(n0Var instanceof o3.g.f)) {
            return;
        } else {
            i10 = d0Var.f29376n.f29430a;
        }
        Float f10 = d0Var.K;
        if (f10 != null) {
            i10 = i(i10, f10.floatValue());
        }
        this.f29524a.drawColor(i10);
    }

    public final boolean W() {
        Boolean bool = this.f29526c.f29555a.B;
        if (bool != null) {
            return bool.booleanValue();
        }
        return true;
    }

    @TargetApi(19)
    public final Path b(o3.g.j0 j0Var, o3.g.a aVar) {
        Path pathD;
        o3.g.k0 k0VarD = j0Var.f29467a.d(this.f29526c.f29555a.E);
        if (k0VarD == null) {
            o("ClipPath reference '%s' not found", this.f29526c.f29555a.E);
            return null;
        }
        o3.g.d dVar = (o3.g.d) k0VarD;
        this.f29527d.push(this.f29526c);
        this.f29526c = t(dVar);
        Boolean bool = dVar.f29363o;
        boolean z10 = bool == null || bool.booleanValue();
        Matrix matrix = new Matrix();
        if (!z10) {
            matrix.preTranslate(aVar.f29338a, aVar.f29339b);
            matrix.preScale(aVar.f29340c, aVar.f29341d);
        }
        Matrix matrix2 = dVar.f29462n;
        if (matrix2 != null) {
            matrix.preConcat(matrix2);
        }
        Path path = new Path();
        for (o3.g.m0 m0Var : dVar.f29436i) {
            if ((m0Var instanceof o3.g.j0) && (pathD = D((o3.g.j0) m0Var, true)) != null) {
                path.op(pathD, Path.Op.UNION);
            }
        }
        if (this.f29526c.f29555a.E != null) {
            if (dVar.f29455h == null) {
                dVar.f29455h = c(path);
            }
            Path pathB = b(dVar, dVar.f29455h);
            if (pathB != null) {
                path.op(pathB, Path.Op.INTERSECT);
            }
        }
        path.transform(matrix);
        this.f29526c = this.f29527d.pop();
        return path;
    }

    public final float d(o3.g.x0 x0Var) {
        j jVar = new j();
        n(x0Var, jVar);
        return jVar.f29567a;
    }

    public final void f(o3.g.j0 j0Var, o3.g.a aVar) {
        Path pathB;
        if (this.f29526c.f29555a.E == null || (pathB = b(j0Var, aVar)) == null) {
            return;
        }
        this.f29524a.clipPath(pathB);
    }

    public final void g(o3.g.j0 j0Var) {
        o3.g.n0 n0Var = this.f29526c.f29555a.f29365b;
        if (n0Var instanceof o3.g.t) {
            j(true, j0Var.f29455h, (o3.g.t) n0Var);
        }
        o3.g.n0 n0Var2 = this.f29526c.f29555a.f29368e;
        if (n0Var2 instanceof o3.g.t) {
            j(false, j0Var.f29455h, (o3.g.t) n0Var2);
        }
    }

    public final void j(boolean z10, o3.g.a aVar, o3.g.t tVar) {
        float fB;
        float f10;
        float fB2;
        float f11;
        float fB3;
        float f12;
        float fB4;
        float f13;
        int i10;
        o3.g.k0 k0VarD = this.f29525b.d(tVar.f29497a);
        if (k0VarD == null) {
            o("%s reference '%s' not found", z10 ? "Fill" : "Stroke", tVar.f29497a);
            o3.g.n0 n0Var = tVar.f29498b;
            if (n0Var != null) {
                O(this.f29526c, z10, n0Var);
                return;
            } else if (z10) {
                this.f29526c.f29556b = false;
                return;
            } else {
                this.f29526c.f29557c = false;
                return;
            }
        }
        boolean z11 = k0VarD instanceof o3.g.l0;
        o3.g.j jVar = o3.g.j.f29453b;
        o3.g.j jVar2 = o3.g.j.f29452a;
        o3.g.e eVar = o3.g.e.f29428b;
        if (z11) {
            o3.g.l0 l0Var = (o3.g.l0) k0VarD;
            String str = l0Var.f29451l;
            if (str != null) {
                q(l0Var, str);
            }
            Boolean bool = l0Var.f29449i;
            boolean z12 = bool != null && bool.booleanValue();
            g gVar = this.f29526c;
            Paint paint = z10 ? gVar.f29558d : gVar.f29559e;
            if (z12) {
                g gVar2 = this.f29526c;
                f11 = 256.0f;
                o3.g.a aVar2 = gVar2.f29561g;
                if (aVar2 == null) {
                    aVar2 = gVar2.f29560f;
                }
                o3.g.o oVar = l0Var.f29463m;
                float fD = oVar != null ? oVar.d(this) : 0.0f;
                o3.g.o oVar2 = l0Var.f29464n;
                fB3 = oVar2 != null ? oVar2.e(this) : 0.0f;
                o3.g.o oVar3 = l0Var.f29465o;
                float fD2 = oVar3 != null ? oVar3.d(this) : aVar2.f29340c;
                o3.g.o oVar4 = l0Var.f29466p;
                f13 = fD2;
                fB4 = oVar4 != null ? oVar4.e(this) : 0.0f;
                f12 = fD;
            } else {
                f11 = 256.0f;
                o3.g.o oVar5 = l0Var.f29463m;
                float fB5 = oVar5 != null ? oVar5.b(this, 1.0f) : 0.0f;
                o3.g.o oVar6 = l0Var.f29464n;
                fB3 = oVar6 != null ? oVar6.b(this, 1.0f) : 0.0f;
                o3.g.o oVar7 = l0Var.f29465o;
                float fB6 = oVar7 != null ? oVar7.b(this, 1.0f) : 1.0f;
                o3.g.o oVar8 = l0Var.f29466p;
                f12 = fB5;
                fB4 = oVar8 != null ? oVar8.b(this, 1.0f) : 0.0f;
                f13 = fB6;
            }
            float f14 = fB3;
            Q();
            this.f29526c = t(l0Var);
            Matrix matrix = new Matrix();
            if (!z12) {
                matrix.preTranslate(aVar.f29338a, aVar.f29339b);
                matrix.preScale(aVar.f29340c, aVar.f29341d);
            }
            Matrix matrix2 = l0Var.j;
            if (matrix2 != null) {
                matrix.preConcat(matrix2);
            }
            int size = l0Var.f29448h.size();
            if (size == 0) {
                P();
                if (z10) {
                    this.f29526c.f29556b = false;
                    return;
                } else {
                    this.f29526c.f29557c = false;
                    return;
                }
            }
            int[] iArr = new int[size];
            float[] fArr = new float[size];
            Iterator<o3.g.m0> it = l0Var.f29448h.iterator();
            float f15 = -1.0f;
            int i11 = 0;
            while (it.hasNext()) {
                o3.g.c0 c0Var = (o3.g.c0) it.next();
                Float f16 = c0Var.f29356h;
                float fFloatValue = f16 != null ? f16.floatValue() : 0.0f;
                if (i11 == 0 || fFloatValue >= f15) {
                    fArr[i11] = fFloatValue;
                    f15 = fFloatValue;
                } else {
                    fArr[i11] = f15;
                }
                Q();
                U(this.f29526c, c0Var);
                o3.g.d0 d0Var = this.f29526c.f29555a;
                o3.g.e eVar2 = (o3.g.e) d0Var.C;
                if (eVar2 == null) {
                    eVar2 = eVar;
                }
                iArr[i11] = i(eVar2.f29430a, d0Var.D.floatValue());
                i11++;
                P();
            }
            if ((f12 == f13 && f14 == fB4) || size == 1) {
                P();
                paint.setColor(iArr[size - 1]);
                return;
            }
            Shader.TileMode tileMode = Shader.TileMode.CLAMP;
            o3.g.j jVar3 = l0Var.f29450k;
            if (jVar3 != null) {
                if (jVar3 == jVar2) {
                    tileMode = Shader.TileMode.MIRROR;
                } else if (jVar3 == jVar) {
                    tileMode = Shader.TileMode.REPEAT;
                }
            }
            Shader.TileMode tileMode2 = tileMode;
            P();
            LinearGradient linearGradient = new LinearGradient(f12, f14, f13, fB4, iArr, fArr, tileMode2);
            linearGradient.setLocalMatrix(matrix);
            paint.setShader(linearGradient);
            int iFloatValue = (int) (this.f29526c.f29555a.f29367d.floatValue() * f11);
            if (iFloatValue < 0) {
                i10 = 0;
            } else {
                i10 = iFloatValue > 255 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : iFloatValue;
            }
            paint.setAlpha(i10);
            return;
        }
        if (!(k0VarD instanceof o3.g.p0)) {
            if (k0VarD instanceof o3.g.b0) {
                o3.g.b0 b0Var = (o3.g.b0) k0VarD;
                if (z10) {
                    if (x(b0Var.f29459e, 2147483648L)) {
                        g gVar3 = this.f29526c;
                        o3.g.d0 d0Var2 = gVar3.f29555a;
                        o3.g.n0 n0Var2 = b0Var.f29459e.H;
                        d0Var2.f29365b = n0Var2;
                        gVar3.f29556b = n0Var2 != null;
                    }
                    if (x(b0Var.f29459e, 4294967296L)) {
                        this.f29526c.f29555a.f29367d = b0Var.f29459e.I;
                    }
                    if (x(b0Var.f29459e, 6442450944L)) {
                        g gVar4 = this.f29526c;
                        O(gVar4, z10, gVar4.f29555a.f29365b);
                        return;
                    }
                    return;
                }
                if (x(b0Var.f29459e, 2147483648L)) {
                    g gVar5 = this.f29526c;
                    o3.g.d0 d0Var3 = gVar5.f29555a;
                    o3.g.n0 n0Var3 = b0Var.f29459e.H;
                    d0Var3.f29368e = n0Var3;
                    gVar5.f29557c = n0Var3 != null;
                }
                if (x(b0Var.f29459e, 4294967296L)) {
                    this.f29526c.f29555a.f29369f = b0Var.f29459e.I;
                }
                if (x(b0Var.f29459e, 6442450944L)) {
                    g gVar6 = this.f29526c;
                    O(gVar6, z10, gVar6.f29555a.f29368e);
                    return;
                }
                return;
            }
            return;
        }
        o3.g.p0 p0Var = (o3.g.p0) k0VarD;
        String str2 = p0Var.f29451l;
        if (str2 != null) {
            q(p0Var, str2);
        }
        Boolean bool2 = p0Var.f29449i;
        boolean z13 = bool2 != null && bool2.booleanValue();
        g gVar7 = this.f29526c;
        Paint paint2 = z10 ? gVar7.f29558d : gVar7.f29559e;
        if (z13) {
            o3.g.o oVar9 = new o3.g.o(50.0f, o3.g.c1.f29361e);
            o3.g.o oVar10 = p0Var.f29482m;
            float fD3 = oVar10 != null ? oVar10.d(this) : oVar9.d(this);
            o3.g.o oVar11 = p0Var.f29483n;
            fB = oVar11 != null ? oVar11.e(this) : oVar9.e(this);
            o3.g.o oVar12 = p0Var.f29484o;
            fB2 = oVar12 != null ? oVar12.a(this) : oVar9.a(this);
            f10 = fD3;
        } else {
            o3.g.o oVar13 = p0Var.f29482m;
            float fB7 = oVar13 != null ? oVar13.b(this, 1.0f) : 0.5f;
            o3.g.o oVar14 = p0Var.f29483n;
            fB = oVar14 != null ? oVar14.b(this, 1.0f) : 0.5f;
            o3.g.o oVar15 = p0Var.f29484o;
            f10 = fB7;
            fB2 = oVar15 != null ? oVar15.b(this, 1.0f) : 0.5f;
        }
        float f17 = fB;
        Q();
        this.f29526c = t(p0Var);
        Matrix matrix3 = new Matrix();
        if (!z13) {
            matrix3.preTranslate(aVar.f29338a, aVar.f29339b);
            matrix3.preScale(aVar.f29340c, aVar.f29341d);
        }
        Matrix matrix4 = p0Var.j;
        if (matrix4 != null) {
            matrix3.preConcat(matrix4);
        }
        int size2 = p0Var.f29448h.size();
        if (size2 == 0) {
            P();
            if (z10) {
                this.f29526c.f29556b = false;
                return;
            } else {
                this.f29526c.f29557c = false;
                return;
            }
        }
        int[] iArr2 = new int[size2];
        float[] fArr2 = new float[size2];
        Iterator<o3.g.m0> it2 = p0Var.f29448h.iterator();
        int i12 = 0;
        float f18 = -1.0f;
        while (it2.hasNext()) {
            o3.g.c0 c0Var2 = (o3.g.c0) it2.next();
            Float f19 = c0Var2.f29356h;
            float fFloatValue2 = f19 != null ? f19.floatValue() : 0.0f;
            if (i12 == 0 || fFloatValue2 >= f18) {
                fArr2[i12] = fFloatValue2;
                f18 = fFloatValue2;
            } else {
                fArr2[i12] = f18;
            }
            Q();
            U(this.f29526c, c0Var2);
            o3.g.d0 d0Var4 = this.f29526c.f29555a;
            o3.g.e eVar3 = (o3.g.e) d0Var4.C;
            if (eVar3 == null) {
                eVar3 = eVar;
            }
            iArr2[i12] = i(eVar3.f29430a, d0Var4.D.floatValue());
            i12++;
            P();
        }
        if (fB2 == 0.0f || size2 == 1) {
            P();
            paint2.setColor(iArr2[size2 - 1]);
            return;
        }
        Shader.TileMode tileMode3 = Shader.TileMode.CLAMP;
        o3.g.j jVar4 = p0Var.f29450k;
        if (jVar4 != null) {
            if (jVar4 == jVar2) {
                tileMode3 = Shader.TileMode.MIRROR;
            } else if (jVar4 == jVar) {
                tileMode3 = Shader.TileMode.REPEAT;
            }
        }
        Shader.TileMode tileMode4 = tileMode3;
        P();
        RadialGradient radialGradient = new RadialGradient(f10, f17, fB2, iArr2, fArr2, tileMode4);
        radialGradient.setLocalMatrix(matrix3);
        paint2.setShader(radialGradient);
        int iFloatValue2 = (int) (this.f29526c.f29555a.f29367d.floatValue() * 256.0f);
        if (iFloatValue2 < 0) {
            iFloatValue2 = 0;
        } else if (iFloatValue2 > 255) {
            iFloatValue2 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
        }
        paint2.setAlpha(iFloatValue2);
    }

    public final boolean k() {
        Boolean bool = this.f29526c.f29555a.A;
        if (bool != null) {
            return bool.booleanValue();
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:79:0x0175  */
    public final void l(o3.g.j0 j0Var, Path path) {
        float fD;
        float fE;
        float fE2;
        float fD2;
        o3.g.n0 n0Var = this.f29526c.f29555a.f29365b;
        boolean z10 = n0Var instanceof o3.g.t;
        Canvas canvas = this.f29524a;
        if (z10) {
            o3.g.k0 k0VarD = this.f29525b.d(((o3.g.t) n0Var).f29497a);
            if (k0VarD instanceof o3.g.x) {
                o3.g.x xVar = (o3.g.x) k0VarD;
                Boolean bool = xVar.f29508p;
                boolean z11 = bool != null && bool.booleanValue();
                String str = xVar.f29514w;
                if (str != null) {
                    s(xVar, str);
                }
                if (z11) {
                    o3.g.o oVar = xVar.f29511s;
                    fD = oVar != null ? oVar.d(this) : 0.0f;
                    o3.g.o oVar2 = xVar.f29512t;
                    fE2 = oVar2 != null ? oVar2.e(this) : 0.0f;
                    o3.g.o oVar3 = xVar.u;
                    fD2 = oVar3 != null ? oVar3.d(this) : 0.0f;
                    o3.g.o oVar4 = xVar.f29513v;
                    fE = oVar4 != null ? oVar4.e(this) : 0.0f;
                } else {
                    o3.g.o oVar5 = xVar.f29511s;
                    float fB = oVar5 != null ? oVar5.b(this, 1.0f) : 0.0f;
                    o3.g.o oVar6 = xVar.f29512t;
                    float fB2 = oVar6 != null ? oVar6.b(this, 1.0f) : 0.0f;
                    o3.g.o oVar7 = xVar.u;
                    float fB3 = oVar7 != null ? oVar7.b(this, 1.0f) : 0.0f;
                    o3.g.o oVar8 = xVar.f29513v;
                    float fB4 = oVar8 != null ? oVar8.b(this, 1.0f) : 0.0f;
                    o3.g.a aVar = j0Var.f29455h;
                    float f10 = aVar.f29338a;
                    float f11 = aVar.f29340c;
                    fD = (fB * f11) + f10;
                    float f12 = aVar.f29339b;
                    float f13 = aVar.f29341d;
                    float f14 = fB3 * f11;
                    fE = fB4 * f13;
                    fE2 = (fB2 * f13) + f12;
                    fD2 = f14;
                }
                if (fD2 == 0.0f || fE == 0.0f) {
                    return;
                }
                o3.e eVar = xVar.f29477n;
                if (eVar == null) {
                    eVar = o3.e.f29317d;
                }
                Q();
                canvas.clipPath(path);
                g gVar = new g();
                T(gVar, o3.g.d0.a());
                gVar.f29555a.f29383v = Boolean.FALSE;
                u(xVar, gVar);
                this.f29526c = gVar;
                o3.g.a aVar2 = j0Var.f29455h;
                Matrix matrix = xVar.f29510r;
                if (matrix != null) {
                    canvas.concat(matrix);
                    Matrix matrix2 = new Matrix();
                    if (xVar.f29510r.invert(matrix2)) {
                        o3.g.a aVar3 = j0Var.f29455h;
                        float f15 = aVar3.f29338a;
                        float f16 = aVar3.f29339b;
                        float fA = aVar3.a();
                        o3.g.a aVar4 = j0Var.f29455h;
                        float f17 = aVar4.f29339b;
                        float fA2 = aVar4.a();
                        float fB5 = j0Var.f29455h.b();
                        o3.g.a aVar5 = j0Var.f29455h;
                        float[] fArr = {f15, f16, fA, f17, fA2, fB5, aVar5.f29338a, aVar5.b()};
                        matrix2.mapPoints(fArr);
                        float f18 = fArr[0];
                        float f19 = fArr[1];
                        RectF rectF = new RectF(f18, f19, f18, f19);
                        for (int i10 = 2; i10 <= 6; i10 += 2) {
                            float f20 = fArr[i10];
                            if (f20 < rectF.left) {
                                rectF.left = f20;
                            }
                            if (f20 > rectF.right) {
                                rectF.right = f20;
                            }
                            float f21 = fArr[i10 + 1];
                            if (f21 < rectF.top) {
                                rectF.top = f21;
                            }
                            if (f21 > rectF.bottom) {
                                rectF.bottom = f21;
                            }
                        }
                        float f22 = rectF.left;
                        float f23 = rectF.top;
                        aVar2 = new o3.g.a(f22, f23, rectF.right - f22, rectF.bottom - f23);
                    }
                }
                float fFloor = (((float) Math.floor((aVar2.f29338a - fD) / fD2)) * fD2) + fD;
                float fA3 = aVar2.a();
                float fB6 = aVar2.b();
                o3.g.a aVar6 = new o3.g.a(0.0f, 0.0f, fD2, fE);
                boolean zF = F();
                for (float fFloor2 = (((float) Math.floor((aVar2.f29339b - fE2) / fE)) * fE) + fE2; fFloor2 < fB6; fFloor2 += fE) {
                    float f24 = fFloor;
                    while (f24 < fA3) {
                        aVar6.f29338a = f24;
                        aVar6.f29339b = fFloor2;
                        Q();
                        if (!this.f29526c.f29555a.f29383v.booleanValue()) {
                            N(aVar6.f29338a, aVar6.f29339b, aVar6.f29340c, aVar6.f29341d);
                        }
                        o3.g.a aVar7 = xVar.f29492o;
                        if (aVar7 != null) {
                            canvas.concat(e(aVar6, aVar7, eVar));
                        } else {
                            Boolean bool2 = xVar.f29509q;
                            boolean z12 = bool2 == null || bool2.booleanValue();
                            canvas.translate(f24, fFloor2);
                            if (!z12) {
                                o3.g.a aVar8 = j0Var.f29455h;
                                canvas.scale(aVar8.f29340c, aVar8.f29341d);
                            }
                        }
                        Iterator<o3.g.m0> it = xVar.f29436i.iterator();
                        while (it.hasNext()) {
                            H(it.next());
                        }
                        P();
                        f24 += fD2;
                        fB6 = fB6;
                        fFloor = fFloor;
                    }
                }
                if (zF) {
                    E(xVar.f29455h);
                }
                P();
                return;
            }
        }
        canvas.drawPath(path, this.f29526c.f29558d);
    }

    public final void m(Path path) {
        g gVar = this.f29526c;
        o3.g.d0.i iVar = gVar.f29555a.L;
        o3.g.d0.i iVar2 = o3.g.d0.i.f29421b;
        Canvas canvas = this.f29524a;
        if (iVar != iVar2) {
            canvas.drawPath(path, gVar.f29559e);
            return;
        }
        Matrix matrix = canvas.getMatrix();
        Path path2 = new Path();
        path.transform(matrix, path2);
        canvas.setMatrix(new Matrix());
        Shader shader = this.f29526c.f29559e.getShader();
        Matrix matrix2 = new Matrix();
        if (shader != null) {
            shader.getLocalMatrix(matrix2);
            Matrix matrix3 = new Matrix(matrix2);
            matrix3.postConcat(matrix);
            shader.setLocalMatrix(matrix3);
        }
        canvas.drawPath(path2, this.f29526c.f29559e);
        canvas.setMatrix(matrix);
        if (shader != null) {
            shader.setLocalMatrix(matrix2);
        }
    }

    public final void n(o3.g.x0 x0Var, i iVar) {
        float f10;
        float fE;
        float fD;
        o3.g.d0.f fVarV;
        if (k()) {
            Iterator<o3.g.m0> it = x0Var.f29436i.iterator();
            boolean z10 = true;
            while (it.hasNext()) {
                o3.g.m0 next = it.next();
                if (next instanceof o3.g.b1) {
                    iVar.b(R(((o3.g.b1) next).f29352c, z10, !it.hasNext()));
                } else if (iVar.a((o3.g.x0) next)) {
                    boolean z11 = next instanceof o3.g.y0;
                    o3.g.d0.f fVar = o3.g.d0.f.f29408b;
                    o3.g.d0.f fVar2 = o3.g.d0.f.f29407a;
                    float fE2 = 0.0f;
                    if (z11) {
                        Q();
                        o3.g.y0 y0Var = (o3.g.y0) next;
                        U(this.f29526c, y0Var);
                        if (k() && W()) {
                            o3.g.k0 k0VarD = y0Var.f29467a.d(y0Var.f29516n);
                            if (k0VarD == null) {
                                o("TextPath reference '%s' not found", y0Var.f29516n);
                            } else {
                                o3.g.u uVar = (o3.g.u) k0VarD;
                                c cVar = new c(uVar.f29501o);
                                Matrix matrix = uVar.f29456n;
                                Path path = cVar.f29543a;
                                if (matrix != null) {
                                    path.transform(matrix);
                                }
                                PathMeasure pathMeasure = new PathMeasure(path, false);
                                o3.g.o oVar = y0Var.f29517o;
                                fE2 = oVar != null ? oVar.b(this, pathMeasure.getLength()) : 0.0f;
                                o3.g.d0.f fVarV2 = v();
                                if (fVarV2 != fVar2) {
                                    float fD2 = d(y0Var);
                                    if (fVarV2 == fVar) {
                                        fD2 /= 2.0f;
                                    }
                                    fE2 -= fD2;
                                }
                                g((o3.g.j0) y0Var.f29518p);
                                boolean zF = F();
                                n(y0Var, new d(path, fE2));
                                if (zF) {
                                    E(y0Var.f29455h);
                                }
                            }
                        }
                        P();
                    } else if (next instanceof o3.g.u0) {
                        Q();
                        o3.g.u0 u0Var = (o3.g.u0) next;
                        U(this.f29526c, u0Var);
                        if (k()) {
                            ArrayList arrayList = u0Var.f29519n;
                            boolean z12 = arrayList != null && arrayList.size() > 0;
                            boolean z13 = iVar instanceof e;
                            if (z13) {
                                float fD3 = !z12 ? ((e) iVar).f29548a : ((o3.g.o) u0Var.f29519n.get(0)).d(this);
                                ArrayList arrayList2 = u0Var.f29520o;
                                fE = (arrayList2 == null || arrayList2.size() == 0) ? ((e) iVar).f29549b : ((o3.g.o) u0Var.f29520o.get(0)).e(this);
                                ArrayList arrayList3 = u0Var.f29521p;
                                fD = (arrayList3 == null || arrayList3.size() == 0) ? 0.0f : ((o3.g.o) u0Var.f29521p.get(0)).d(this);
                                ArrayList arrayList4 = u0Var.f29522q;
                                if (arrayList4 != null && arrayList4.size() != 0) {
                                    fE2 = ((o3.g.o) u0Var.f29522q.get(0)).e(this);
                                }
                                float f11 = fD3;
                                f10 = fE2;
                                fE2 = f11;
                            } else {
                                f10 = 0.0f;
                                fE = 0.0f;
                                fD = 0.0f;
                            }
                            if (z12 && (fVarV = v()) != fVar2) {
                                float fD4 = d(u0Var);
                                if (fVarV == fVar) {
                                    fD4 /= 2.0f;
                                }
                                fE2 -= fD4;
                            }
                            g((o3.g.j0) u0Var.f29502r);
                            if (z13) {
                                e eVar = (e) iVar;
                                eVar.f29548a = fE2 + fD;
                                eVar.f29549b = fE + f10;
                            }
                            boolean zF2 = F();
                            n(u0Var, iVar);
                            if (zF2) {
                                E(u0Var.f29455h);
                            }
                        }
                        P();
                    } else if (next instanceof o3.g.t0) {
                        Q();
                        o3.g.t0 t0Var = (o3.g.t0) next;
                        U(this.f29526c, t0Var);
                        if (k()) {
                            g((o3.g.j0) t0Var.f29500o);
                            o3.g.k0 k0VarD2 = next.f29467a.d(t0Var.f29499n);
                            if (k0VarD2 == null || !(k0VarD2 instanceof o3.g.x0)) {
                                o("Tref reference '%s' not found", t0Var.f29499n);
                            } else {
                                StringBuilder sb2 = new StringBuilder();
                                p((o3.g.x0) k0VarD2, sb2);
                                if (sb2.length() > 0) {
                                    iVar.b(sb2.toString());
                                }
                            }
                        }
                        P();
                    }
                }
                z10 = false;
            }
        }
    }

    public final void p(o3.g.x0 x0Var, StringBuilder sb2) {
        Iterator<o3.g.m0> it = x0Var.f29436i.iterator();
        boolean z10 = true;
        while (it.hasNext()) {
            o3.g.m0 next = it.next();
            if (next instanceof o3.g.x0) {
                p((o3.g.x0) next, sb2);
            } else if (next instanceof o3.g.b1) {
                sb2.append(R(((o3.g.b1) next).f29352c, z10, !it.hasNext()));
            }
            z10 = false;
        }
    }

    public final g t(o3.g.k0 k0Var) {
        g gVar = new g();
        T(gVar, o3.g.d0.a());
        u(k0Var, gVar);
        return gVar;
    }

    public final void u(o3.g.m0 m0Var, g gVar) {
        int i10;
        ArrayList arrayList = new ArrayList();
        while (true) {
            i10 = 0;
            if (m0Var instanceof o3.g.k0) {
                arrayList.add(0, (o3.g.k0) m0Var);
            }
            Object obj = m0Var.f29468b;
            if (obj == null) {
                break;
            } else {
                m0Var = (o3.g.m0) obj;
            }
        }
        int size = arrayList.size();
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            U(gVar, (o3.g.k0) obj2);
        }
        g gVar2 = this.f29526c;
        gVar.f29561g = gVar2.f29561g;
        gVar.f29560f = gVar2.f29560f;
    }

    public final o3.g.d0.f v() {
        o3.g.d0.f fVar;
        o3.g.d0 d0Var = this.f29526c.f29555a;
        if (d0Var.f29382t == o3.g.d0.h.f29417a || (fVar = d0Var.u) == o3.g.d0.f.f29408b) {
            return d0Var.u;
        }
        o3.g.d0.f fVar2 = o3.g.d0.f.f29407a;
        return fVar == fVar2 ? o3.g.d0.f.f29409c : fVar2;
    }

    public final Path.FillType w() {
        o3.g.d0.a aVar = this.f29526c.f29555a.F;
        return (aVar == null || aVar != o3.g.d0.a.f29389b) ? Path.FillType.WINDING : Path.FillType.EVEN_ODD;
    }

    public final Path y(o3.g.c cVar) {
        o3.g.o oVar = cVar.f29353o;
        float fD = oVar != null ? oVar.d(this) : 0.0f;
        o3.g.o oVar2 = cVar.f29354p;
        float fE = oVar2 != null ? oVar2.e(this) : 0.0f;
        float fA = cVar.f29355q.a(this);
        float f10 = fD - fA;
        float f11 = fE - fA;
        float f12 = fD + fA;
        float f13 = fE + fA;
        if (cVar.f29455h == null) {
            float f14 = 2.0f * fA;
            cVar.f29455h = new o3.g.a(f10, f11, f14, f14);
        }
        float f15 = fA * 0.5522848f;
        Path path = new Path();
        path.moveTo(fD, f11);
        float f16 = fD + f15;
        float f17 = fE - f15;
        path.cubicTo(f16, f11, f12, f17, f12, fE);
        float f18 = fE + f15;
        path.cubicTo(f12, f18, f16, f13, fD, f13);
        float f19 = fD - f15;
        path.cubicTo(f19, f13, f10, f18, f10, fE);
        path.cubicTo(f10, f17, f19, f11, fD, f11);
        path.close();
        return path;
    }

    public final Path z(o3.g.h hVar) {
        o3.g.o oVar = hVar.f29440o;
        float fD = oVar != null ? oVar.d(this) : 0.0f;
        o3.g.o oVar2 = hVar.f29441p;
        float fE = oVar2 != null ? oVar2.e(this) : 0.0f;
        float fD2 = hVar.f29442q.d(this);
        float fE2 = hVar.f29443r.e(this);
        float f10 = fD - fD2;
        float f11 = fE - fE2;
        float f12 = fD + fD2;
        float f13 = fE + fE2;
        if (hVar.f29455h == null) {
            hVar.f29455h = new o3.g.a(f10, f11, fD2 * 2.0f, 2.0f * fE2);
        }
        float f14 = fD2 * 0.5522848f;
        float f15 = fE2 * 0.5522848f;
        Path path = new Path();
        path.moveTo(fD, f11);
        float f16 = fD + f14;
        float f17 = fE - f15;
        path.cubicTo(f16, f11, f12, f17, f12, fE);
        float f18 = fE + f15;
        path.cubicTo(f12, f18, f16, f13, fD, f13);
        float f19 = fD - f14;
        path.cubicTo(f19, f13, f10, f18, f10, fE);
        path.cubicTo(f10, f17, f19, f11, fD, f11);
        path.close();
        return path;
    }
}
