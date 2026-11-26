package com.huawei.openalliance.ad.ppskit.views.linkscroll;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import android.widget.OverScroller;
import android.widget.Scroller;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.lw;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LinkScrollView extends LinearLayout implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19719a = "LinkScrollView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f19720b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f19721c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f19722d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private View f19723e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private View f19724f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f19725g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private OverScroller f19726h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f19727i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Scroller f19728k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private View f19729l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f19730m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private LinkScrollWebView.a f19731n;

    public LinkScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19730m = 0;
        this.f19731n = new LinkScrollWebView.a() { // from class: com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView.1
            @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollWebView.a
            public void a(View view) {
                if (view != null && LinkScrollView.this.a()) {
                    if (LinkScrollView.this.f19730m != -1) {
                        lw.a(LinkScrollView.f19719a, "fling orientation invalid, parent can not fling.");
                        return;
                    }
                    if (LinkScrollView.this.f19725g == LinkScrollView.this.getScrollY() && LinkScrollView.this.f19728k.computeScrollOffset()) {
                        float currVelocity = LinkScrollView.this.f19728k.getCurrVelocity();
                        if (currVelocity >= 0.0f) {
                            currVelocity = -currVelocity;
                        }
                        LinkScrollView.this.f19728k.abortAnimation();
                        LinkScrollView.this.a(currVelocity);
                    }
                }
            }
        };
        setOrientation(1);
        this.f19726h = new OverScroller(context);
        this.f19728k = new Scroller(context);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.f19727i = viewConfiguration.getScaledMaximumFlingVelocity();
        this.j = viewConfiguration.getScaledMinimumFlingVelocity();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(float f10) {
        if (Math.abs(f10) > this.j) {
            this.f19730m = f10 > 0.0f ? 1 : -1;
            this.f19726h.fling(0, getScrollY(), 1, (int) f10, 0, 0, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
            invalidate();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a() {
        int measuredHeight = this.f19723e.getMeasuredHeight();
        this.f19725g = measuredHeight;
        return measuredHeight > 0;
    }

    private boolean a(int i10) {
        int measuredHeight = this.f19723e.getMeasuredHeight();
        this.f19725g = measuredHeight;
        return measuredHeight > 0 && i10 > 0 && getScrollY() < this.f19725g;
    }

    private boolean a(View view, int i10) {
        if (i10 >= 0 || getScrollY() < 0) {
            return false;
        }
        return !view.canScrollVertically(-1);
    }

    private void b() {
        this.f19730m = 0;
        this.f19728k.abortAnimation();
        this.f19726h.abortAnimation();
    }

    private void b(float f10) {
        this.f19728k.fling(0, 0, 0, (int) f10, 0, 0, Integer.MIN_VALUE, NetworkUtil.UNAVAILABLE);
        invalidate();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public void a(View view) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public void a(View view, int i10, int i11, int i12, int i13) {
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public void a(View view, int i10, int i11, int[] iArr) {
        if (a()) {
            if (a(i11) || a(view, i11)) {
                if (i11 < 0) {
                    int scrollY = getScrollY();
                    if (i11 + scrollY < 0) {
                        i11 = -scrollY;
                    }
                }
                scrollBy(0, i11);
                iArr[1] = i11;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public boolean a(View view, float f10, float f11) {
        int scrollY = getScrollY();
        this.f19730m = f11 > 0.0f ? 1 : -1;
        if (scrollY == this.f19725g) {
            b(f11);
            return false;
        }
        a(f11);
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public boolean a(View view, float f10, float f11, boolean z10) {
        return false;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public boolean a(View view, View view2, int i10) {
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public void b(View view, View view2, int i10) {
        b();
    }

    @Override // android.view.View
    public void computeScroll() {
        if (this.f19726h.computeScrollOffset()) {
            int currY = this.f19726h.getCurrY();
            if (currY < 0) {
                currY = 0;
            }
            int i10 = this.f19725g;
            if (currY > i10) {
                currY = i10;
            }
            scrollTo(0, currY);
            int scrollY = getScrollY();
            if (a() && scrollY == this.f19725g) {
                int currVelocity = (int) this.f19726h.getCurrVelocity();
                lw.b(f19719a, "webView fling");
                this.f19726h.abortAnimation();
                View view = this.f19729l;
                if (view instanceof LinkScrollWebView) {
                    ((LinkScrollWebView) view).b(currVelocity);
                }
                b(currVelocity);
            }
            invalidate();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.linkscroll.b
    public int getLinkScrollAxes() {
        return 0;
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        this.f19723e = findViewById(R.id.linked_native_view);
        this.f19724f = findViewById(R.id.linked_pps_web_view);
        this.f19723e.setOverScrollMode(2);
        this.f19724f.setOverScrollMode(2);
        setOverScrollMode(2);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        this.f19723e.measure(i10, View.MeasureSpec.makeMeasureSpec(0, 0));
        this.f19724f.getLayoutParams().height = getMeasuredHeight();
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        this.f19725g = this.f19723e.getMeasuredHeight();
    }

    public void setWebView(View view) {
        this.f19729l = view;
        if (view instanceof LinkScrollWebView) {
            ((LinkScrollWebView) view).setScrollListener(this.f19731n);
        }
    }
}
