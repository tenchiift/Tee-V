package com.huawei.openalliance.ad.ppskit.views.linkscroll;

import android.view.View;
import android.view.ViewParent;

/* JADX INFO: loaded from: classes3.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f19752a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ViewParent f19753b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f19754c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int[] f19755d;

    public c(View view) {
        this.f19752a = view;
    }

    public void a(View view) {
        if (view instanceof a) {
            ((LinkScrollWebView) view).b();
        }
    }

    public void a(boolean z10) {
        if (this.f19754c) {
            a(this.f19752a);
        }
        this.f19754c = z10;
    }

    public boolean a() {
        return this.f19754c;
    }

    public boolean a(float f10, float f11) {
        ViewParent viewParent;
        if (!a() || (viewParent = this.f19753b) == null) {
            return false;
        }
        return d.a(viewParent, this.f19752a, f10, f11);
    }

    public boolean a(float f10, float f11, boolean z10) {
        ViewParent viewParent;
        if (!a() || (viewParent = this.f19753b) == null) {
            return false;
        }
        return d.a(viewParent, this.f19752a, f10, f11, z10);
    }

    public boolean a(int i10) {
        if (b()) {
            return true;
        }
        if (!a()) {
            return false;
        }
        View view = this.f19752a;
        for (ViewParent parent = this.f19752a.getParent(); parent != null; parent = parent.getParent()) {
            if (d.a(parent, view, this.f19752a, i10)) {
                this.f19753b = parent;
                d.b(parent, view, this.f19752a, i10);
                return true;
            }
            if (parent instanceof View) {
                view = (View) parent;
            }
        }
        return false;
    }

    public boolean a(int i10, int i11, int i12, int i13, int[] iArr) {
        int i14;
        int i15;
        if (a() && this.f19753b != null) {
            if (i10 != 0 || i11 != 0 || i12 != 0 || i13 != 0) {
                if (iArr != null) {
                    this.f19752a.getLocationInWindow(iArr);
                    i14 = iArr[0];
                    i15 = iArr[1];
                } else {
                    i14 = 0;
                    i15 = 0;
                }
                d.a(this.f19753b, this.f19752a, i10, i11, i12, i13);
                if (iArr != null) {
                    this.f19752a.getLocationInWindow(iArr);
                    iArr[0] = iArr[0] - i14;
                    iArr[1] = iArr[1] - i15;
                }
                return true;
            }
            if (iArr != null) {
                iArr[0] = 0;
                iArr[1] = 0;
            }
        }
        return false;
    }

    public boolean a(int i10, int i11, int[] iArr, int[] iArr2) {
        int i12;
        int i13;
        if (a() && this.f19753b != null) {
            if (i10 != 0 || i11 != 0) {
                if (iArr2 != null) {
                    this.f19752a.getLocationInWindow(iArr2);
                    i12 = iArr2[0];
                    i13 = iArr2[1];
                } else {
                    i12 = 0;
                    i13 = 0;
                }
                if (iArr == null) {
                    if (this.f19755d == null) {
                        this.f19755d = new int[2];
                    }
                    iArr = this.f19755d;
                }
                iArr[0] = 0;
                iArr[1] = 0;
                d.a(this.f19753b, this.f19752a, i10, i11, iArr);
                if (iArr2 != null) {
                    this.f19752a.getLocationInWindow(iArr2);
                    iArr2[0] = iArr2[0] - i12;
                    iArr2[1] = iArr2[1] - i13;
                }
                return (iArr[0] == 0 && iArr[1] == 0) ? false : true;
            }
            if (iArr2 != null) {
                iArr2[0] = 0;
                iArr2[1] = 0;
            }
        }
        return false;
    }

    public boolean b() {
        return this.f19753b != null;
    }

    public void c() {
        ViewParent viewParent = this.f19753b;
        if (viewParent != null) {
            d.a(viewParent, this.f19752a);
            this.f19753b = null;
        }
    }

    public void d() {
        a(this.f19752a);
    }
}
