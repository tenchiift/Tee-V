package com.google.android.material.behavior;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.snackbar.BaseTransientBottomBar;
import com.google.android.material.snackbar.e;
import com.google.android.material.snackbar.g;
import q8.j;
import t0.i0;
import z0.c;

/* JADX INFO: loaded from: classes.dex */
public class SwipeDismissBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c f11394a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public e f11395b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f11396c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f11397d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11398e = 2;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f11399f = 0.5f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f11400g = 0.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f11401h = 0.5f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f11402i = new a();

    public class a extends c.AbstractC0401c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f11403a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f11404b = -1;

        public a() {
        }

        @Override // z0.c.AbstractC0401c
        public final int a(int i10, View view) {
            int width;
            int width2;
            int width3;
            boolean z10 = view.getLayoutDirection() == 1;
            int i11 = SwipeDismissBehavior.this.f11398e;
            if (i11 == 0) {
                if (z10) {
                    width = this.f11403a - view.getWidth();
                    width2 = this.f11403a;
                } else {
                    width = this.f11403a;
                    width3 = view.getWidth();
                    width2 = width3 + width;
                }
            } else if (i11 != 1) {
                width = this.f11403a - view.getWidth();
                width2 = view.getWidth() + this.f11403a;
            } else if (z10) {
                width = this.f11403a;
                width3 = view.getWidth();
                width2 = width3 + width;
            } else {
                width = this.f11403a - view.getWidth();
                width2 = this.f11403a;
            }
            return Math.min(Math.max(width, i10), width2);
        }

        @Override // z0.c.AbstractC0401c
        public final int b(int i10, View view) {
            return view.getTop();
        }

        @Override // z0.c.AbstractC0401c
        public final int c(View view) {
            return view.getWidth();
        }

        @Override // z0.c.AbstractC0401c
        public final void e(int i10, View view) {
            this.f11404b = i10;
            this.f11403a = view.getLeft();
            ViewParent parent = view.getParent();
            if (parent != null) {
                SwipeDismissBehavior swipeDismissBehavior = SwipeDismissBehavior.this;
                swipeDismissBehavior.f11397d = true;
                parent.requestDisallowInterceptTouchEvent(true);
                swipeDismissBehavior.f11397d = false;
            }
        }

        @Override // z0.c.AbstractC0401c
        public final void f(int i10) {
            e eVar = SwipeDismissBehavior.this.f11395b;
            if (eVar != null) {
                BaseTransientBottomBar.e eVar2 = eVar.f12047a.f12022t;
                if (i10 == 0) {
                    g.b().e(eVar2);
                } else if (i10 == 1 || i10 == 2) {
                    g.b().d(eVar2);
                }
            }
        }

        @Override // z0.c.AbstractC0401c
        public final void g(View view, int i10, int i11) {
            float width = view.getWidth();
            SwipeDismissBehavior swipeDismissBehavior = SwipeDismissBehavior.this;
            float f10 = width * swipeDismissBehavior.f11400g;
            float width2 = view.getWidth() * swipeDismissBehavior.f11401h;
            float fAbs = Math.abs(i10 - this.f11403a);
            if (fAbs <= f10) {
                view.setAlpha(1.0f);
            } else if (fAbs >= width2) {
                view.setAlpha(0.0f);
            } else {
                view.setAlpha(Math.min(Math.max(0.0f, 1.0f - ((fAbs - f10) / (width2 - f10))), 1.0f));
            }
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0051  */
        /* JADX WARN: Code duplicated, block: B:29:0x0055  */
        /* JADX WARN: Code duplicated, block: B:32:0x005e  */
        /* JADX WARN: Code duplicated, block: B:33:0x0060  */
        /* JADX WARN: Code duplicated, block: B:34:0x0065  */
        @Override // z0.c.AbstractC0401c
        public final void h(View view, float f10, float f11) {
            int i10;
            int left;
            int i11;
            e eVar;
            this.f11404b = -1;
            int width = view.getWidth();
            SwipeDismissBehavior swipeDismissBehavior = SwipeDismissBehavior.this;
            boolean z10 = true;
            if (f10 != 0.0f) {
                boolean z11 = view.getLayoutDirection() == 1;
                int i12 = swipeDismissBehavior.f11398e;
                if (i12 != 2 && (i12 != 0 ? i12 != 1 || (!z11 ? f10 < 0.0f : f10 > 0.0f) : !z11 ? f10 > 0.0f : f10 < 0.0f)) {
                    i10 = this.f11403a;
                    z10 = false;
                } else if (f10 >= 0.0f) {
                    left = view.getLeft();
                    i11 = this.f11403a;
                    if (left < i11) {
                        i10 = this.f11403a - width;
                    } else {
                        i10 = i11 + width;
                    }
                } else {
                    i10 = this.f11403a - width;
                }
            } else {
                if (Math.abs(view.getLeft() - this.f11403a) < Math.round(view.getWidth() * swipeDismissBehavior.f11399f)) {
                    i10 = this.f11403a;
                    z10 = false;
                } else if (f10 >= 0.0f) {
                    left = view.getLeft();
                    i11 = this.f11403a;
                    if (left < i11) {
                        i10 = this.f11403a - width;
                    } else {
                        i10 = i11 + width;
                    }
                } else {
                    i10 = this.f11403a - width;
                }
            }
            if (swipeDismissBehavior.f11394a.q(i10, view.getTop())) {
                view.postOnAnimation(new b(view, z10));
            } else {
                if (!z10 || (eVar = swipeDismissBehavior.f11395b) == null) {
                    return;
                }
                eVar.a(view);
            }
        }

        @Override // z0.c.AbstractC0401c
        public final boolean i(int i10, View view) {
            int i11 = this.f11404b;
            return (i11 == -1 || i11 == i10) && SwipeDismissBehavior.this.s(view);
        }
    }

    public class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f11406a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f11407b;

        public b(View view, boolean z10) {
            this.f11406a = view;
            this.f11407b = z10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            e eVar;
            SwipeDismissBehavior swipeDismissBehavior = SwipeDismissBehavior.this;
            c cVar = swipeDismissBehavior.f11394a;
            View view = this.f11406a;
            if (cVar != null && cVar.g()) {
                view.postOnAnimation(this);
            } else {
                if (!this.f11407b || (eVar = swipeDismissBehavior.f11395b) == null) {
                    return;
                }
                eVar.a(view);
            }
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean g(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        boolean zL = this.f11396c;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            zL = coordinatorLayout.l(v3, (int) motionEvent.getX(), (int) motionEvent.getY());
            this.f11396c = zL;
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f11396c = false;
        }
        if (zL) {
            if (this.f11394a == null) {
                this.f11394a = new c(coordinatorLayout.getContext(), coordinatorLayout, this.f11402i);
            }
            if (!this.f11397d && this.f11394a.r(motionEvent)) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean h(CoordinatorLayout coordinatorLayout, V v3, int i10) {
        if (v3.getImportantForAccessibility() == 0) {
            v3.setImportantForAccessibility(1);
            i0.n(1048576, v3);
            i0.j(0, v3);
            if (s(v3)) {
                i0.o(v3, u0.b.a.j, new j(this));
            }
        }
        return false;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public final boolean r(CoordinatorLayout coordinatorLayout, V v3, MotionEvent motionEvent) {
        if (this.f11394a == null) {
            return false;
        }
        if (this.f11397d && motionEvent.getActionMasked() == 3) {
            return true;
        }
        this.f11394a.k(motionEvent);
        return true;
    }

    public boolean s(View view) {
        return true;
    }
}
