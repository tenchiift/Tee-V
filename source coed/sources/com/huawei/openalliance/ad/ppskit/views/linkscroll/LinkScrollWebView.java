package com.huawei.openalliance.ad.ppskit.views.linkscroll;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.webkit.WebView;
import android.widget.Scroller;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class LinkScrollWebView extends WebView implements com.huawei.openalliance.ad.ppskit.views.linkscroll.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19733a = "LinkScrollWebView";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f19734e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f19735f = 255;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f19736b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int[] f19737c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int[] f19738d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f19739g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private c f19740h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private VelocityTracker f19741i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f19742k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Scroller f19743l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private a f19744m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f19745n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private RectF f19746o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Paint f19747p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private float[] f19748q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f19749r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f19750s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f19751t;

    public interface a {
        void a(View view);
    }

    public LinkScrollWebView(Context context) {
        super(context);
        this.f19737c = new int[2];
        this.f19738d = new int[2];
        this.f19745n = -1;
        a(context);
    }

    public LinkScrollWebView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19737c = new int[2];
        this.f19738d = new int[2];
        this.f19745n = -1;
        a(context);
    }

    public LinkScrollWebView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19737c = new int[2];
        this.f19738d = new int[2];
        this.f19745n = -1;
        a(context);
    }

    private void a(int i10, boolean z10) {
        if (z10) {
            lw.b(f19733a, "webview inner scroll");
        }
        if (a(0.0f, i10) || z10) {
            return;
        }
        b(i10);
    }

    private void a(Context context) {
        this.f19740h = new c(this);
        setLinkScrollEnabled(true);
        this.f19743l = new Scroller(getContext());
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.j = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f19742k = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f19745n = getScrollY();
        this.f19746o = new RectF();
        Paint paint = new Paint();
        this.f19747p = paint;
        paint.setStyle(Paint.Style.FILL);
        this.f19747p.setAntiAlias(true);
        this.f19747p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
    }

    private boolean c(int i10) {
        return i10 == 5 || i10 == 1 || i10 == 3;
    }

    private void d() {
        lw.a(f19733a, "abortFlingScroll");
        Scroller scroller = this.f19743l;
        if (scroller != null) {
            scroller.abortAnimation();
        }
    }

    private void e() {
        if (this.f19741i == null) {
            this.f19741i = VelocityTracker.obtain();
        }
    }

    private void f() {
        VelocityTracker velocityTracker = this.f19741i;
        if (velocityTracker == null) {
            this.f19741i = VelocityTracker.obtain();
        } else {
            velocityTracker.clear();
        }
    }

    private void g() {
        VelocityTracker velocityTracker = this.f19741i;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f19741i = null;
        }
    }

    public int a(MotionEvent motionEvent) {
        return motionEvent.getAction() & 255;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a() {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a();
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a(float f10, float f11) {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a(f10, f11);
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a(float f10, float f11, boolean z10) {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a(f10, f11, z10);
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a(int i10) {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a(i10);
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a(int i10, int i11, int i12, int i13, int[] iArr) {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a(i10, i11, i12, i13, iArr);
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean a(int i10, int i11, int[] iArr, int[] iArr2) {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.a(i10, i11, iArr, iArr2);
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public void b() {
        c cVar = this.f19740h;
        if (cVar != null) {
            cVar.c();
        }
    }

    public void b(int i10) {
        lw.a(f19733a, "flingScroll");
        Scroller scroller = this.f19743l;
        if (scroller != null) {
            scroller.fling(0, getScrollY(), 0, i10, 0, 0, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
        }
        invalidate();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public boolean c() {
        c cVar = this.f19740h;
        if (cVar != null) {
            return cVar.b();
        }
        return false;
    }

    @Override // android.webkit.WebView, android.view.View
    public void computeScroll() {
        Scroller scroller = this.f19743l;
        if (scroller == null || !scroller.computeScrollOffset()) {
            return;
        }
        scrollTo(0, this.f19743l.getCurrY());
        invalidate();
    }

    @Override // android.webkit.WebView
    public void destroy() {
        super.destroy();
        this.f19740h = null;
        this.f19744m = null;
        this.f19743l = null;
    }

    @Override // android.webkit.WebView, android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f19751t) {
            Path path = new Path();
            path.setFillType(Path.FillType.INVERSE_WINDING);
            this.f19746o.set(getScrollX(), getScrollY(), getScrollX() + this.f19749r, getScrollY() + this.f19750s);
            path.addRoundRect(this.f19746o, this.f19748q, Path.Direction.CW);
            canvas.drawPath(path, this.f19747p);
        }
    }

    @Override // android.webkit.WebView, android.view.View
    public void onScrollChanged(int i10, int i11, int i12, int i13) {
        a aVar;
        super.onScrollChanged(i10, i11, i12, i13);
        if (canScrollVertically(-1) || (aVar = this.f19744m) == null) {
            return;
        }
        aVar.a(this);
    }

    @Override // android.webkit.WebView, android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        this.f19749r = i10;
        this.f19750s = i11;
    }

    @Override // android.webkit.WebView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Object obj;
        try {
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            int iA = a(motionEvent);
            if (iA == 0) {
                try {
                    this.f19739g = 0;
                    d();
                } catch (Throwable th2) {
                    obj = th2;
                    lw.c(f19733a, "onTouch error: %s", obj.getClass().getSimpleName());
                }
            }
            int y8 = (int) motionEvent.getY();
            motionEvent.offsetLocation(0.0f, this.f19739g);
            if (iA == 0) {
                this.f19745n = getScrollY();
                this.f19736b = y8;
                a(2);
                f();
                this.f19741i.addMovement(motionEvent);
                return super.onTouchEvent(motionEvent);
            }
            try {
                if (iA == 2) {
                    e();
                    this.f19741i.addMovement(motionEvent);
                    int i10 = this.f19736b - y8;
                    int scrollY = getScrollY();
                    if (a(0, i10, this.f19738d, this.f19737c)) {
                        i10 -= this.f19738d[1];
                        motionEventObtain.offsetLocation(0.0f, this.f19737c[1]);
                        this.f19739g += this.f19737c[1];
                    }
                    this.f19736b = y8 - this.f19737c[1];
                    int iMax = Math.max(0, scrollY + i10);
                    int i11 = i10 - (iMax - scrollY);
                    if (a(0, iMax - i11, 0, i11, this.f19737c)) {
                        int i12 = this.f19736b;
                        int i13 = this.f19737c[1];
                        this.f19736b = i12 - i13;
                        motionEventObtain.offsetLocation(0.0f, i13);
                        this.f19739g += this.f19737c[1];
                    }
                    if (this.f19738d[1] == 0 && this.f19737c[1] == 0) {
                        motionEventObtain.recycle();
                        return super.onTouchEvent(motionEventObtain);
                    }
                } else if (c(iA)) {
                    boolean z10 = this.f19745n == getScrollY();
                    e();
                    this.f19741i.addMovement(motionEvent);
                    this.f19741i.computeCurrentVelocity(1000, this.j);
                    int yVelocity = (int) this.f19741i.getYVelocity();
                    g();
                    if (Math.abs(yVelocity) > this.f19742k) {
                        a(-yVelocity, z10);
                    }
                    b();
                    return super.onTouchEvent(motionEvent);
                }
            } catch (Throwable th3) {
                th = th3;
                obj = th;
                lw.c(f19733a, "onTouch error: %s", obj.getClass().getSimpleName());
            }
            return false;
        } catch (Throwable th4) {
            th = th4;
        }
        obj = th;
        lw.c(f19733a, "onTouch error: %s", obj.getClass().getSimpleName());
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.a
    public void setLinkScrollEnabled(boolean z10) {
        c cVar = this.f19740h;
        if (cVar != null) {
            cVar.a(z10);
        }
    }

    public void setRadiusArray(float[] fArr) {
        this.f19748q = fArr;
    }

    public void setScrollListener(a aVar) {
        this.f19744m = aVar;
    }

    public void setSupportWebViewRadius(boolean z10) {
        this.f19751t = z10;
    }
}
