package androidx.constraintlayout.motion.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.os.Bundle;
import android.util.Log;
import android.util.SparseArray;
import android.view.Display;
import android.view.MotionEvent;
import android.view.View;
import androidx.constraintlayout.widget.ConstraintLayout;
import java.util.ArrayList;
import t0.r;

/* JADX INFO: loaded from: classes.dex */
public class MotionLayout extends ConstraintLayout implements r {
    public static final /* synthetic */ int F = 0;
    public float A;
    public boolean B;
    public b C;
    public boolean D;
    public d E;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f2245q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f2246r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f2247s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f2248t;
    public float u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f2249v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public c f2250w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public c0.b f2251x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f2252y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f2253z;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            MotionLayout.this.C.a();
        }
    }

    public class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public float f2255a = Float.NaN;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public float f2256b = Float.NaN;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f2257c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f2258d = -1;

        public b() {
        }

        public final void a() {
            int i10 = this.f2257c;
            MotionLayout motionLayout = MotionLayout.this;
            if (i10 != -1 || this.f2258d != -1) {
                d dVar = d.f2260a;
                if (i10 == -1) {
                    int i11 = this.f2258d;
                    if (motionLayout.isAttachedToWindow()) {
                        int i12 = motionLayout.f2246r;
                        if (i12 != i11 && -1 != i11 && motionLayout.f2247s != i11) {
                            motionLayout.f2247s = i11;
                            if (i12 == -1) {
                                motionLayout.f2248t = 0.0f;
                                motionLayout.u = 0.0f;
                                motionLayout.f2249v = motionLayout.getNanoTime();
                                motionLayout.getNanoTime();
                                throw null;
                            }
                            if (!motionLayout.isAttachedToWindow()) {
                                b bVar = motionLayout.C;
                                bVar.f2257c = i12;
                                bVar.f2258d = i11;
                            }
                            motionLayout.u = 0.0f;
                        }
                    } else {
                        motionLayout.C.f2258d = i11;
                    }
                } else {
                    int i13 = this.f2258d;
                    if (i13 == -1) {
                        motionLayout.setState(dVar);
                        motionLayout.f2246r = i10;
                        motionLayout.f2247s = -1;
                        d0.a aVar = motionLayout.f2321k;
                        if (aVar != null) {
                            float f10 = -1;
                            ConstraintLayout constraintLayout = aVar.f21221a;
                            SparseArray<d0.a.C0206a> sparseArray = aVar.f21224d;
                            int i14 = aVar.f21222b;
                            int i15 = 0;
                            if (i14 == i10) {
                                d0.a.C0206a c0206aValueAt = i10 == -1 ? sparseArray.valueAt(0) : sparseArray.get(i14);
                                int i16 = aVar.f21223c;
                                if (i16 == -1 || !c0206aValueAt.f21227b.get(i16).a(f10, f10)) {
                                    ArrayList<d0.a.b> arrayList = c0206aValueAt.f21227b;
                                    while (true) {
                                        if (i15 >= arrayList.size()) {
                                            i15 = -1;
                                            break;
                                        } else if (arrayList.get(i15).a(f10, f10)) {
                                            break;
                                        } else {
                                            i15++;
                                        }
                                    }
                                    ArrayList<d0.a.b> arrayList2 = c0206aValueAt.f21227b;
                                    if (aVar.f21223c != i15) {
                                        androidx.constraintlayout.widget.b bVar2 = i15 == -1 ? null : arrayList2.get(i15).f21235f;
                                        if (i15 != -1) {
                                            int i17 = arrayList2.get(i15).f21234e;
                                        }
                                        if (bVar2 != null) {
                                            aVar.f21223c = i15;
                                            bVar2.a(constraintLayout);
                                            constraintLayout.setConstraintSet(null);
                                            constraintLayout.requestLayout();
                                        }
                                    }
                                }
                            } else {
                                aVar.f21222b = i10;
                                d0.a.C0206a c0206a = sparseArray.get(i10);
                                ArrayList<d0.a.b> arrayList3 = c0206a.f21227b;
                                while (true) {
                                    if (i15 >= arrayList3.size()) {
                                        i15 = -1;
                                        break;
                                    } else if (arrayList3.get(i15).a(f10, f10)) {
                                        break;
                                    } else {
                                        i15++;
                                    }
                                }
                                ArrayList<d0.a.b> arrayList4 = c0206a.f21227b;
                                androidx.constraintlayout.widget.b bVar3 = i15 == -1 ? c0206a.f21229d : arrayList4.get(i15).f21235f;
                                if (i15 != -1) {
                                    int i18 = arrayList4.get(i15).f21234e;
                                }
                                if (bVar3 == null) {
                                    Log.v("ConstraintLayoutStates", "NO Constraint set found ! id=" + i10 + ", dim =-1.0, -1.0");
                                } else {
                                    aVar.f21223c = i15;
                                    bVar3.a(constraintLayout);
                                    constraintLayout.setConstraintSet(null);
                                    constraintLayout.requestLayout();
                                }
                            }
                        }
                    } else if (!motionLayout.isAttachedToWindow()) {
                        b bVar4 = motionLayout.C;
                        bVar4.f2257c = i10;
                        bVar4.f2258d = i13;
                    }
                }
                motionLayout.setState(dVar);
            }
            if (Float.isNaN(this.f2256b)) {
                if (Float.isNaN(this.f2255a)) {
                    return;
                }
                motionLayout.setProgress(this.f2255a);
                return;
            }
            float f11 = this.f2255a;
            float f12 = this.f2256b;
            if (motionLayout.isAttachedToWindow()) {
                motionLayout.setProgress(f11);
                motionLayout.setState(d.f2261b);
                motionLayout.f2245q = f12;
            } else {
                b bVar5 = motionLayout.C;
                bVar5.f2255a = f11;
                bVar5.f2256b = f12;
            }
            this.f2255a = Float.NaN;
            this.f2256b = Float.NaN;
            this.f2257c = -1;
            this.f2258d = -1;
        }
    }

    public interface c {
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f2260a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final d f2261b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final d f2262c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ d[] f2263d;

        /* JADX INFO: Fake field, exist only in values array */
        d EF0;

        static {
            d dVar = new d("UNDEFINED", 0);
            d dVar2 = new d("SETUP", 1);
            f2260a = dVar2;
            d dVar3 = new d("MOVING", 2);
            f2261b = dVar3;
            d dVar4 = new d("FINISHED", 3);
            f2262c = dVar4;
            f2263d = new d[]{dVar, dVar2, dVar3, dVar4};
        }

        public d() {
            throw null;
        }

        public static d valueOf(String str) {
            return (d) Enum.valueOf(d.class, str);
        }

        public static d[] values() {
            return (d[]) f2263d.clone();
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        throw null;
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout
    public final void f(int i10) {
        this.f2321k = null;
    }

    public int[] getConstraintSetIds() {
        return null;
    }

    public int getCurrentState() {
        return this.f2246r;
    }

    public ArrayList<androidx.constraintlayout.motion.widget.a.C0015a> getDefinedTransitions() {
        return null;
    }

    public c0.b getDesignTool() {
        if (this.f2251x == null) {
            this.f2251x = new c0.b();
        }
        return this.f2251x;
    }

    public int getEndState() {
        return this.f2247s;
    }

    public long getNanoTime() {
        return System.nanoTime();
    }

    public float getProgress() {
        return this.u;
    }

    public androidx.constraintlayout.motion.widget.a getScene() {
        return null;
    }

    public int getStartState() {
        return -1;
    }

    public float getTargetPosition() {
        return 1.0f;
    }

    public Bundle getTransitionState() {
        b bVar = this.C;
        MotionLayout motionLayout = MotionLayout.this;
        bVar.f2258d = motionLayout.f2247s;
        bVar.f2257c = -1;
        bVar.f2256b = motionLayout.getVelocity();
        bVar.f2255a = motionLayout.getProgress();
        b bVar2 = this.C;
        Bundle bundle = new Bundle();
        bundle.putFloat("motion.progress", bVar2.f2255a);
        bundle.putFloat("motion.velocity", bVar2.f2256b);
        bundle.putInt("motion.StartState", bVar2.f2257c);
        bundle.putInt("motion.EndState", bVar2.f2258d);
        return bundle;
    }

    public long getTransitionTimeMs() {
        return (long) (0.0f * 1000.0f);
    }

    public float getVelocity() {
        return this.f2245q;
    }

    @Override // t0.q
    public final void i(int i10, View view) {
    }

    @Override // t0.q
    public final void j(View view, View view2, int i10, int i11) {
        getNanoTime();
    }

    @Override // t0.q
    public final void k(View view, int i10, int i11, int[] iArr, int i12) {
    }

    public final void l() {
        this.f2250w.getClass();
        if (this.A != this.f2248t) {
            if (this.f2253z != -1) {
                throw null;
            }
            this.f2253z = -1;
            this.A = this.f2248t;
            throw null;
        }
    }

    @Override // t0.r
    public final void m(View view, int i10, int i11, int i12, int i13, int i14, int[] iArr) {
        if (i10 == 0 && i11 == 0) {
            return;
        }
        iArr[0] = iArr[0] + i12;
        iArr[1] = iArr[1] + i13;
    }

    @Override // t0.q
    public final void n(View view, int i10, int i11, int i12, int i13, int i14) {
    }

    @Override // t0.q
    public final boolean o(View view, View view2, int i10, int i11) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        Display display = getDisplay();
        if (display != null) {
            display.getRotation();
        }
        b bVar = this.C;
        if (this.D) {
            post(new a());
        } else {
            bVar.a();
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        this.B = true;
        try {
            super.onLayout(z10, i10, i11, i12, i13);
        } finally {
            this.B = false;
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z10) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        return false;
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i10) {
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public final void onViewAdded(View view) {
        super.onViewAdded(view);
        if (view instanceof MotionHelper) {
            throw null;
        }
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup
    public final void onViewRemoved(View view) {
        super.onViewRemoved(view);
    }

    public final void p() {
        this.f2250w.getClass();
        if (this.f2253z != -1) {
            this.f2250w.getClass();
            throw null;
        }
        this.f2253z = this.f2246r;
        throw null;
    }

    public void setDebugMode(int i10) {
        invalidate();
    }

    public void setDelayedApplicationOfInitialState(boolean z10) {
        this.D = z10;
    }

    public void setInteractionEnabled(boolean z10) {
    }

    public void setInterpolatedProgress(float f10) {
        setProgress(f10);
    }

    public void setOnHide(float f10) {
    }

    public void setOnShow(float f10) {
    }

    public void setProgress(float f10) {
        if (f10 < 0.0f || f10 > 1.0f) {
            Log.w("MotionLayout", "Warning! Progress is defined for values between 0.0 and 1.0 inclusive");
        }
        if (!isAttachedToWindow()) {
            this.C.f2255a = f10;
            return;
        }
        d dVar = d.f2262c;
        d dVar2 = d.f2261b;
        if (f10 <= 0.0f) {
            if (this.u == 1.0f && this.f2246r == this.f2247s) {
                setState(dVar2);
            }
            this.f2246r = -1;
            if (this.u == 0.0f) {
                setState(dVar);
                return;
            }
            return;
        }
        if (f10 < 1.0f) {
            this.f2246r = -1;
            setState(dVar2);
            return;
        }
        if (this.u == 0.0f && this.f2246r == -1) {
            setState(dVar2);
        }
        this.f2246r = this.f2247s;
        if (this.u == 1.0f) {
            setState(dVar);
        }
    }

    public void setScene(androidx.constraintlayout.motion.widget.a aVar) {
        e();
        throw null;
    }

    public void setStartState(int i10) {
        if (isAttachedToWindow()) {
            this.f2246r = i10;
            return;
        }
        if (this.C == null) {
            this.C = new b();
        }
        b bVar = this.C;
        bVar.f2257c = i10;
        bVar.f2258d = i10;
    }

    public void setState(d dVar) {
        d dVar2 = d.f2262c;
        if (dVar == dVar2 && this.f2246r == -1) {
            return;
        }
        d dVar3 = this.E;
        this.E = dVar;
        d dVar4 = d.f2261b;
        if (dVar3 == dVar4 && dVar == dVar4) {
            l();
        }
        int iOrdinal = dVar3.ordinal();
        if (iOrdinal != 0 && iOrdinal != 1) {
            if (iOrdinal == 2 && dVar == dVar2) {
                p();
                return;
            }
            return;
        }
        if (dVar == dVar4) {
            l();
        }
        if (dVar == dVar2) {
            p();
        }
    }

    public void setTransition(int i10) {
    }

    public void setTransition(androidx.constraintlayout.motion.widget.a.C0015a c0015a) {
        throw null;
    }

    public void setTransitionDuration(int i10) {
        Log.e("MotionLayout", "MotionScene not defined");
    }

    public void setTransitionListener(c cVar) {
        this.f2250w = cVar;
    }

    public void setTransitionState(Bundle bundle) {
        if (this.C == null) {
            this.C = new b();
        }
        b bVar = this.C;
        bVar.getClass();
        bVar.f2255a = bundle.getFloat("motion.progress");
        bVar.f2256b = bundle.getFloat("motion.velocity");
        bVar.f2257c = bundle.getInt("motion.StartState");
        bVar.f2258d = bundle.getInt("motion.EndState");
        if (isAttachedToWindow()) {
            this.C.a();
        }
    }

    @Override // android.view.View
    public final String toString() {
        Context context = getContext();
        return c0.a.a(-1, context) + "->" + c0.a.a(this.f2247s, context) + " (pos:" + this.u + " Dpos/Dt:" + this.f2245q;
    }
}
