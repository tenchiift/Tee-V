package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SoundEffectConstants;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.animation.Interpolator;
import android.widget.EdgeEffect;
import android.widget.Scroller;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes3.dex */
public class PPSGalleryView extends ViewGroup {
    private static final int R = -1;
    private static final int W = 0;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private static final int f19759aa = 1;

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private static final int f19760ab = 2;
    private static final int al = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f19761c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f19762d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f19763e = 2;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final boolean f19766h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f19767i = 25;
    private static final int j = 16;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final int f19768k = 400;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final int f19769l = 1;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final int f19770m = 600;
    private Parcelable A;
    private float B;
    private float C;
    private f D;
    private int E;
    private boolean F;
    private boolean G;
    private float H;
    private float I;
    private float J;
    private float K;
    private int L;
    private boolean M;
    private boolean N;
    private int O;
    private int P;
    private int Q;
    private VelocityTracker S;
    private int T;
    private int U;
    private int V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    int f19771a;

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private boolean f19772ac;

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private boolean f19773ad;

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private boolean f19774ae;

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private int f19775af;

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private int f19776ag;

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private List<d> f19777ah;
    private g ai;
    private int aj;
    private int ak;
    private EdgeEffect am;
    private EdgeEffect an;
    private int ao;
    private ArrayList<View> ap;
    private final Runnable ar;
    private int as;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    e f19778b;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f19779n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private int f19780o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f19781p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f19782q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f19783r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19784s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f19785t;
    private Scroller u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private final ArrayList<a> f19786v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private final a f19787w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private ClassLoader f19788x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private final Rect f19789y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private Drawable f19790z;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Comparator<a> f19764f = new Comparator<a>() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.1
        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(a aVar, a aVar2) {
            return aVar.f19796b - aVar2.f19796b;
        }
    };

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final Interpolator f19765g = new Interpolator() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.2
        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f10) {
            float f11 = f10 - 1.0f;
            return (f11 * f11 * f11 * f11 * f11) + 1.0f;
        }
    };
    private static final i aq = new i();

    public PPSGalleryView(Context context) {
        super(context);
        this.f19782q = -1;
        this.f19786v = new ArrayList<>();
        this.f19787w = new a();
        this.f19788x = null;
        this.f19789y = new Rect();
        this.A = null;
        this.B = -3.4028235E38f;
        this.C = Float.MAX_VALUE;
        this.L = 1;
        this.Q = -1;
        this.f19772ac = true;
        this.ar = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.3
            @Override // java.lang.Runnable
            public void run() {
                PPSGalleryView.this.setScrollState(0);
                PPSGalleryView.this.c();
            }
        };
        this.as = 0;
        i();
    }

    public PPSGalleryView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19782q = -1;
        this.f19786v = new ArrayList<>();
        this.f19787w = new a();
        this.f19788x = null;
        this.f19789y = new Rect();
        this.A = null;
        this.B = -3.4028235E38f;
        this.C = Float.MAX_VALUE;
        this.L = 1;
        this.Q = -1;
        this.f19772ac = true;
        this.ar = new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView.3
            @Override // java.lang.Runnable
            public void run() {
                PPSGalleryView.this.setScrollState(0);
                PPSGalleryView.this.c();
            }
        };
        this.as = 0;
        i();
    }

    private int a(int i10, float f10, int i11, int i12) {
        if (Math.abs(i12) <= this.V || Math.abs(i11) <= this.T) {
            i10 += (int) (f10 + (i10 >= this.f19771a ? 0.4f : 0.6f));
        } else if (i11 <= 0) {
            i10++;
        }
        if (this.f19786v.size() > 0) {
            return Math.max(this.f19786v.get(0).f19796b, Math.min(i10, ((a) a9.b.b(1, this.f19786v)).f19796b));
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a A[PHI: r5 r6 r7
      0x002a: PHI (r5v5 int) = (r5v2 int), (r5v1 int), (r5v6 int) binds: [B:24:0x004e, B:21:0x0040, B:14:0x0028] A[DONT_GENERATE, DONT_INLINE]
      0x002a: PHI (r6v6 float) = (r6v2 float), (r6v3 float), (r6v1 float) binds: [B:24:0x004e, B:21:0x0040, B:14:0x0028] A[DONT_GENERATE, DONT_INLINE]
      0x002a: PHI (r7v5 int) = (r7v1 int), (r7v2 int), (r7v6 int) binds: [B:24:0x004e, B:21:0x0040, B:14:0x0028] A[DONT_GENERATE, DONT_INLINE]] */
    private int a(int i10, int i11, float f10, int i12, a aVar, float f11) {
        for (int i13 = this.f19771a - 1; i13 >= 0; i13--) {
            a aVar2 = null;
            if (f10 < f11 || i13 >= i10) {
                if (aVar == null || i13 != aVar.f19796b) {
                    f10 += a(i13, i12 + 1).f19798d;
                    i11++;
                    if (i12 >= 0) {
                        aVar2 = this.f19786v.get(i12);
                    }
                } else {
                    f10 += aVar.f19798d;
                    i12--;
                    if (i12 >= 0) {
                        aVar2 = this.f19786v.get(i12);
                    }
                }
                aVar = aVar2;
            } else {
                if (aVar == null) {
                    break;
                }
                if (i13 == aVar.f19796b && !aVar.f19797c) {
                    this.f19786v.remove(i12);
                    this.f19778b.a(this, i13, aVar.f19795a);
                    i12--;
                    i11--;
                    if (i12 >= 0) {
                        aVar2 = this.f19786v.get(i12);
                    }
                    aVar = aVar2;
                }
            }
        }
        return i11;
    }

    private Rect a(Rect rect, View view) {
        if (rect == null) {
            rect = new Rect();
        }
        if (view == null) {
            rect.set(0, 0, 0, 0);
            return rect;
        }
        rect.top = view.getTop();
        rect.bottom = view.getBottom();
        rect.left = view.getLeft();
        rect.right = view.getRight();
        while (true) {
            ViewParent parent = view.getParent();
            if (!(parent instanceof ViewGroup) || parent == this) {
                break;
            }
            view = (ViewGroup) parent;
            rect.top = view.getTop() + rect.top;
            rect.bottom = view.getBottom() + rect.bottom;
            rect.left = view.getLeft() + rect.left;
            rect.right = view.getRight() + rect.right;
        }
        return rect;
    }

    private void a(int i10, int i11, int i12, int i13) {
        if (i11 > 0 && !this.f19786v.isEmpty()) {
            if (!this.u.isFinished()) {
                this.u.setFinalX(getCurrentItem() * getClientViewWidth());
                return;
            } else {
                scrollTo((int) ((getScrollX() / (((i11 - getPaddingLeft()) - getPaddingRight()) + i13)) * (((i10 - getPaddingLeft()) - getPaddingRight()) + i12)), getScrollY());
                return;
            }
        }
        a aVarB = b(this.f19771a);
        int iMin = (int) ((aVarB != null ? Math.min(aVarB.f19799e, this.C) : 0.0f) * ((i10 - getPaddingLeft()) - getPaddingRight()));
        if (iMin != getScrollX()) {
            a(false);
            scrollTo(iMin, getScrollY());
        }
    }

    private void a(int i10, int i11, int i12, int i13, int i14) {
        int iAbs;
        int clientViewWidth = getClientViewWidth();
        int i15 = clientViewWidth / 2;
        float f10 = clientViewWidth;
        float f11 = i15;
        float fA = (a(Math.min(1.0f, (Math.abs(i13) * 1.0f) / f10)) * f11) + f11;
        int iAbs2 = Math.abs(i10);
        if (iAbs2 > 0) {
            iAbs = Math.round(Math.abs(fA / iAbs2) * 1000.0f) * 4;
        } else {
            iAbs = (int) (((Math.abs(i13) / ((this.f19778b.a(this.f19771a) * f10) + this.E)) + 1.0f) * 100.0f);
        }
        int iMin = Math.min(iAbs, 600);
        this.f19783r = false;
        this.u.startScroll(i11, i12, i13, i14, iMin);
        postInvalidateOnAnimation();
    }

    private void a(int i10, int i11, int i12, int i13, int i14, int i15, int i16) {
        a aVarA;
        int i17 = (i15 - i11) - i13;
        for (int i18 = 0; i18 < i10; i18++) {
            View childAt = getChildAt(i18);
            if (childAt.getVisibility() != 8) {
                h hVar = (h) childAt.getLayoutParams();
                if (!hVar.f19809b && (aVarA = a(childAt)) != null) {
                    float f10 = i17;
                    int i19 = ((int) (aVarA.f19799e * f10)) + i11;
                    if (hVar.f19812e) {
                        hVar.f19812e = false;
                        childAt.measure(View.MeasureSpec.makeMeasureSpec((int) (f10 * hVar.f19811d), 1073741824), View.MeasureSpec.makeMeasureSpec((i16 - i12) - i14, 1073741824));
                    }
                    childAt.layout(i19, i12, childAt.getMeasuredWidth() + i19, childAt.getMeasuredHeight() + i12);
                }
            }
        }
    }

    private void a(int i10, boolean z10, int i11, boolean z11) {
        int iMax;
        a aVarB = b(i10);
        if (aVarB != null) {
            iMax = (int) (Math.max(this.B, Math.min(aVarB.f19799e, this.C)) * getClientViewWidth());
        } else {
            iMax = 0;
        }
        if (z10) {
            a(iMax, 0, i11);
            if (z11) {
                h(i10);
                return;
            }
            return;
        }
        if (z11) {
            h(i10);
        }
        a(false);
        scrollTo(iMax, 0);
        f(iMax);
    }

    private void a(MotionEvent motionEvent) {
        d(motionEvent);
        this.H = motionEvent.getX(motionEvent.findPointerIndex(this.Q));
    }

    private void a(a aVar, int i10, int i11, float f10) {
        int i12;
        int i13;
        int size = this.f19786v.size();
        float fA = aVar.f19799e;
        int i14 = aVar.f19796b;
        int i15 = i14 - 1;
        this.B = i14 == 0 ? fA : -3.4028235E38f;
        int i16 = i11 - 1;
        this.C = i14 == i16 ? (aVar.f19798d + fA) - 1.0f : Float.MAX_VALUE;
        int i17 = i10 - 1;
        while (i17 >= 0) {
            a aVar2 = this.f19786v.get(i17);
            while (true) {
                i13 = aVar2.f19796b;
                if (i15 <= i13) {
                    break;
                }
                fA -= this.f19778b.a(i15) + f10;
                i15--;
            }
            fA -= aVar2.f19798d + f10;
            aVar2.f19799e = fA;
            if (i13 == 0) {
                this.B = fA;
            }
            i17--;
            i15--;
        }
        float fA2 = aVar.f19799e + aVar.f19798d + f10;
        int i18 = aVar.f19796b + 1;
        int i19 = i10 + 1;
        while (i19 < size) {
            a aVar3 = this.f19786v.get(i19);
            while (true) {
                i12 = aVar3.f19796b;
                if (i18 >= i12) {
                    break;
                }
                fA2 += this.f19778b.a(i18) + f10;
                i18++;
            }
            if (i12 == i16) {
                this.C = (aVar3.f19798d + fA2) - 1.0f;
            }
            aVar3.f19799e = fA2;
            fA2 += aVar3.f19798d + f10;
            i19++;
            i18++;
        }
    }

    private void a(a aVar, int i10, a aVar2) {
        a aVar3;
        a aVar4;
        int iA = this.f19778b.a();
        int clientViewWidth = getClientViewWidth();
        float f10 = clientViewWidth > 0 ? this.E / clientViewWidth : 0.0f;
        if (aVar2 != null) {
            int i11 = aVar2.f19796b;
            int i12 = aVar.f19796b;
            if (i11 < i12) {
                float fA = aVar2.f19799e + aVar2.f19798d + f10;
                int i13 = i11 + 1;
                int i14 = 0;
                while (i13 <= aVar.f19796b && i14 < this.f19786v.size()) {
                    while (true) {
                        aVar4 = this.f19786v.get(i14);
                        if (i13 <= aVar4.f19796b || i14 >= this.f19786v.size() - 1) {
                            break;
                        } else {
                            i14++;
                        }
                    }
                    while (i13 < aVar4.f19796b) {
                        fA += this.f19778b.a(i13) + f10;
                        i13++;
                    }
                    aVar4.f19799e = fA;
                    fA += aVar4.f19798d + f10;
                    i13++;
                }
            } else if (i11 > i12) {
                int size = this.f19786v.size() - 1;
                float fA2 = aVar2.f19799e;
                while (true) {
                    i11--;
                    if (i11 < aVar.f19796b || size < 0) {
                        break;
                    }
                    while (true) {
                        aVar3 = this.f19786v.get(size);
                        if (i11 >= aVar3.f19796b || size <= 0) {
                            break;
                        } else {
                            size--;
                        }
                    }
                    while (i11 > aVar3.f19796b) {
                        fA2 -= this.f19778b.a(i11) + f10;
                        i11--;
                    }
                    fA2 -= aVar3.f19798d + f10;
                    aVar3.f19799e = fA2;
                }
            }
        }
        a(aVar, i10, iA, f10);
    }

    private void a(boolean z10) {
        boolean z11 = this.as == 2;
        if (z11) {
            setScrollingCacheEnabledStatus(false);
            if (!this.u.isFinished()) {
                this.u.abortAnimation();
                int scrollX = getScrollX();
                int scrollY = getScrollY();
                int currX = this.u.getCurrX();
                int currY = this.u.getCurrY();
                if (scrollX != currX || scrollY != currY) {
                    scrollTo(currX, currY);
                    if (currX != scrollX) {
                        f(currX);
                    }
                }
            }
        }
        this.G = false;
        for (int i10 = 0; i10 < this.f19786v.size(); i10++) {
            a aVar = this.f19786v.get(i10);
            if (aVar.f19797c) {
                aVar.f19797c = false;
                z11 = true;
            }
        }
        if (z11) {
            if (z10) {
                postOnAnimation(this.ar);
            } else {
                this.ar.run();
            }
        }
    }

    private boolean a(float f10, float f11) {
        if (f10 >= this.O || f11 <= 0.0f) {
            return f10 > ((float) (getWidth() - this.O)) && f11 < 0.0f;
        }
        return true;
    }

    private boolean a(MotionEvent motionEvent, boolean z10) {
        if (!this.M) {
            return z10;
        }
        VelocityTracker velocityTracker = this.S;
        velocityTracker.computeCurrentVelocity(1000, this.U);
        int xVelocity = (int) velocityTracker.getXVelocity(this.Q);
        this.G = true;
        int clientViewWidth = getClientViewWidth();
        int scrollX = getScrollX();
        a aVarN = n();
        if (aVarN == null) {
            return m();
        }
        float f10 = clientViewWidth;
        a(a(aVarN.f19796b, ((scrollX / f10) - aVarN.f19799e) / (aVarN.f19798d + (this.E / f10)), xVelocity, (int) (motionEvent.getX(motionEvent.findPointerIndex(this.Q)) - this.J)), true, true, xVelocity);
        return m();
    }

    private void b(int i10, float f10, int i11) {
        List<d> list = this.f19777ah;
        if (list != null) {
            int size = list.size();
            for (int i12 = 0; i12 < size; i12++) {
                d dVar = this.f19777ah.get(i12);
                if (dVar != null) {
                    dVar.a(i10, f10, i11);
                }
            }
        }
    }

    private void b(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        this.H = motionEvent.getX(actionIndex);
        this.Q = motionEvent.getPointerId(actionIndex);
    }

    private void b(boolean z10) {
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            getChildAt(i10).setLayerType(z10 ? this.aj : 0, null);
        }
    }

    private boolean b(float f10) {
        boolean z10;
        boolean z11;
        float f11 = this.H - f10;
        this.H = f10;
        float scrollX = getScrollX() + f11;
        float clientViewWidth = getClientViewWidth();
        float f12 = this.B * clientViewWidth;
        float f13 = this.C * clientViewWidth;
        boolean z12 = false;
        a aVar = this.f19786v.get(0);
        a aVar2 = (a) a9.b.b(1, this.f19786v);
        if (aVar.f19796b != 0) {
            f12 = aVar.f19799e * clientViewWidth;
            z10 = false;
        } else {
            z10 = true;
        }
        if (aVar2.f19796b != this.f19778b.a() - 1) {
            f13 = aVar2.f19799e * clientViewWidth;
            z11 = false;
        } else {
            z11 = true;
        }
        if (scrollX < f12) {
            if (z10) {
                this.am.onPull(Math.abs(f12 - scrollX) / clientViewWidth);
                z12 = true;
            }
            scrollX = f12;
        } else if (scrollX > f13) {
            if (z11) {
                this.an.onPull(Math.abs(scrollX - f13) / clientViewWidth);
                z12 = true;
            }
            scrollX = f13;
        }
        int i10 = (int) scrollX;
        this.H = (scrollX - i10) + this.H;
        scrollTo(i10, getScrollY());
        f(i10);
        return z12;
    }

    private boolean b(MotionEvent motionEvent, boolean z10) {
        if (!this.M) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.Q);
            if (iFindPointerIndex == -1) {
                return m();
            }
            float x2 = motionEvent.getX(iFindPointerIndex);
            float fAbs = Math.abs(x2 - this.H);
            float y8 = motionEvent.getY(iFindPointerIndex);
            float fAbs2 = Math.abs(y8 - this.I);
            if (fAbs > this.P && fAbs > fAbs2) {
                this.M = true;
                d(true);
                float f10 = this.J;
                this.H = x2 - f10 > 0.0f ? f10 + this.P : f10 - this.P;
                this.I = y8;
                setScrollState(1);
                setScrollingCacheEnabledStatus(true);
                ViewParent parent = getParent();
                if (parent != null) {
                    parent.requestDisallowInterceptTouchEvent(true);
                }
            }
        }
        return this.M ? b(motionEvent.getX(motionEvent.findPointerIndex(this.Q))) | z10 : z10;
    }

    private void c(MotionEvent motionEvent) {
        this.u.abortAnimation();
        this.G = false;
        c();
        float x2 = motionEvent.getX();
        this.J = x2;
        this.H = x2;
        float y8 = motionEvent.getY();
        this.K = y8;
        this.I = y8;
        this.Q = motionEvent.getPointerId(0);
    }

    private boolean c(boolean z10) {
        if (!this.M) {
            return z10;
        }
        a(this.f19771a, true, 0, false);
        return m();
    }

    private void d(int i10) {
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            h hVar = (h) getChildAt(i11).getLayoutParams();
            if (!hVar.f19809b) {
                hVar.f19811d = 0.0f;
            }
        }
        a(i10, false, true);
        requestLayout();
    }

    private void d(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.Q) {
            int i10 = actionIndex == 0 ? 1 : 0;
            this.H = motionEvent.getX(i10);
            this.Q = motionEvent.getPointerId(i10);
            VelocityTracker velocityTracker = this.S;
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
        }
    }

    private void d(boolean z10) {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(z10);
        }
    }

    private void e(int i10) {
        int iMakeMeasureSpec;
        this.F = true;
        c();
        this.F = false;
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() != 8) {
                h hVar = (h) childAt.getLayoutParams();
                if (hVar == null) {
                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 1073741824);
                } else if (!hVar.f19809b) {
                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec((int) (i10 * hVar.f19811d), 1073741824);
                }
                childAt.measure(iMakeMeasureSpec, this.f19780o);
            }
        }
    }

    private void f() {
        setWillNotDraw(false);
        setDescendantFocusability(InputConfigFlags.CFG_LAZY_PARSING);
        setFocusable(true);
    }

    private boolean f(int i10) {
        if (this.f19786v.size() == 0) {
            if (this.f19772ac) {
                return false;
            }
            this.f19773ad = false;
            a(0, 0.0f, 0);
            if (this.f19773ad) {
                return false;
            }
            throw new IllegalStateException("onPageScrolled did not call superclass implementation");
        }
        a aVarN = n();
        if (aVarN == null) {
            return false;
        }
        int clientViewWidth = getClientViewWidth();
        int i11 = this.E;
        int i12 = clientViewWidth + i11;
        float f10 = clientViewWidth;
        int i13 = aVarN.f19796b;
        float f11 = ((i10 / f10) - aVarN.f19799e) / (aVarN.f19798d + (i11 / f10));
        this.f19773ad = false;
        a(i13, f11, (int) (i12 * f11));
        if (this.f19773ad) {
            return true;
        }
        throw new IllegalStateException("onPageScrolled did not call superclass implementation");
    }

    private void g() {
        setOnApplyWindowInsetsListener(new c(this));
    }

    private void g(int i10) {
        List<d> list = this.f19777ah;
        if (list != null) {
            int size = list.size();
            for (int i11 = 0; i11 < size; i11++) {
                d dVar = this.f19777ah.get(i11);
                if (dVar != null) {
                    dVar.b(i10);
                }
            }
        }
    }

    private int getClientViewWidth() {
        return (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
    }

    private void h() {
        Context context = getContext();
        this.u = new Scroller(context, f19765g);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        float f10 = context.getResources().getDisplayMetrics().density;
        this.P = viewConfiguration.getScaledPagingTouchSlop();
        this.T = (int) (400.0f * f10);
        this.U = viewConfiguration.getScaledMaximumFlingVelocity();
        this.am = new EdgeEffect(context);
        this.an = new EdgeEffect(context);
        this.V = (int) (25.0f * f10);
        this.ak = (int) (2.0f * f10);
        this.f19775af = (int) (f10 * 16.0f);
        setAccessibilityDelegate(new b(this));
        if (getImportantForAccessibility() == 0) {
            setImportantForAccessibility(1);
        }
    }

    private void h(int i10) {
        List<d> list = this.f19777ah;
        if (list != null) {
            int size = list.size();
            for (int i11 = 0; i11 < size; i11++) {
                d dVar = this.f19777ah.get(i11);
                if (dVar != null) {
                    dVar.a(i10);
                }
            }
        }
    }

    private void i() {
        f();
        h();
        g();
    }

    private void j() {
        int i10 = 0;
        while (i10 < getChildCount()) {
            if (!((h) getChildAt(i10).getLayoutParams()).f19809b) {
                removeViewAt(i10);
                i10--;
            }
            i10++;
        }
    }

    private void k() {
        a aVarA;
        this.f19778b.b(this);
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            h hVar = (h) childAt.getLayoutParams();
            hVar.f19814g = i10;
            if (!hVar.f19809b && hVar.f19811d == 0.0f && (aVarA = a(childAt)) != null) {
                hVar.f19811d = aVarA.f19798d;
                hVar.f19813f = aVarA.f19796b;
            }
        }
        l();
        if (hasFocus()) {
            View viewFindFocus = findFocus();
            a aVarB = viewFindFocus != null ? b(viewFindFocus) : null;
            if (aVarB == null || aVarB.f19796b != this.f19771a) {
                for (int i11 = 0; i11 < getChildCount(); i11++) {
                    View childAt2 = getChildAt(i11);
                    a aVarA2 = a(childAt2);
                    if (aVarA2 != null && aVarA2.f19796b == this.f19771a && childAt2.requestFocus(2)) {
                        return;
                    }
                }
            }
        }
    }

    private void l() {
        if (this.ao != 0) {
            ArrayList<View> arrayList = this.ap;
            if (arrayList == null) {
                this.ap = new ArrayList<>();
            } else {
                arrayList.clear();
            }
            int childCount = getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                this.ap.add(getChildAt(i10));
            }
            Collections.sort(this.ap, aq);
        }
    }

    private boolean m() {
        this.Q = -1;
        o();
        this.am.onRelease();
        this.an.onRelease();
        return this.am.isFinished() || this.an.isFinished();
    }

    private a n() {
        int i10;
        int clientViewWidth = getClientViewWidth();
        float f10 = 0.0f;
        float scrollX = clientViewWidth > 0 ? getScrollX() / clientViewWidth : 0.0f;
        float f11 = clientViewWidth > 0 ? this.E / clientViewWidth : 0.0f;
        a aVar = null;
        float f12 = 0.0f;
        int i11 = -1;
        int i12 = 0;
        boolean z10 = true;
        while (i12 < this.f19786v.size()) {
            a aVar2 = this.f19786v.get(i12);
            if (!z10 && aVar2.f19796b != (i10 = i11 + 1)) {
                aVar2 = this.f19787w;
                aVar2.f19799e = f10 + f12 + f11;
                aVar2.f19796b = i10;
                aVar2.f19798d = this.f19778b.a(i10);
                i12--;
            }
            a aVar3 = aVar2;
            f10 = aVar3.f19799e;
            float f13 = aVar3.f19798d + f10 + f11;
            if (!z10 && scrollX < f10) {
                break;
            }
            if (scrollX < f13 || i12 == this.f19786v.size() - 1) {
                return aVar3;
            }
            int i13 = aVar3.f19796b;
            float f14 = aVar3.f19798d;
            i12++;
            i11 = i13;
            f12 = f14;
            aVar = aVar3;
            z10 = false;
        }
        return aVar;
    }

    private void o() {
        this.M = false;
        this.f19774ae = false;
        VelocityTracker velocityTracker = this.S;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.S = null;
        }
    }

    private void setScrollingCacheEnabledStatus(boolean z10) {
        if (this.N != z10) {
            this.N = z10;
        }
    }

    public float a(float f10) {
        return (float) Math.sin((f10 - 0.5f) * 0.47123894f);
    }

    public a a(int i10, int i11) {
        a aVar = new a();
        aVar.f19796b = i10;
        aVar.f19795a = this.f19778b.a(this, i10);
        aVar.f19798d = this.f19778b.a(i10);
        if (i11 < 0 || i11 >= this.f19786v.size()) {
            this.f19786v.add(aVar);
            return aVar;
        }
        this.f19786v.add(i11, aVar);
        return aVar;
    }

    public a a(View view) {
        for (int i10 = 0; i10 < this.f19786v.size(); i10++) {
            a aVar = this.f19786v.get(i10);
            if (this.f19778b.a(view, aVar.f19795a)) {
                return aVar;
            }
        }
        return null;
    }

    public void a() {
        List<d> list = this.f19777ah;
        if (list != null) {
            list.clear();
        }
    }

    public void a(int i10) {
        a aVarB;
        a aVarA;
        float paddingLeft;
        int i11 = this.f19771a;
        if (i11 != i10) {
            aVarB = b(i11);
            this.f19771a = i10;
        } else {
            aVarB = null;
        }
        if (this.f19778b == null) {
            l();
            return;
        }
        if (this.G) {
            l();
            return;
        }
        if (getWindowToken() == null) {
            return;
        }
        this.f19778b.a((ViewGroup) this);
        int i12 = this.L;
        int iMax = Math.max(0, this.f19771a - i12);
        int iA = this.f19778b.a();
        int iMin = Math.min(iA - 1, this.f19771a + i12);
        if (iA != this.f19781p) {
            throw new IllegalStateException("populate exception");
        }
        int i13 = 0;
        while (true) {
            if (i13 < this.f19786v.size()) {
                aVarA = this.f19786v.get(i13);
                int i14 = aVarA.f19796b;
                int i15 = this.f19771a;
                if (i14 >= i15) {
                    if (i14 == i15) {
                        break;
                    } else {
                        break;
                    }
                }
                i13++;
            }
            aVarA = null;
            break;
        }
        if (aVarA == null && iA > 0) {
            aVarA = a(this.f19771a, i13);
        }
        if (aVarA != null) {
            int i16 = i13 - 1;
            a aVar = i16 >= 0 ? this.f19786v.get(i16) : null;
            int clientViewWidth = getClientViewWidth();
            if (clientViewWidth <= 0) {
                paddingLeft = 0.0f;
            } else {
                paddingLeft = (getPaddingLeft() / clientViewWidth) + (2.0f - aVarA.f19798d);
            }
            int iA2 = a(iMax, i13, 0.0f, i16, aVar, paddingLeft);
            float f10 = aVarA.f19798d;
            int i17 = iA2 + 1;
            if (f10 < 2.0f) {
                a aVar2 = i17 < this.f19786v.size() ? this.f19786v.get(i17) : null;
                float paddingRight = clientViewWidth > 0 ? (getPaddingRight() / clientViewWidth) + 2.0f : 0.0f;
                int i18 = this.f19771a;
                while (true) {
                    i18++;
                    if (i18 >= iA) {
                        break;
                    }
                    if (f10 < paddingRight || i18 <= iMin) {
                        if (aVar2 == null || i18 != aVar2.f19796b) {
                            a aVarA2 = a(i18, i17);
                            i17++;
                            f10 += aVarA2.f19798d;
                            aVar2 = i17 < this.f19786v.size() ? this.f19786v.get(i17) : null;
                        } else {
                            f10 += aVar2.f19798d;
                            i17++;
                            if (i17 < this.f19786v.size()) {
                            }
                        }
                    } else {
                        if (aVar2 == null) {
                            break;
                        }
                        if (i18 == aVar2.f19796b && !aVar2.f19797c) {
                            this.f19786v.remove(i17);
                            this.f19778b.a(this, i18, aVar2.f19795a);
                            if (i17 < this.f19786v.size()) {
                            }
                        }
                    }
                }
            }
            a(aVarA, iA2, aVarB);
            this.f19778b.b(this, this.f19771a, aVarA.f19795a);
        }
        k();
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0065  */
    public void a(int i10, float f10, int i11) {
        int iMax;
        int width;
        int left;
        if (this.f19776ag > 0) {
            int scrollX = getScrollX();
            int paddingLeft = getPaddingLeft();
            int paddingRight = getPaddingRight();
            int width2 = getWidth();
            int childCount = getChildCount();
            for (int i12 = 0; i12 < childCount; i12++) {
                View childAt = getChildAt(i12);
                h hVar = (h) childAt.getLayoutParams();
                if (hVar.f19809b) {
                    int i13 = hVar.f19810c & 7;
                    if (i13 != 1) {
                        if (i13 == 3) {
                            width = childAt.getWidth() + paddingLeft;
                        } else if (i13 != 5) {
                            width = paddingLeft;
                        } else {
                            iMax = (width2 - paddingRight) - childAt.getMeasuredWidth();
                            paddingRight += childAt.getMeasuredWidth();
                        }
                        left = (paddingLeft + scrollX) - childAt.getLeft();
                        if (left != 0) {
                            childAt.offsetLeftAndRight(left);
                        }
                        paddingLeft = width;
                    } else {
                        iMax = Math.max((width2 - childAt.getMeasuredWidth()) / 2, paddingLeft);
                    }
                    int i14 = iMax;
                    width = paddingLeft;
                    paddingLeft = i14;
                    left = (paddingLeft + scrollX) - childAt.getLeft();
                    if (left != 0) {
                        childAt.offsetLeftAndRight(left);
                    }
                    paddingLeft = width;
                }
            }
        }
        b(i10, f10, i11);
        if (this.ai != null) {
            int scrollX2 = getScrollX();
            int childCount2 = getChildCount();
            for (int i15 = 0; i15 < childCount2; i15++) {
                View childAt2 = getChildAt(i15);
                if (!((h) childAt2.getLayoutParams()).f19809b) {
                    this.ai.a(childAt2, (childAt2.getLeft() - scrollX2) / getClientViewWidth());
                }
            }
        }
        this.f19773ad = true;
    }

    public void a(int i10, int i11, int i12) {
        int scrollX;
        if (getChildCount() == 0) {
            setScrollingCacheEnabledStatus(false);
            return;
        }
        Scroller scroller = this.u;
        if (scroller == null || scroller.isFinished()) {
            scrollX = getScrollX();
        } else {
            scrollX = this.f19783r ? this.u.getCurrX() : this.u.getStartX();
            this.u.abortAnimation();
            setScrollingCacheEnabledStatus(false);
        }
        int i13 = scrollX;
        int scrollY = getScrollY();
        int i14 = i10 - i13;
        int i15 = i11 - scrollY;
        if (i14 == 0 && i15 == 0) {
            a(false);
            c();
            setScrollState(0);
        } else {
            setScrollingCacheEnabledStatus(true);
            setScrollState(2);
            a(i12, i13, scrollY, i14, i15);
        }
    }

    public void a(int i10, boolean z10) {
        this.G = false;
        a(i10, z10, false);
    }

    public void a(int i10, boolean z10, boolean z11) {
        a(i10, z10, z11, 0);
    }

    public void a(int i10, boolean z10, boolean z11, int i11) {
        e eVar = this.f19778b;
        if (eVar == null || eVar.a() <= 0) {
            setScrollingCacheEnabledStatus(false);
            return;
        }
        if (!z11 && this.f19771a == i10 && this.f19786v.size() != 0) {
            setScrollingCacheEnabledStatus(false);
            return;
        }
        if (i10 < 0) {
            i10 = 0;
        } else if (i10 >= this.f19778b.a()) {
            i10 = this.f19778b.a() - 1;
        }
        int i12 = this.L;
        int i13 = this.f19771a;
        if (i10 > i13 + i12 || i10 < i13 - i12) {
            for (int i14 = 0; i14 < this.f19786v.size(); i14++) {
                this.f19786v.get(i14).f19797c = true;
            }
        }
        boolean z12 = this.f19771a != i10;
        if (!this.f19772ac) {
            a(i10);
            a(i10, z10, i11, z12);
        } else {
            this.f19771a = i10;
            if (z12) {
                h(i10);
            }
            requestLayout();
        }
    }

    public void a(d dVar) {
        if (this.f19777ah == null) {
            this.f19777ah = new ArrayList();
        }
        this.f19777ah.add(dVar);
    }

    public boolean a(KeyEvent keyEvent) {
        int i10;
        if (keyEvent.getAction() != 0) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode != 21) {
            if (keyCode != 22) {
                if (keyCode != 61) {
                    return false;
                }
                if (keyEvent.hasNoModifiers()) {
                    return c(2);
                }
                if (keyEvent.hasModifiers(1)) {
                    return c(1);
                }
                return false;
            }
            if (keyEvent.hasModifiers(2)) {
                return d();
            }
            i10 = 66;
        } else {
            if (keyEvent.hasModifiers(2)) {
                return e();
            }
            i10 = 17;
        }
        return c(i10);
    }

    public boolean a(View view, boolean z10, int i10, int i11, int i12) {
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int scrollX = view.getScrollX();
            int scrollY = view.getScrollY();
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt = viewGroup.getChildAt(childCount);
                int i13 = i11 + scrollX;
                boolean z11 = i13 >= childAt.getLeft() && i13 < childAt.getRight();
                int i14 = i12 + scrollY;
                boolean z12 = i14 >= childAt.getTop() && i14 < childAt.getBottom();
                if (z11 && z12 && a(childAt, true, i10, i13 - childAt.getLeft(), i14 - childAt.getTop())) {
                    return true;
                }
            }
        }
        return z10 && view.canScrollHorizontally(-i10);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addFocusables(ArrayList<View> arrayList, int i10, int i11) {
        a aVarA;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        int descendantFocusability = getDescendantFocusability();
        if (descendantFocusability != 393216) {
            for (int i12 = 0; i12 < getChildCount(); i12++) {
                View childAt = getChildAt(i12);
                if (childAt.getVisibility() == 0 && (aVarA = a(childAt)) != null && aVarA.f19796b == this.f19771a) {
                    childAt.addFocusables(arrayList, i10, i11);
                }
            }
        }
        if ((descendantFocusability != 262144 || size == arrayList.size()) && isFocusable()) {
            if ((i11 & 1) == 1 && isInTouchMode() && !isFocusableInTouchMode()) {
                return;
            }
            arrayList.add(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void addTouchables(ArrayList<View> arrayList) {
        a aVarA;
        for (int i10 = 0; i10 < getChildCount(); i10++) {
            View childAt = getChildAt(i10);
            if (childAt.getVisibility() == 0 && (aVarA = a(childAt)) != null && aVarA.f19796b == this.f19771a) {
                childAt.addTouchables(arrayList);
            }
        }
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        if (!checkLayoutParams(layoutParams)) {
            layoutParams = generateLayoutParams(layoutParams);
        }
        h hVar = (h) layoutParams;
        if (!this.F) {
            super.addView(view, i10, layoutParams);
        } else {
            if (hVar != null && hVar.f19809b) {
                throw new IllegalStateException("Cannot add pager decor view during layout");
            }
            hVar.f19812e = true;
            addViewInLayout(view, i10, layoutParams);
        }
    }

    public a b(int i10) {
        for (int i11 = 0; i11 < this.f19786v.size(); i11++) {
            a aVar = this.f19786v.get(i11);
            if (aVar.f19796b == i10) {
                return aVar;
            }
        }
        return null;
    }

    public a b(View view) {
        while (true) {
            Object parent = view.getParent();
            if (parent == this) {
                return a(view);
            }
            if (parent == null || !(parent instanceof View)) {
                return null;
            }
            view = (View) parent;
        }
    }

    public void b() {
        int iA = this.f19778b.a();
        this.f19781p = iA;
        boolean z10 = this.f19786v.size() < (this.L * 2) + 1 && this.f19786v.size() < iA;
        int iMax = this.f19771a;
        int i10 = 0;
        boolean z11 = false;
        while (i10 < this.f19786v.size()) {
            a aVar = this.f19786v.get(i10);
            int iA2 = this.f19778b.a(aVar.f19795a);
            if (iA2 != -1) {
                if (iA2 == -2) {
                    this.f19786v.remove(i10);
                    i10--;
                    if (!z11) {
                        this.f19778b.a((ViewGroup) this);
                        z11 = true;
                    }
                    this.f19778b.a(this, aVar.f19796b, aVar.f19795a);
                    int i11 = this.f19771a;
                    if (i11 == aVar.f19796b) {
                        iMax = Math.max(0, Math.min(i11, iA - 1));
                    }
                } else {
                    int i12 = aVar.f19796b;
                    if (i12 != iA2) {
                        if (i12 == this.f19771a) {
                            iMax = iA2;
                        }
                        aVar.f19796b = iA2;
                    }
                }
                z10 = true;
            }
            i10++;
        }
        if (z11) {
            this.f19778b.b(this);
        }
        Collections.sort(this.f19786v, f19764f);
        if (z10) {
            d(iMax);
        }
    }

    public void c() {
        a(this.f19771a);
    }

    /* JADX WARN: Code duplicated, block: B:38:0x0077  */
    /* JADX WARN: Code duplicated, block: B:39:0x0079  */
    /* JADX WARN: Code duplicated, block: B:40:0x007e  */
    public boolean c(int i10) {
        boolean zD;
        View viewFindFocus = findFocus();
        if (viewFindFocus == this) {
            viewFindFocus = null;
            break;
        }
        if (viewFindFocus != null) {
            ViewParent parent = viewFindFocus.getParent();
            while (true) {
                if (!(parent instanceof ViewGroup)) {
                    for (ViewParent parent2 = viewFindFocus.getParent(); parent2 instanceof ViewGroup; parent2 = parent2.getParent()) {
                    }
                    viewFindFocus = null;
                    break;
                }
                if (parent == this) {
                    break;
                }
                parent = parent.getParent();
            }
        }
        View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(this, viewFindFocus, i10);
        if (viewFindNextFocus != null && viewFindNextFocus != viewFindFocus) {
            if (i10 == 17) {
                int i11 = a(this.f19789y, viewFindNextFocus).left;
                int i12 = a(this.f19789y, viewFindFocus).left;
                if (viewFindFocus != null && i11 >= i12) {
                    zD = e();
                }
            } else if (i10 == 66) {
                int i13 = a(this.f19789y, viewFindNextFocus).left;
                int i14 = a(this.f19789y, viewFindFocus).left;
                if (viewFindFocus != null && i13 <= i14) {
                    zD = d();
                }
            } else {
                zD = false;
            }
            zD = viewFindNextFocus.requestFocus();
        } else if (i10 == 17 || i10 == 1) {
            zD = e();
        } else if (i10 == 66 || i10 == 2) {
            zD = d();
        } else {
            zD = false;
        }
        if (zD) {
            playSoundEffect(SoundEffectConstants.getContantForFocusDirection(i10));
        }
        return zD;
    }

    @Override // android.view.View
    public boolean canScrollHorizontally(int i10) {
        if (this.f19778b == null) {
            return false;
        }
        int clientViewWidth = getClientViewWidth();
        int scrollX = getScrollX();
        if (i10 < 0) {
            return scrollX > ((int) (((float) clientViewWidth) * this.B));
        }
        return i10 > 0 && scrollX < ((int) (((float) clientViewWidth) * this.C));
    }

    @Override // android.view.ViewGroup
    public boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof h) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public void computeScroll() {
        this.f19783r = true;
        if (this.u.isFinished() || !this.u.computeScrollOffset()) {
            a(true);
            return;
        }
        int scrollX = getScrollX();
        int scrollY = getScrollY();
        int currX = this.u.getCurrX();
        int currY = this.u.getCurrY();
        if (scrollX != currX || scrollY != currY) {
            scrollTo(currX, currY);
            if (!f(currX)) {
                this.u.abortAnimation();
                scrollTo(0, currY);
            }
        }
        postInvalidateOnAnimation();
    }

    public boolean d() {
        e eVar = this.f19778b;
        if (eVar == null || this.f19771a >= eVar.a() - 1) {
            return false;
        }
        a(this.f19771a + 1, true);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent) || a(keyEvent);
    }

    @Override // android.view.View
    public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        a aVarA;
        if (4096 == accessibilityEvent.getEventType()) {
            return super.dispatchPopulateAccessibilityEvent(accessibilityEvent);
        }
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            if (childAt.getVisibility() == 0 && (aVarA = a(childAt)) != null && aVarA.f19796b == this.f19771a && childAt.dispatchPopulateAccessibilityEvent(accessibilityEvent)) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        e eVar;
        super.draw(canvas);
        int overScrollMode = getOverScrollMode();
        boolean zDraw = false;
        if (overScrollMode == 0 || (overScrollMode == 1 && (eVar = this.f19778b) != null && eVar.a() > 1)) {
            if (!this.am.isFinished()) {
                int iSave = canvas.save();
                int height = (getHeight() - getPaddingTop()) - getPaddingBottom();
                int width = getWidth();
                canvas.rotate(270.0f);
                canvas.translate(getPaddingTop() + (-height), this.B * width);
                this.am.setSize(height, width);
                zDraw = this.am.draw(canvas);
                canvas.restoreToCount(iSave);
            }
            if (!this.an.isFinished()) {
                int iSave2 = canvas.save();
                int width2 = getWidth();
                int height2 = (getHeight() - getPaddingTop()) - getPaddingBottom();
                canvas.rotate(90.0f);
                canvas.translate(-getPaddingTop(), (-(this.C + 1.0f)) * width2);
                this.an.setSize(height2, width2);
                zDraw |= this.an.draw(canvas);
                canvas.restoreToCount(iSave2);
            }
        } else {
            this.am.finish();
            this.an.finish();
        }
        if (zDraw) {
            postInvalidateOnAnimation();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f19790z;
        if (drawable == null || !drawable.isStateful()) {
            return;
        }
        drawable.setState(getDrawableState());
    }

    public boolean e() {
        int i10 = this.f19771a;
        if (i10 <= 0) {
            return false;
        }
        a(i10 - 1, true);
        return true;
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new h();
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new h(getContext(), attributeSet);
    }

    @Override // android.view.ViewGroup
    public ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return generateDefaultLayoutParams();
    }

    public e getAdapter() {
        return this.f19778b;
    }

    @Override // android.view.ViewGroup
    public int getChildDrawingOrder(int i10, int i11) {
        if (this.ao == 2) {
            i11 = (i10 - 1) - i11;
        }
        return ((h) this.ap.get(i11).getLayoutParams()).f19814g;
    }

    public int getCurrentItem() {
        return this.f19771a;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f19772ac = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        removeCallbacks(this.ar);
        Scroller scroller = this.u;
        if (scroller != null && !scroller.isFinished()) {
            this.u.abortAnimation();
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        int i10;
        float f10;
        super.onDraw(canvas);
        if (this.E <= 0 || this.f19790z == null || this.f19786v.size() <= 0 || this.f19778b == null) {
            return;
        }
        int scrollX = getScrollX();
        int width = getWidth();
        float f11 = width;
        float f12 = this.E / f11;
        int i11 = 0;
        a aVar = this.f19786v.get(0);
        float f13 = aVar.f19799e;
        int size = this.f19786v.size();
        int i12 = aVar.f19796b;
        int i13 = this.f19786v.get(size - 1).f19796b;
        while (i12 < i13) {
            while (true) {
                i10 = aVar.f19796b;
                if (i12 <= i10 || i11 >= size) {
                    break;
                }
                i11++;
                aVar = this.f19786v.get(i11);
            }
            if (i12 == i10) {
                float f14 = aVar.f19799e;
                float f15 = aVar.f19798d;
                f10 = (f14 + f15) * f11;
                f13 = f14 + f15 + f12;
            } else {
                float fA = this.f19778b.a(i12);
                f10 = (f13 + fA) * f11;
                f13 = fA + f12 + f13;
            }
            if (this.E + f10 > scrollX) {
                this.f19790z.setBounds(Math.round(f10), this.f19784s, Math.round(this.E + f10), this.f19785t);
                this.f19790z.draw(canvas);
            }
            if (f10 > scrollX + width) {
                return;
            }
            i12++;
            scrollX = scrollX;
        }
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if (action == 3 || action == 1) {
            m();
            return false;
        }
        if (action != 0) {
            if (this.M) {
                return true;
            }
            if (this.f19774ae) {
                return false;
            }
        }
        if (action == 0) {
            float x2 = motionEvent.getX();
            this.J = x2;
            this.H = x2;
            float y8 = motionEvent.getY();
            this.K = y8;
            this.I = y8;
            this.Q = motionEvent.getPointerId(0);
            this.f19774ae = false;
            this.f19783r = true;
            this.u.computeScrollOffset();
            if (this.as != 2 || Math.abs(this.u.getFinalX() - this.u.getCurrX()) <= this.ak) {
                a(false);
                this.M = false;
            } else {
                this.u.abortAnimation();
                this.G = false;
                c();
                this.M = true;
                d(true);
                setScrollState(1);
            }
        } else if (action == 2) {
            int i10 = this.Q;
            if (i10 != -1) {
                int iFindPointerIndex = motionEvent.findPointerIndex(i10);
                float x10 = motionEvent.getX(iFindPointerIndex);
                float f10 = x10 - this.H;
                float fAbs = Math.abs(f10);
                float y9 = motionEvent.getY(iFindPointerIndex);
                float fAbs2 = Math.abs(y9 - this.K);
                if (f10 != 0.0f && !a(this.H, f10) && a((View) this, false, (int) f10, (int) x10, (int) y9)) {
                    this.H = x10;
                    this.I = y9;
                    this.f19774ae = true;
                    return false;
                }
                int i11 = this.P;
                if (fAbs > i11 && fAbs * 0.5f > fAbs2) {
                    this.M = true;
                    d(true);
                    setScrollState(1);
                    float f11 = this.J;
                    float f12 = this.P;
                    this.H = f10 > 0.0f ? f11 + f12 : f11 - f12;
                    this.I = y9;
                    setScrollingCacheEnabledStatus(true);
                } else if (fAbs2 > i11) {
                    this.f19774ae = true;
                }
                if (this.M && b(x10)) {
                    postInvalidateOnAnimation();
                }
            }
        } else if (action == 6) {
            d(motionEvent);
        }
        if (this.S == null) {
            this.S = VelocityTracker.obtain();
        }
        this.S.addMovement(motionEvent);
        return this.M;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        boolean z11;
        int measuredWidth;
        int measuredHeight;
        int iMax;
        int childCount = getChildCount();
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        int scrollX = getScrollX();
        int i14 = i12 - i10;
        int i15 = i13 - i11;
        int i16 = 0;
        for (int i17 = 0; i17 < childCount; i17++) {
            View childAt = getChildAt(i17);
            if (childAt.getVisibility() != 8) {
                h hVar = (h) childAt.getLayoutParams();
                if (hVar.f19809b) {
                    int i18 = hVar.f19810c;
                    int i19 = i18 & 7;
                    int i20 = i18 & 112;
                    if (i19 == 1) {
                        measuredWidth = Math.max((i14 - childAt.getMeasuredWidth()) / 2, paddingLeft);
                    } else if (i19 == 5) {
                        measuredWidth = (i14 - paddingRight) - childAt.getMeasuredWidth();
                        paddingRight += childAt.getMeasuredWidth();
                    } else if (i19 == 3) {
                        measuredWidth = paddingLeft;
                        paddingLeft = childAt.getMeasuredWidth() + paddingLeft;
                    } else {
                        measuredWidth = paddingLeft;
                    }
                    if (i20 == 80) {
                        iMax = (i15 - paddingBottom) - childAt.getMeasuredHeight();
                        paddingBottom += childAt.getMeasuredHeight();
                    } else {
                        if (i20 == 48) {
                            measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                        } else if (i20 == 16) {
                            iMax = Math.max((i15 - childAt.getMeasuredHeight()) / 2, paddingTop);
                        } else {
                            measuredHeight = paddingTop;
                        }
                        int i21 = measuredWidth + scrollX;
                        childAt.layout(i21, paddingTop, childAt.getMeasuredWidth() + i21, childAt.getMeasuredHeight() + paddingTop);
                        i16++;
                        paddingTop = measuredHeight;
                    }
                    int i22 = iMax;
                    measuredHeight = paddingTop;
                    paddingTop = i22;
                    int i23 = measuredWidth + scrollX;
                    childAt.layout(i23, paddingTop, childAt.getMeasuredWidth() + i23, childAt.getMeasuredHeight() + paddingTop);
                    i16++;
                    paddingTop = measuredHeight;
                }
            }
        }
        a(childCount, paddingLeft, paddingTop, paddingRight, paddingBottom, i14, i15);
        this.f19784s = paddingTop;
        this.f19785t = i15 - paddingBottom;
        this.f19776ag = i16;
        if (this.f19772ac) {
            z11 = false;
            a(this.f19771a, false, 0, false);
        } else {
            z11 = false;
        }
        this.f19772ac = z11;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0081 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0086  */
    /* JADX WARN: Code duplicated, block: B:35:0x0088  */
    /* JADX WARN: Code duplicated, block: B:38:0x008d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:40:0x0090  */
    /* JADX WARN: Code duplicated, block: B:41:0x0092  */
    /* JADX WARN: Code duplicated, block: B:44:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:45:0x00a7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:56:0x00ae A[SYNTHETIC] */
    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        h hVar;
        int i12;
        int i13;
        int i14;
        setMeasuredDimension(View.getDefaultSize(0, i10), View.getDefaultSize(0, i11));
        int measuredWidth = getMeasuredWidth();
        this.O = Math.min(measuredWidth / 10, this.f19775af);
        int paddingLeft = (measuredWidth - getPaddingLeft()) - getPaddingRight();
        int measuredHeight = (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom();
        int childCount = getChildCount();
        int i15 = 0;
        while (true) {
            int i16 = 1073741824;
            if (i15 >= childCount) {
                this.f19779n = View.MeasureSpec.makeMeasureSpec(paddingLeft, 1073741824);
                this.f19780o = View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
                e(paddingLeft);
                return;
            }
            View childAt = getChildAt(i15);
            if (childAt.getVisibility() != 8 && (hVar = (h) childAt.getLayoutParams()) != null && hVar.f19809b) {
                int i17 = hVar.f19810c;
                int i18 = i17 & 7;
                int i19 = i17 & 112;
                boolean z10 = true;
                boolean z11 = i19 == 48 || i19 == 80;
                if (i18 != 3 && i18 != 5) {
                    z10 = false;
                }
                int i20 = Integer.MIN_VALUE;
                if (z11) {
                    i20 = 1073741824;
                } else {
                    i12 = z10 ? 1073741824 : Integer.MIN_VALUE;
                    i13 = ((ViewGroup.LayoutParams) hVar).width;
                    if (i13 != -2) {
                        if (i13 == -1) {
                            i13 = paddingLeft;
                        }
                        i20 = 1073741824;
                    } else {
                        i13 = paddingLeft;
                    }
                    i14 = ((ViewGroup.LayoutParams) hVar).height;
                    if (i14 != -2) {
                        i14 = measuredHeight;
                        i16 = i12;
                    } else if (i14 == -1) {
                        i14 = measuredHeight;
                    }
                    childAt.measure(View.MeasureSpec.makeMeasureSpec(i13, i20), View.MeasureSpec.makeMeasureSpec(i14, i16));
                    if (z11) {
                        measuredHeight -= childAt.getMeasuredHeight();
                    } else if (z10) {
                        paddingLeft -= childAt.getMeasuredWidth();
                    }
                }
                i13 = ((ViewGroup.LayoutParams) hVar).width;
                if (i13 != -2) {
                    if (i13 == -1) {
                        i13 = paddingLeft;
                    }
                    i20 = 1073741824;
                } else {
                    i13 = paddingLeft;
                }
                i14 = ((ViewGroup.LayoutParams) hVar).height;
                if (i14 != -2) {
                    i14 = measuredHeight;
                    i16 = i12;
                } else if (i14 == -1) {
                    i14 = measuredHeight;
                }
                childAt.measure(View.MeasureSpec.makeMeasureSpec(i13, i20), View.MeasureSpec.makeMeasureSpec(i14, i16));
                if (z11) {
                    measuredHeight -= childAt.getMeasuredHeight();
                } else if (z10) {
                    paddingLeft -= childAt.getMeasuredWidth();
                }
            }
            i15++;
        }
    }

    @Override // android.view.ViewGroup
    public boolean onRequestFocusInDescendants(int i10, Rect rect) {
        int i11;
        int i12;
        int i13;
        a aVarA;
        int childCount = getChildCount();
        if ((i10 & 2) != 0) {
            i12 = childCount;
            i11 = 0;
            i13 = 1;
        } else {
            i11 = childCount - 1;
            i12 = -1;
            i13 = -1;
        }
        while (i11 != i12) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() == 0 && (aVarA = a(childAt)) != null && aVarA.f19796b == this.f19771a && childAt.requestFocus(i10, rect)) {
                return true;
            }
            i11 += i13;
        }
        return false;
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof SavedStatePPS)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedStatePPS savedStatePPS = (SavedStatePPS) parcelable;
        super.onRestoreInstanceState(savedStatePPS.a());
        e eVar = this.f19778b;
        if (eVar != null) {
            eVar.a(savedStatePPS.f19793c, savedStatePPS.f19794d);
            a(savedStatePPS.f19792b, false, true);
        } else {
            this.f19782q = savedStatePPS.f19792b;
            this.A = savedStatePPS.f19793c;
            this.f19788x = savedStatePPS.f19794d;
        }
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        SavedStatePPS savedStatePPS = new SavedStatePPS(super.onSaveInstanceState());
        savedStatePPS.f19792b = this.f19771a;
        e eVar = this.f19778b;
        if (eVar != null) {
            savedStatePPS.f19793c = eVar.b();
        }
        return savedStatePPS;
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (i10 != i12) {
            int i14 = this.E;
            a(i10, i12, i14, i14);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        e eVar;
        boolean zA = false;
        if ((motionEvent.getAction() == 0 && motionEvent.getEdgeFlags() != 0) || (eVar = this.f19778b) == null || eVar.a() == 0) {
            return false;
        }
        if (this.S == null) {
            this.S = VelocityTracker.obtain();
        }
        this.S.addMovement(motionEvent);
        int action = motionEvent.getAction() & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if (action == 0) {
            c(motionEvent);
        } else if (action == 1) {
            zA = a(motionEvent, false);
        } else if (action == 2) {
            zA = b(motionEvent, false);
        } else if (action == 3) {
            zA = c(false);
        } else if (action == 5) {
            b(motionEvent);
        } else if (action == 6) {
            a(motionEvent);
        }
        if (zA) {
            postInvalidateOnAnimation();
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        if (this.F) {
            removeViewInLayout(view);
        } else {
            super.removeView(view);
        }
    }

    public void setAdapter(e eVar) {
        e eVar2 = this.f19778b;
        if (eVar2 != null) {
            eVar2.c(null);
            this.f19778b.a((ViewGroup) this);
            for (int i10 = 0; i10 < this.f19786v.size(); i10++) {
                a aVar = this.f19786v.get(i10);
                this.f19778b.a(this, aVar.f19796b, aVar.f19795a);
            }
            this.f19778b.b(this);
            this.f19786v.clear();
            j();
            this.f19771a = 0;
            scrollTo(0, 0);
        }
        this.f19778b = eVar;
        this.f19781p = 0;
        if (eVar != null) {
            if (this.D == null) {
                this.D = new f(this);
            }
            this.f19778b.c(this.D);
            this.G = false;
            boolean z10 = this.f19772ac;
            this.f19772ac = true;
            this.f19781p = this.f19778b.a();
            if (this.f19782q < 0) {
                if (z10) {
                    requestLayout();
                    return;
                } else {
                    c();
                    return;
                }
            }
            this.f19778b.a(this.A, this.f19788x);
            a(this.f19782q, false, true);
            this.f19782q = -1;
            this.A = null;
            this.f19788x = null;
        }
    }

    public void setCurrentItem(int i10) {
        this.G = false;
        a(i10, !this.f19772ac, false);
    }

    public void setScrollState(int i10) {
        if (this.as == i10) {
            return;
        }
        this.as = i10;
        if (this.ai != null) {
            b(i10 != 0);
        }
        g(i10);
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f19790z;
    }
}
