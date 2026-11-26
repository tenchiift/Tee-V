package rh;

import ag.g0;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes4.dex */
public final class l implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ WeakReference f32220a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ FrameLayout f32221b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ FrameLayout.LayoutParams f32222c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ View f32223d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ViewGroup.LayoutParams f32224e;

    public l(WeakReference weakReference, FrameLayout frameLayout, FrameLayout.LayoutParams layoutParams, View view, ViewGroup.LayoutParams layoutParams2) {
        this.f32220a = weakReference;
        this.f32221b = frameLayout;
        this.f32222c = layoutParams;
        this.f32223d = view;
        this.f32224e = layoutParams2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        View view = this.f32223d;
        try {
            View view2 = (View) this.f32220a.get();
            if (view2 != null && view2.isAttachedToWindow()) {
                this.f32221b.setLayoutParams(this.f32222c);
                view.setLayoutParams(this.f32224e);
                view.invalidate();
            }
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
