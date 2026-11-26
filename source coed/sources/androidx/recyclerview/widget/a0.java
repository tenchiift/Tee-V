package androidx.recyclerview.widget;

import android.annotation.SuppressLint;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import android.widget.Scroller;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class a0 extends RecyclerView.r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public RecyclerView f3898a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Scroller f3899b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f3900c = new a();

    public class a extends RecyclerView.t {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f3901a = false;

        public a() {
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public final void a(int i10) {
            if (i10 == 0 && this.f3901a) {
                this.f3901a = false;
                a0.this.f();
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.t
        public final void b(RecyclerView recyclerView, int i10, int i11) {
            if (i10 == 0 && i11 == 0) {
                return;
            }
            this.f3901a = true;
        }
    }

    public void a(RecyclerView recyclerView) throws IllegalStateException {
        RecyclerView recyclerView2 = this.f3898a;
        if (recyclerView2 == recyclerView) {
            return;
        }
        a aVar = this.f3900c;
        if (recyclerView2 != null) {
            ArrayList arrayList = recyclerView2.f3726k0;
            if (arrayList != null) {
                arrayList.remove(aVar);
            }
            this.f3898a.setOnFlingListener(null);
        }
        this.f3898a = recyclerView;
        if (recyclerView != null) {
            if (recyclerView.getOnFlingListener() != null) {
                throw new IllegalStateException("An instance of OnFlingListener already set.");
            }
            this.f3898a.j(aVar);
            this.f3898a.setOnFlingListener(this);
            this.f3899b = new Scroller(this.f3898a.getContext(), new DecelerateInterpolator());
            f();
        }
    }

    public abstract int[] b(RecyclerView.o oVar, View view);

    public abstract RecyclerView.y c(RecyclerView.o oVar);

    @SuppressLint({"UnknownNullness"})
    public abstract View d(RecyclerView.o oVar);

    @SuppressLint({"UnknownNullness"})
    public abstract int e(RecyclerView.o oVar, int i10, int i11);

    public final void f() {
        RecyclerView.o layoutManager;
        View viewD;
        RecyclerView recyclerView = this.f3898a;
        if (recyclerView == null || (layoutManager = recyclerView.getLayoutManager()) == null || (viewD = d(layoutManager)) == null) {
            return;
        }
        int[] iArrB = b(layoutManager, viewD);
        int i10 = iArrB[0];
        if (i10 == 0 && iArrB[1] == 0) {
            return;
        }
        this.f3898a.m0(i10, iArrB[1]);
    }
}
