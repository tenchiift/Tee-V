package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class o extends RecyclerView.y {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @SuppressLint({"UnknownNullness"})
    public PointF f4053k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final DisplayMetrics f4054l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f4056n;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearInterpolator f4052i = new LinearInterpolator();
    public final DecelerateInterpolator j = new DecelerateInterpolator();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f4055m = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f4057o = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f4058p = 0;

    @SuppressLint({"UnknownNullness"})
    public o(Context context) {
        this.f4054l = context.getResources().getDisplayMetrics();
    }

    public static int g(int i10, int i11, int i12, int i13, int i14) {
        if (i14 == -1) {
            return i12 - i10;
        }
        if (i14 != 0) {
            if (i14 == 1) {
                return i13 - i11;
            }
            throw new IllegalArgumentException("snap preference should be one of the constants defined in SmoothScroller, starting with SNAP_");
        }
        int i15 = i12 - i10;
        if (i15 > 0) {
            return i15;
        }
        int i16 = i13 - i11;
        if (i16 < 0) {
            return i16;
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y
    @SuppressLint({"UnknownNullness"})
    public final void c(int i10, int i11, RecyclerView.y.a aVar) {
        if (this.f3819b.f3731n.w() == 0) {
            f();
            return;
        }
        int i12 = this.f4057o;
        int i13 = i12 - i10;
        if (i12 * i13 <= 0) {
            i13 = 0;
        }
        this.f4057o = i13;
        int i14 = this.f4058p;
        int i15 = i14 - i11;
        int i16 = i14 * i15 > 0 ? i15 : 0;
        this.f4058p = i16;
        if (i13 == 0 && i16 == 0) {
            PointF pointFA = a(this.f3818a);
            if (pointFA != null) {
                float f10 = pointFA.x;
                if (f10 != 0.0f || pointFA.y != 0.0f) {
                    float f11 = pointFA.y;
                    float fSqrt = (float) Math.sqrt((f11 * f11) + (f10 * f10));
                    float f12 = pointFA.x / fSqrt;
                    pointFA.x = f12;
                    float f13 = pointFA.y / fSqrt;
                    pointFA.y = f13;
                    this.f4053k = pointFA;
                    this.f4057o = (int) (f12 * 10000.0f);
                    this.f4058p = (int) (f13 * 10000.0f);
                    aVar.b((int) (this.f4057o * 1.2f), (int) (this.f4058p * 1.2f), (int) (l(10000) * 1.2f), this.f4052i);
                    return;
                }
            }
            aVar.f3829d = this.f3818a;
            f();
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.y
    public void d() {
        this.f4058p = 0;
        this.f4057o = 0;
        this.f4053k = null;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0015  */
    @Override // androidx.recyclerview.widget.RecyclerView.y
    @SuppressLint({"UnknownNullness"})
    public void e(View view, RecyclerView.y.a aVar) {
        int i10;
        PointF pointF = this.f4053k;
        int i11 = 0;
        if (pointF != null) {
            float f10 = pointF.x;
            if (f10 == 0.0f) {
                i10 = 0;
            } else {
                i10 = f10 > 0.0f ? 1 : -1;
            }
        } else {
            i10 = 0;
        }
        int iH = h(i10, view);
        PointF pointF2 = this.f4053k;
        if (pointF2 != null) {
            float f11 = pointF2.y;
            if (f11 != 0.0f) {
                i11 = f11 > 0.0f ? 1 : -1;
            }
        }
        int i12 = i(i11, view);
        int iK = k((int) Math.sqrt((i12 * i12) + (iH * iH)));
        if (iK > 0) {
            aVar.b(-iH, -i12, iK, this.j);
        }
    }

    @SuppressLint({"UnknownNullness"})
    public int h(int i10, View view) {
        RecyclerView.o oVar = this.f3820c;
        if (oVar == null || !oVar.e()) {
            return 0;
        }
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        return g(RecyclerView.o.B(view) - ((ViewGroup.MarginLayoutParams) pVar).leftMargin, RecyclerView.o.E(view) + ((ViewGroup.MarginLayoutParams) pVar).rightMargin, oVar.I(), oVar.f3790n - oVar.J(), i10);
    }

    @SuppressLint({"UnknownNullness"})
    public int i(int i10, View view) {
        RecyclerView.o oVar = this.f3820c;
        if (oVar == null || !oVar.f()) {
            return 0;
        }
        RecyclerView.p pVar = (RecyclerView.p) view.getLayoutParams();
        return g(RecyclerView.o.F(view) - ((ViewGroup.MarginLayoutParams) pVar).topMargin, RecyclerView.o.z(view) + ((ViewGroup.MarginLayoutParams) pVar).bottomMargin, oVar.K(), oVar.f3791o - oVar.H(), i10);
    }

    @SuppressLint({"UnknownNullness"})
    public float j(DisplayMetrics displayMetrics) {
        return 25.0f / displayMetrics.densityDpi;
    }

    public final int k(int i10) {
        return (int) Math.ceil(((double) l(i10)) / 0.3356d);
    }

    public int l(int i10) {
        float fAbs = Math.abs(i10);
        if (!this.f4055m) {
            this.f4056n = j(this.f4054l);
            this.f4055m = true;
        }
        return (int) Math.ceil(fAbs * this.f4056n);
    }
}
