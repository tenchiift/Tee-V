package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class x extends t0.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final RecyclerView f4070d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f4071e;

    public static class a extends t0.a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final x f4072d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final WeakHashMap f4073e = new WeakHashMap();

        public a(x xVar) {
            this.f4072d = xVar;
        }

        @Override // t0.a
        public final boolean a(View view, AccessibilityEvent accessibilityEvent) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            return aVar != null ? aVar.a(view, accessibilityEvent) : this.f33862a.dispatchPopulateAccessibilityEvent(view, accessibilityEvent);
        }

        @Override // t0.a
        public final u0.c b(View view) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            return aVar != null ? aVar.b(view) : super.b(view);
        }

        @Override // t0.a
        public final void c(View view, AccessibilityEvent accessibilityEvent) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                aVar.c(view, accessibilityEvent);
            } else {
                super.c(view, accessibilityEvent);
            }
        }

        @Override // t0.a
        public final void d(@SuppressLint({"InvalidNullabilityOverride"}) View view, @SuppressLint({"InvalidNullabilityOverride"}) u0.b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            x xVar = this.f4072d;
            RecyclerView recyclerView = xVar.f4070d;
            RecyclerView recyclerView2 = xVar.f4070d;
            boolean zQ = recyclerView.Q();
            View.AccessibilityDelegate accessibilityDelegate = this.f33862a;
            if (zQ || recyclerView2.getLayoutManager() == null) {
                accessibilityDelegate.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
                return;
            }
            recyclerView2.getLayoutManager().f0(view, bVar);
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                aVar.d(view, bVar);
            } else {
                accessibilityDelegate.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
            }
        }

        @Override // t0.a
        public final void e(View view, AccessibilityEvent accessibilityEvent) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                aVar.e(view, accessibilityEvent);
            } else {
                super.e(view, accessibilityEvent);
            }
        }

        @Override // t0.a
        public final boolean f(ViewGroup viewGroup, View view, AccessibilityEvent accessibilityEvent) {
            t0.a aVar = (t0.a) this.f4073e.get(viewGroup);
            return aVar != null ? aVar.f(viewGroup, view, accessibilityEvent) : this.f33862a.onRequestSendAccessibilityEvent(viewGroup, view, accessibilityEvent);
        }

        @Override // t0.a
        public final boolean g(@SuppressLint({"InvalidNullabilityOverride"}) View view, int i10, @SuppressLint({"InvalidNullabilityOverride"}) Bundle bundle) {
            x xVar = this.f4072d;
            RecyclerView recyclerView = xVar.f4070d;
            RecyclerView recyclerView2 = xVar.f4070d;
            if (recyclerView.Q() || recyclerView2.getLayoutManager() == null) {
                return super.g(view, i10, bundle);
            }
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                if (aVar.g(view, i10, bundle)) {
                    return true;
                }
            } else if (super.g(view, i10, bundle)) {
                return true;
            }
            RecyclerView.v vVar = recyclerView2.getLayoutManager().f3779b.f3710c;
            return false;
        }

        @Override // t0.a
        public final void h(View view, int i10) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                aVar.h(view, i10);
            } else {
                super.h(view, i10);
            }
        }

        @Override // t0.a
        public final void i(View view, AccessibilityEvent accessibilityEvent) {
            t0.a aVar = (t0.a) this.f4073e.get(view);
            if (aVar != null) {
                aVar.i(view, accessibilityEvent);
            } else {
                super.i(view, accessibilityEvent);
            }
        }
    }

    public x(RecyclerView recyclerView) {
        this.f4070d = recyclerView;
        a aVar = this.f4071e;
        if (aVar != null) {
            this.f4071e = aVar;
        } else {
            this.f4071e = new a(this);
        }
    }

    @Override // t0.a
    public final void c(@SuppressLint({"InvalidNullabilityOverride"}) View view, @SuppressLint({"InvalidNullabilityOverride"}) AccessibilityEvent accessibilityEvent) {
        super.c(view, accessibilityEvent);
        if (!(view instanceof RecyclerView) || this.f4070d.Q()) {
            return;
        }
        RecyclerView recyclerView = (RecyclerView) view;
        if (recyclerView.getLayoutManager() != null) {
            recyclerView.getLayoutManager().d0(accessibilityEvent);
        }
    }

    @Override // t0.a
    public final void d(@SuppressLint({"InvalidNullabilityOverride"}) View view, @SuppressLint({"InvalidNullabilityOverride"}) u0.b bVar) {
        this.f33862a.onInitializeAccessibilityNodeInfo(view, bVar.f34539a);
        RecyclerView recyclerView = this.f4070d;
        if (recyclerView.Q() || recyclerView.getLayoutManager() == null) {
            return;
        }
        RecyclerView.o layoutManager = recyclerView.getLayoutManager();
        RecyclerView recyclerView2 = layoutManager.f3779b;
        layoutManager.e0(recyclerView2.f3710c, recyclerView2.f3723i0, bVar);
    }

    @Override // t0.a
    public final boolean g(@SuppressLint({"InvalidNullabilityOverride"}) View view, int i10, @SuppressLint({"InvalidNullabilityOverride"}) Bundle bundle) {
        if (super.g(view, i10, bundle)) {
            return true;
        }
        RecyclerView recyclerView = this.f4070d;
        if (recyclerView.Q() || recyclerView.getLayoutManager() == null) {
            return false;
        }
        return recyclerView.getLayoutManager().t0(i10, bundle);
    }
}
