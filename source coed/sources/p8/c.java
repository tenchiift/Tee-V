package p8;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.OverScroller;
import androidx.appcompat.widget.i;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.huawei.hms.framework.common.NetworkUtil;

/* JADX INFO: loaded from: classes.dex */
public abstract class c<V extends View> extends e<V> {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f30882c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public OverScroller f30883d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f30884e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f30885f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f30886g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f30887h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public VelocityTracker f30888i;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final CoordinatorLayout f30889a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final V f30890b;

        public a(CoordinatorLayout coordinatorLayout, V v3) {
            this.f30889a = coordinatorLayout;
            this.f30890b = v3;
        }

        @Override // java.lang.Runnable
        public final void run() {
            c cVar;
            OverScroller overScroller;
            V v3 = this.f30890b;
            if (v3 == null || (overScroller = (cVar = c.this).f30883d) == null) {
                return;
            }
            boolean zComputeScrollOffset = overScroller.computeScrollOffset();
            CoordinatorLayout coordinatorLayout = this.f30889a;
            if (!zComputeScrollOffset) {
                cVar.y(coordinatorLayout, v3);
            } else {
                cVar.A(coordinatorLayout, v3, cVar.f30883d.getCurrY());
                v3.postOnAnimation(this);
            }
        }
    }

    public c() {
        this.f30885f = -1;
        this.f30887h = -1;
    }

    public c(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f30885f = -1;
        this.f30887h = -1;
    }

    public final void A(CoordinatorLayout coordinatorLayout, View view, int i10) {
        z(coordinatorLayout, view, i10, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0046  */
    /* JADX WARN: Code duplicated, block: B:26:0x0060  */
    /* JADX WARN: Code duplicated, block: B:29:0x0065  */
    /* JADX WARN: Code duplicated, block: B:31:0x0071  */
    /* JADX WARN: Code duplicated, block: B:40:0x008b  */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean g(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        VelocityTracker velocityTracker;
        int y8;
        boolean z10;
        OverScroller overScroller;
        int iFindPointerIndex;
        if (this.f30887h < 0) {
            this.f30887h = ViewConfiguration.get(coordinatorLayout.getContext()).getScaledTouchSlop();
        }
        if (motionEvent.getActionMasked() == 2 && this.f30884e) {
            int i10 = this.f30885f;
            if (i10 != -1 && (iFindPointerIndex = motionEvent.findPointerIndex(i10)) != -1) {
                int y9 = (int) motionEvent.getY(iFindPointerIndex);
                if (Math.abs(y9 - this.f30886g) > this.f30887h) {
                    this.f30886g = y9;
                    return true;
                }
                if (motionEvent.getActionMasked() == 0) {
                    this.f30885f = -1;
                    int x2 = (int) motionEvent.getX();
                    y8 = (int) motionEvent.getY();
                    if (v(v3)) {
                        z10 = false;
                    } else {
                        z10 = false;
                    }
                    this.f30884e = z10;
                    if (z10) {
                        this.f30886g = y8;
                        this.f30885f = motionEvent.getPointerId(0);
                        if (this.f30888i == null) {
                            this.f30888i = VelocityTracker.obtain();
                        }
                        overScroller = this.f30883d;
                        if (overScroller != null) {
                            this.f30883d.abortAnimation();
                            return true;
                        }
                    }
                }
                velocityTracker = this.f30888i;
                if (velocityTracker != null) {
                    velocityTracker.addMovement(motionEvent);
                }
            }
        } else {
            if (motionEvent.getActionMasked() == 0) {
                this.f30885f = -1;
                int x10 = (int) motionEvent.getX();
                y8 = (int) motionEvent.getY();
                if (v(v3) || !coordinatorLayout.l(v3, x10, y8)) {
                    z10 = false;
                } else {
                    z10 = true;
                }
                this.f30884e = z10;
                if (z10) {
                    this.f30886g = y8;
                    this.f30885f = motionEvent.getPointerId(0);
                    if (this.f30888i == null) {
                        this.f30888i = VelocityTracker.obtain();
                    }
                    overScroller = this.f30883d;
                    if (overScroller != null && !overScroller.isFinished()) {
                        this.f30883d.abortAnimation();
                        return true;
                    }
                }
            }
            velocityTracker = this.f30888i;
            if (velocityTracker != null) {
                velocityTracker.addMovement(motionEvent);
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:37:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:40:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d8 A[ADDED_TO_REGION] */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean r(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        boolean z10;
        VelocityTracker velocityTracker;
        VelocityTracker velocityTracker2;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 1) {
            if (actionMasked == 2) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f30885f);
                if (iFindPointerIndex != -1) {
                    int y8 = (int) motionEvent.getY(iFindPointerIndex);
                    int i10 = this.f30886g - y8;
                    this.f30886g = y8;
                    z(coordinatorLayout, v3, t() - i10, w(v3), 0);
                }
            }
            if (actionMasked != 3) {
                if (actionMasked == 6) {
                    int i11 = motionEvent.getActionIndex() == 0 ? 1 : 0;
                    this.f30885f = motionEvent.getPointerId(i11);
                    this.f30886g = (int) (motionEvent.getY(i11) + 0.5f);
                }
            }
            z10 = false;
            velocityTracker2 = this.f30888i;
            if (velocityTracker2 != null) {
                velocityTracker2.addMovement(motionEvent);
            }
            return !this.f30884e || z10;
        }
        VelocityTracker velocityTracker3 = this.f30888i;
        if (velocityTracker3 != null) {
            velocityTracker3.addMovement(motionEvent);
            this.f30888i.computeCurrentVelocity(1000);
            float yVelocity = this.f30888i.getYVelocity(this.f30885f);
            int i12 = -x(v3);
            Runnable runnable = this.f30882c;
            if (runnable != null) {
                v3.removeCallbacks(runnable);
                this.f30882c = null;
            }
            if (this.f30883d == null) {
                this.f30883d = new OverScroller(v3.getContext());
            }
            this.f30883d.fling(0, s(), 0, Math.round(yVelocity), 0, 0, i12, 0);
            if (this.f30883d.computeScrollOffset()) {
                a aVar = new a(coordinatorLayout, v3);
                this.f30882c = aVar;
                v3.postOnAnimation(aVar);
            } else {
                y(coordinatorLayout, v3);
            }
            z10 = true;
        }
        this.f30884e = false;
        this.f30885f = -1;
        velocityTracker = this.f30888i;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f30888i = null;
        }
        velocityTracker2 = this.f30888i;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        if (this.f30884e) {
        }
        z10 = false;
        this.f30884e = false;
        this.f30885f = -1;
        velocityTracker = this.f30888i;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f30888i = null;
        }
        velocityTracker2 = this.f30888i;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        if (this.f30884e) {
        }
    }

    public boolean v(V v3) {
        return false;
    }

    public int w(V v3) {
        return -v3.getHeight();
    }

    public int x(V v3) {
        return v3.getHeight();
    }

    public void y(CoordinatorLayout coordinatorLayout, V v3) {
    }

    public int z(CoordinatorLayout coordinatorLayout, V v3, int i10, int i11, int i12) {
        int iH;
        int iS = s();
        if (i11 == 0 || iS < i11 || iS > i12 || iS == (iH = i.h(i10, i11, i12))) {
            return 0;
        }
        f fVar = this.f30896a;
        if (fVar != null) {
            fVar.b(iH);
        } else {
            this.f30897b = iH;
        }
        return iS - iH;
    }
}
