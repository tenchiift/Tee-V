package com.google.android.gms.internal.cast;

import android.annotation.TargetApi;
import android.graphics.drawable.Drawable;
import android.widget.ImageView;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class s extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11155b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Drawable f11156c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f11157d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Drawable f11158e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f11159f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Drawable f11160g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f11161h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f11162i = false;

    public s(ImageView imageView, ExpandedControllerActivity expandedControllerActivity, Drawable drawable, Drawable drawable2, Drawable drawable3) {
        this.f11155b = imageView;
        this.f11156c = drawable;
        this.f11158e = drawable2;
        this.f11160g = drawable3;
        this.f11157d = expandedControllerActivity.getString(R.string.cast_play);
        this.f11159f = expandedControllerActivity.getString(R.string.cast_pause);
        this.f11161h = expandedControllerActivity.getString(R.string.cast_stop);
        imageView.setEnabled(false);
    }

    @Override // m7.a
    public final void b() {
        h();
    }

    @Override // m7.a
    public final void c() {
        g(true);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        h();
    }

    @Override // m7.a
    public final void e() {
        this.f11155b.setEnabled(false);
        this.f28250a = null;
    }

    public final void f(String str, Drawable drawable) {
        ImageView imageView = this.f11155b;
        boolean zEquals = drawable.equals(imageView.getDrawable());
        imageView.setImageDrawable(drawable);
        imageView.setContentDescription(str);
        imageView.setVisibility(0);
        imageView.setEnabled(true);
        if (zEquals || !this.f11162i) {
            return;
        }
        imageView.sendAccessibilityEvent(8);
    }

    @TargetApi(21)
    public final void g(boolean z10) {
        ImageView imageView = this.f11155b;
        this.f11162i = imageView.isAccessibilityFocused();
        imageView.setVisibility(0);
        imageView.setEnabled(!z10);
    }

    public final void h() {
        k7.d dVar = this.f28250a;
        if (dVar == null || !dVar.j()) {
            this.f11155b.setEnabled(false);
            return;
        }
        if (dVar.o()) {
            if (dVar.l()) {
                f(this.f11161h, this.f11160g);
                return;
            } else {
                f(this.f11159f, this.f11158e);
                return;
            }
        }
        if (dVar.k()) {
            g(false);
            return;
        }
        if (dVar.n()) {
            f(this.f11157d, this.f11156c);
        } else if (dVar.m()) {
            g(true);
        }
    }
}
