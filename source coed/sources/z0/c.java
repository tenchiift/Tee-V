package z0;

import android.content.Context;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.animation.Interpolator;
import android.widget.OverScroller;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import java.util.Arrays;
import t0.i0;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final a f37241v = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f37242a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f37243b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float[] f37245d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float[] f37246e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float[] f37247f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float[] f37248g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int[] f37249h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f37250i;
    public int[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f37251k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public VelocityTracker f37252l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f37253m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f37254n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f37255o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final OverScroller f37256p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AbstractC0401c f37257q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public View f37258r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f37259s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final CoordinatorLayout f37260t;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f37244c = -1;
    public final b u = new b();

    public class a implements Interpolator {
        @Override // android.animation.TimeInterpolator
        public final float getInterpolation(float f10) {
            float f11 = f10 - 1.0f;
            return (f11 * f11 * f11 * f11 * f11) + 1.0f;
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            c.this.p(0);
        }
    }

    /* JADX INFO: renamed from: z0.c$c, reason: collision with other inner class name */
    public static abstract class AbstractC0401c {
        public abstract int a(int i10, View view);

        public abstract int b(int i10, View view);

        public int c(View view) {
            return 0;
        }

        public int d() {
            return 0;
        }

        public void e(int i10, View view) {
        }

        public abstract void f(int i10);

        public abstract void g(View view, int i10, int i11);

        public abstract void h(View view, float f10, float f11);

        public abstract boolean i(int i10, View view);
    }

    public c(Context context, CoordinatorLayout coordinatorLayout, AbstractC0401c abstractC0401c) {
        if (abstractC0401c == null) {
            throw new IllegalArgumentException("Callback may not be null");
        }
        this.f37260t = coordinatorLayout;
        this.f37257q = abstractC0401c;
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.f37255o = (int) ((context.getResources().getDisplayMetrics().density * 20.0f) + 0.5f);
        this.f37243b = viewConfiguration.getScaledTouchSlop();
        this.f37253m = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f37254n = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f37256p = new OverScroller(context, f37241v);
    }

    public final void a() {
        this.f37244c = -1;
        float[] fArr = this.f37245d;
        if (fArr != null) {
            Arrays.fill(fArr, 0.0f);
            Arrays.fill(this.f37246e, 0.0f);
            Arrays.fill(this.f37247f, 0.0f);
            Arrays.fill(this.f37248g, 0.0f);
            Arrays.fill(this.f37249h, 0);
            Arrays.fill(this.f37250i, 0);
            Arrays.fill(this.j, 0);
            this.f37251k = 0;
        }
        VelocityTracker velocityTracker = this.f37252l;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f37252l = null;
        }
    }

    public final void b(int i10, View view) {
        ViewParent parent = view.getParent();
        CoordinatorLayout coordinatorLayout = this.f37260t;
        if (parent != coordinatorLayout) {
            throw new IllegalArgumentException("captureChildView: parameter must be a descendant of the ViewDragHelper's tracked parent view (" + coordinatorLayout + ")");
        }
        this.f37258r = view;
        this.f37244c = i10;
        this.f37257q.e(i10, view);
        p(1);
    }

    public final boolean c(float f10, float f11, int i10, int i11) {
        Math.abs(f10);
        Math.abs(f11);
        int i12 = this.f37249h[i10];
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0047 A[RETURN] */
    public final boolean d(View view, float f10, float f11) {
        if (view != null) {
            AbstractC0401c abstractC0401c = this.f37257q;
            boolean z10 = abstractC0401c.c(view) > 0;
            boolean z11 = abstractC0401c.d() > 0;
            if (z10 && z11) {
                float f12 = (f11 * f11) + (f10 * f10);
                int i10 = this.f37243b;
                if (f12 > i10 * i10) {
                    return true;
                }
            } else if (!z10 ? !(!z11 || Math.abs(f11) <= this.f37243b) : Math.abs(f10) > this.f37243b) {
                return true;
            }
        }
        return false;
    }

    public final void e(int i10) {
        float[] fArr = this.f37245d;
        if (fArr != null) {
            int i11 = this.f37251k;
            int i12 = 1 << i10;
            if ((i11 & i12) != 0) {
                fArr[i10] = 0.0f;
                this.f37246e[i10] = 0.0f;
                this.f37247f[i10] = 0.0f;
                this.f37248g[i10] = 0.0f;
                this.f37249h[i10] = 0;
                this.f37250i[i10] = 0;
                this.j[i10] = 0;
                this.f37251k = (~i12) & i11;
            }
        }
    }

    public final int f(int i10, int i11, int i12) {
        if (i10 == 0) {
            return 0;
        }
        int width = this.f37260t.getWidth();
        float f10 = width / 2;
        float fSin = (((float) Math.sin((Math.min(1.0f, Math.abs(i10) / width) - 0.5f) * 0.47123894f)) * f10) + f10;
        int iAbs = Math.abs(i11);
        return Math.min(iAbs > 0 ? Math.round(Math.abs(fSin / iAbs) * 1000.0f) * 4 : (int) (((Math.abs(i10) / i12) + 1.0f) * 256.0f), 600);
    }

    public final boolean g() {
        if (this.f37242a == 2) {
            OverScroller overScroller = this.f37256p;
            boolean zComputeScrollOffset = overScroller.computeScrollOffset();
            int currX = overScroller.getCurrX();
            int currY = overScroller.getCurrY();
            int left = currX - this.f37258r.getLeft();
            int top = currY - this.f37258r.getTop();
            if (left != 0) {
                i0.k(left, this.f37258r);
            }
            if (top != 0) {
                i0.l(top, this.f37258r);
            }
            if (left != 0 || top != 0) {
                this.f37257q.g(this.f37258r, currX, currY);
            }
            if (zComputeScrollOffset && currX == overScroller.getFinalX() && currY == overScroller.getFinalY()) {
                overScroller.abortAnimation();
                zComputeScrollOffset = false;
            }
            if (!zComputeScrollOffset) {
                this.f37260t.post(this.u);
            }
        }
        return this.f37242a == 2;
    }

    public final View h(int i10, int i11) {
        CoordinatorLayout coordinatorLayout = this.f37260t;
        for (int childCount = coordinatorLayout.getChildCount() - 1; childCount >= 0; childCount--) {
            this.f37257q.getClass();
            View childAt = coordinatorLayout.getChildAt(childCount);
            if (i10 >= childAt.getLeft() && i10 < childAt.getRight() && i11 >= childAt.getTop() && i11 < childAt.getBottom()) {
                return childAt;
            }
        }
        return null;
    }

    public final boolean i(int i10, int i11, int i12, int i13) {
        float f10;
        float f11;
        float f12;
        float f13;
        int left = this.f37258r.getLeft();
        int top = this.f37258r.getTop();
        int i14 = i10 - left;
        int i15 = i11 - top;
        OverScroller overScroller = this.f37256p;
        if (i14 == 0 && i15 == 0) {
            overScroller.abortAnimation();
            p(0);
            return false;
        }
        View view = this.f37258r;
        int i16 = (int) this.f37254n;
        int i17 = (int) this.f37253m;
        int iAbs = Math.abs(i12);
        if (iAbs < i16) {
            i12 = 0;
        } else if (iAbs > i17) {
            i12 = i12 > 0 ? i17 : -i17;
        }
        int iAbs2 = Math.abs(i13);
        if (iAbs2 < i16) {
            i13 = 0;
        } else if (iAbs2 > i17) {
            i13 = i13 > 0 ? i17 : -i17;
        }
        int iAbs3 = Math.abs(i14);
        int iAbs4 = Math.abs(i15);
        int iAbs5 = Math.abs(i12);
        int iAbs6 = Math.abs(i13);
        int i18 = iAbs5 + iAbs6;
        int i19 = iAbs3 + iAbs4;
        if (i12 != 0) {
            f10 = iAbs5;
            f11 = i18;
        } else {
            f10 = iAbs3;
            f11 = i19;
        }
        float f14 = f10 / f11;
        if (i13 != 0) {
            f12 = iAbs6;
            f13 = i18;
        } else {
            f12 = iAbs4;
            f13 = i19;
        }
        float f15 = f12 / f13;
        AbstractC0401c abstractC0401c = this.f37257q;
        overScroller.startScroll(left, top, i14, i15, (int) ((f(i15, i13, abstractC0401c.d()) * f15) + (f(i14, i12, abstractC0401c.c(view)) * f14)));
        p(2);
        return true;
    }

    public final boolean j(int i10) {
        if ((this.f37251k & (1 << i10)) != 0) {
            return true;
        }
        Log.e("ViewDragHelper", "Ignoring pointerId=" + i10 + " because ACTION_DOWN was not received for this pointer before ACTION_MOVE. It likely happened because  ViewDragHelper did not receive all the events in the event stream.");
        return false;
    }

    public final void k(MotionEvent motionEvent) {
        int i10;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            a();
        }
        if (this.f37252l == null) {
            this.f37252l = VelocityTracker.obtain();
        }
        this.f37252l.addMovement(motionEvent);
        int i11 = 0;
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            View viewH = h((int) x2, (int) y8);
            n(x2, y8, pointerId);
            s(pointerId, viewH);
            int i12 = this.f37249h[pointerId];
            return;
        }
        if (actionMasked == 1) {
            if (this.f37242a == 1) {
                l();
            }
            a();
            return;
        }
        AbstractC0401c abstractC0401c = this.f37257q;
        if (actionMasked == 2) {
            if (this.f37242a != 1) {
                int pointerCount = motionEvent.getPointerCount();
                while (i11 < pointerCount) {
                    int pointerId2 = motionEvent.getPointerId(i11);
                    if (j(pointerId2)) {
                        float x10 = motionEvent.getX(i11);
                        float y9 = motionEvent.getY(i11);
                        float f10 = x10 - this.f37245d[pointerId2];
                        float f11 = y9 - this.f37246e[pointerId2];
                        m(f10, f11, pointerId2);
                        if (this.f37242a != 1) {
                            View viewH2 = h((int) x10, (int) y9);
                            if (d(viewH2, f10, f11) && s(pointerId2, viewH2)) {
                                break;
                            }
                        } else {
                            break;
                        }
                    }
                    i11++;
                }
                o(motionEvent);
                return;
            }
            if (j(this.f37244c)) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f37244c);
                float x11 = motionEvent.getX(iFindPointerIndex);
                float y10 = motionEvent.getY(iFindPointerIndex);
                float[] fArr = this.f37247f;
                int i13 = this.f37244c;
                int i14 = (int) (x11 - fArr[i13]);
                int i15 = (int) (y10 - this.f37248g[i13]);
                int left = this.f37258r.getLeft() + i14;
                int top = this.f37258r.getTop() + i15;
                int left2 = this.f37258r.getLeft();
                int top2 = this.f37258r.getTop();
                if (i14 != 0) {
                    left = abstractC0401c.a(left, this.f37258r);
                    i0.k(left - left2, this.f37258r);
                }
                if (i15 != 0) {
                    top = abstractC0401c.b(top, this.f37258r);
                    i0.l(top - top2, this.f37258r);
                }
                if (i14 != 0 || i15 != 0) {
                    abstractC0401c.g(this.f37258r, left, top);
                }
                o(motionEvent);
                return;
            }
            return;
        }
        if (actionMasked == 3) {
            if (this.f37242a == 1) {
                this.f37259s = true;
                abstractC0401c.h(this.f37258r, 0.0f, 0.0f);
                this.f37259s = false;
                if (this.f37242a == 1) {
                    p(0);
                }
            }
            a();
            return;
        }
        if (actionMasked == 5) {
            int pointerId3 = motionEvent.getPointerId(actionIndex);
            float x12 = motionEvent.getX(actionIndex);
            float y11 = motionEvent.getY(actionIndex);
            n(x12, y11, pointerId3);
            if (this.f37242a == 0) {
                s(pointerId3, h((int) x12, (int) y11));
                int i16 = this.f37249h[pointerId3];
                return;
            }
            int i17 = (int) x12;
            int i18 = (int) y11;
            View view = this.f37258r;
            if (view != null && i17 >= view.getLeft() && i17 < view.getRight() && i18 >= view.getTop() && i18 < view.getBottom()) {
                i11 = 1;
            }
            if (i11 != 0) {
                s(pointerId3, this.f37258r);
                return;
            }
            return;
        }
        if (actionMasked != 6) {
            return;
        }
        int pointerId4 = motionEvent.getPointerId(actionIndex);
        if (this.f37242a == 1 && pointerId4 == this.f37244c) {
            int pointerCount2 = motionEvent.getPointerCount();
            while (true) {
                if (i11 >= pointerCount2) {
                    i10 = -1;
                    break;
                }
                int pointerId5 = motionEvent.getPointerId(i11);
                if (pointerId5 != this.f37244c) {
                    View viewH3 = h((int) motionEvent.getX(i11), (int) motionEvent.getY(i11));
                    View view2 = this.f37258r;
                    if (viewH3 == view2 && s(pointerId5, view2)) {
                        i10 = this.f37244c;
                        break;
                    }
                }
                i11++;
            }
            if (i10 == -1) {
                l();
            }
        }
        e(pointerId4);
    }

    public final void l() {
        VelocityTracker velocityTracker = this.f37252l;
        float f10 = this.f37253m;
        velocityTracker.computeCurrentVelocity(1000, f10);
        float xVelocity = this.f37252l.getXVelocity(this.f37244c);
        float fAbs = Math.abs(xVelocity);
        float f11 = this.f37254n;
        if (fAbs < f11) {
            xVelocity = 0.0f;
        } else if (fAbs > f10) {
            xVelocity = xVelocity > 0.0f ? f10 : -f10;
        }
        float yVelocity = this.f37252l.getYVelocity(this.f37244c);
        float fAbs2 = Math.abs(yVelocity);
        if (fAbs2 < f11) {
            f10 = 0.0f;
        } else if (fAbs2 <= f10) {
            f10 = yVelocity;
        } else if (yVelocity <= 0.0f) {
            f10 = -f10;
        }
        this.f37259s = true;
        this.f37257q.h(this.f37258r, xVelocity, f10);
        this.f37259s = false;
        if (this.f37242a == 1) {
            p(0);
        }
    }

    public final void m(float f10, float f11, int i10) {
        c(f10, f11, i10, 1);
        c(f11, f10, i10, 4);
        c(f10, f11, i10, 2);
        c(f11, f10, i10, 8);
    }

    public final void n(float f10, float f11, int i10) {
        float[] fArr = this.f37245d;
        if (fArr == null || fArr.length <= i10) {
            int i11 = i10 + 1;
            float[] fArr2 = new float[i11];
            float[] fArr3 = new float[i11];
            float[] fArr4 = new float[i11];
            float[] fArr5 = new float[i11];
            int[] iArr = new int[i11];
            int[] iArr2 = new int[i11];
            int[] iArr3 = new int[i11];
            if (fArr != null) {
                System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
                float[] fArr6 = this.f37246e;
                System.arraycopy(fArr6, 0, fArr3, 0, fArr6.length);
                float[] fArr7 = this.f37247f;
                System.arraycopy(fArr7, 0, fArr4, 0, fArr7.length);
                float[] fArr8 = this.f37248g;
                System.arraycopy(fArr8, 0, fArr5, 0, fArr8.length);
                int[] iArr4 = this.f37249h;
                System.arraycopy(iArr4, 0, iArr, 0, iArr4.length);
                int[] iArr5 = this.f37250i;
                System.arraycopy(iArr5, 0, iArr2, 0, iArr5.length);
                int[] iArr6 = this.j;
                System.arraycopy(iArr6, 0, iArr3, 0, iArr6.length);
            }
            this.f37245d = fArr2;
            this.f37246e = fArr3;
            this.f37247f = fArr4;
            this.f37248g = fArr5;
            this.f37249h = iArr;
            this.f37250i = iArr2;
            this.j = iArr3;
        }
        float[] fArr9 = this.f37245d;
        this.f37247f[i10] = f10;
        fArr9[i10] = f10;
        float[] fArr10 = this.f37246e;
        this.f37248g[i10] = f11;
        fArr10[i10] = f11;
        int[] iArr7 = this.f37249h;
        int i12 = (int) f10;
        int i13 = (int) f11;
        CoordinatorLayout coordinatorLayout = this.f37260t;
        int i14 = i12 < coordinatorLayout.getLeft() + this.f37255o ? 1 : 0;
        if (i13 < coordinatorLayout.getTop() + this.f37255o) {
            i14 |= 4;
        }
        if (i12 > coordinatorLayout.getRight() - this.f37255o) {
            i14 |= 2;
        }
        if (i13 > coordinatorLayout.getBottom() - this.f37255o) {
            i14 |= 8;
        }
        iArr7[i10] = i14;
        this.f37251k |= 1 << i10;
    }

    public final void o(MotionEvent motionEvent) {
        int pointerCount = motionEvent.getPointerCount();
        for (int i10 = 0; i10 < pointerCount; i10++) {
            int pointerId = motionEvent.getPointerId(i10);
            if (j(pointerId)) {
                float x2 = motionEvent.getX(i10);
                float y8 = motionEvent.getY(i10);
                this.f37247f[pointerId] = x2;
                this.f37248g[pointerId] = y8;
            }
        }
    }

    public final void p(int i10) {
        this.f37260t.removeCallbacks(this.u);
        if (this.f37242a != i10) {
            this.f37242a = i10;
            this.f37257q.f(i10);
            if (this.f37242a == 0) {
                this.f37258r = null;
            }
        }
    }

    public final boolean q(int i10, int i11) {
        if (this.f37259s) {
            return i(i10, i11, (int) this.f37252l.getXVelocity(this.f37244c), (int) this.f37252l.getYVelocity(this.f37244c));
        }
        throw new IllegalStateException("Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased");
    }

    /* JADX WARN: Code duplicated, block: B:52:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:61:0x00ed  */
    public final boolean r(MotionEvent motionEvent) {
        View viewH;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            a();
        }
        if (this.f37252l == null) {
            this.f37252l = VelocityTracker.obtain();
        }
        this.f37252l.addMovement(motionEvent);
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y8 = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            n(x2, y8, pointerId);
            View viewH2 = h((int) x2, (int) y8);
            if (viewH2 == this.f37258r && this.f37242a == 2) {
                s(pointerId, viewH2);
            }
            int i10 = this.f37249h[pointerId];
        } else if (actionMasked == 1) {
            a();
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                a();
            } else if (actionMasked == 5) {
                int pointerId2 = motionEvent.getPointerId(actionIndex);
                float x10 = motionEvent.getX(actionIndex);
                float y9 = motionEvent.getY(actionIndex);
                n(x10, y9, pointerId2);
                int i11 = this.f37242a;
                if (i11 == 0) {
                    int i12 = this.f37249h[pointerId2];
                } else if (i11 == 2 && (viewH = h((int) x10, (int) y9)) == this.f37258r) {
                    s(pointerId2, viewH);
                }
            } else if (actionMasked == 6) {
                e(motionEvent.getPointerId(actionIndex));
            }
        } else if (this.f37245d != null && this.f37246e != null) {
            int pointerCount = motionEvent.getPointerCount();
            for (int i13 = 0; i13 < pointerCount; i13++) {
                int pointerId3 = motionEvent.getPointerId(i13);
                if (j(pointerId3)) {
                    float x11 = motionEvent.getX(i13);
                    float y10 = motionEvent.getY(i13);
                    float f10 = x11 - this.f37245d[pointerId3];
                    float f11 = y10 - this.f37246e[pointerId3];
                    View viewH3 = h((int) x11, (int) y10);
                    boolean z10 = viewH3 != null && d(viewH3, f10, f11);
                    if (!z10) {
                        m(f10, f11, pointerId3);
                        if (this.f37242a != 1) {
                            break;
                        }
                    } else {
                        int left = viewH3.getLeft();
                        AbstractC0401c abstractC0401c = this.f37257q;
                        int iA = abstractC0401c.a(((int) f10) + left, viewH3);
                        int top = viewH3.getTop();
                        int iB = abstractC0401c.b(((int) f11) + top, viewH3);
                        int iC = abstractC0401c.c(viewH3);
                        int iD = abstractC0401c.d();
                        if ((iC == 0 || (iC > 0 && iA == left)) && (iD == 0 || (iD > 0 && iB == top))) {
                            break;
                        }
                        m(f10, f11, pointerId3);
                        if (this.f37242a != 1 || (z10 && s(pointerId3, viewH3))) {
                            break;
                        }
                    }
                }
            }
            o(motionEvent);
        }
        return this.f37242a == 1;
    }

    public final boolean s(int i10, View view) {
        if (view == this.f37258r && this.f37244c == i10) {
            return true;
        }
        if (view == null || !this.f37257q.i(i10, view)) {
            return false;
        }
        this.f37244c = i10;
        b(i10, view);
        return true;
    }
}
