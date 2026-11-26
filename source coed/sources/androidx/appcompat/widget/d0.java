package androidx.appcompat.widget;

import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;

/* JADX INFO: loaded from: classes.dex */
public abstract class d0 implements View.OnTouchListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f2008a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f2009b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f2010c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final View f2011d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f2012e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b f2013f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2014g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f2015h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int[] f2016i = new int[2];

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            ViewParent parent = d0.this.f2011d.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            d0 d0Var = d0.this;
            d0Var.a();
            View view = d0Var.f2011d;
            if (view.isEnabled() && !view.isLongClickable() && d0Var.c()) {
                view.getParent().requestDisallowInterceptTouchEvent(true);
                long jUptimeMillis = SystemClock.uptimeMillis();
                MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                view.onTouchEvent(motionEventObtain);
                motionEventObtain.recycle();
                d0Var.f2014g = true;
            }
        }
    }

    public d0(View view) {
        this.f2011d = view;
        view.setLongClickable(true);
        view.addOnAttachStateChangeListener(this);
        this.f2008a = ViewConfiguration.get(view.getContext()).getScaledTouchSlop();
        int tapTimeout = ViewConfiguration.getTapTimeout();
        this.f2009b = tapTimeout;
        this.f2010c = (ViewConfiguration.getLongPressTimeout() + tapTimeout) / 2;
    }

    public final void a() {
        b bVar = this.f2013f;
        View view = this.f2011d;
        if (bVar != null) {
            view.removeCallbacks(bVar);
        }
        a aVar = this.f2012e;
        if (aVar != null) {
            view.removeCallbacks(aVar);
        }
    }

    public abstract androidx.appcompat.view.menu.p b();

    public abstract boolean c();

    public boolean d() {
        androidx.appcompat.view.menu.p pVarB = b();
        if (pVarB == null || !pVarB.a()) {
            return true;
        }
        pVarB.dismiss();
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x005e  */
    /* JADX WARN: Code duplicated, block: B:24:0x0064  */
    /* JADX WARN: Code duplicated, block: B:25:0x0067  */
    /* JADX WARN: Code duplicated, block: B:50:0x00cd  */
    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        boolean z10;
        DropDownListView dropDownListView;
        boolean z11 = this.f2014g;
        View view2 = this.f2011d;
        if (z11) {
            androidx.appcompat.view.menu.p pVarB = b();
            if (pVarB != null && pVarB.a() && (dropDownListView = (DropDownListView) pVarB.n()) != null && dropDownListView.isShown()) {
                MotionEvent motionEventObtainNoHistory = MotionEvent.obtainNoHistory(motionEvent);
                int[] iArr = this.f2016i;
                view2.getLocationOnScreen(iArr);
                motionEventObtainNoHistory.offsetLocation(iArr[0], iArr[1]);
                dropDownListView.getLocationOnScreen(iArr);
                motionEventObtainNoHistory.offsetLocation(-iArr[0], -iArr[1]);
                boolean zB = dropDownListView.b(motionEventObtainNoHistory, this.f2015h);
                motionEventObtainNoHistory.recycle();
                int actionMasked = motionEvent.getActionMasked();
                boolean z12 = (actionMasked == 1 || actionMasked == 3) ? false : true;
                if (zB && z12) {
                    z10 = true;
                } else if (d()) {
                    z10 = false;
                } else {
                    z10 = true;
                }
            } else if (d()) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else {
            if (view2.isEnabled()) {
                int actionMasked2 = motionEvent.getActionMasked();
                if (actionMasked2 == 0) {
                    this.f2015h = motionEvent.getPointerId(0);
                    if (this.f2012e == null) {
                        this.f2012e = new a();
                    }
                    view2.postDelayed(this.f2012e, this.f2009b);
                    if (this.f2013f == null) {
                        this.f2013f = new b();
                    }
                    view2.postDelayed(this.f2013f, this.f2010c);
                } else if (actionMasked2 == 1) {
                    a();
                } else if (actionMasked2 == 2) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.f2015h);
                    if (iFindPointerIndex >= 0) {
                        float x2 = motionEvent.getX(iFindPointerIndex);
                        float y8 = motionEvent.getY(iFindPointerIndex);
                        float f10 = this.f2008a;
                        float f11 = -f10;
                        if (x2 < f11 || y8 < f11 || x2 >= (view2.getRight() - view2.getLeft()) + f10 || y8 >= (view2.getBottom() - view2.getTop()) + f10) {
                            a();
                            view2.getParent().requestDisallowInterceptTouchEvent(true);
                            z10 = c();
                        }
                    }
                } else if (actionMasked2 == 3) {
                    a();
                }
            }
            if (z10) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                view2.onTouchEvent(motionEventObtain);
                motionEventObtain.recycle();
            }
        }
        this.f2014g = z10;
        return z10 || z11;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        this.f2014g = false;
        this.f2015h = -1;
        a aVar = this.f2012e;
        if (aVar != null) {
            this.f2011d.removeCallbacks(aVar);
        }
    }
}
