package com.google.android.gms.internal.cast;

import android.content.Context;
import android.widget.ImageView;
import com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class r extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11142b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f11143c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f11144d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f11145e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public q f11146f;

    public r(ImageView imageView, ExpandedControllerActivity expandedControllerActivity) {
        this.f11142b = imageView;
        Context applicationContext = expandedControllerActivity.getApplicationContext();
        this.f11145e = applicationContext;
        this.f11143c = applicationContext.getString(R.string.cast_mute);
        this.f11144d = applicationContext.getString(R.string.cast_unmute);
        imageView.setEnabled(false);
        this.f11146f = null;
    }

    @Override // m7.a
    public final void b() {
        f();
    }

    @Override // m7.a
    public final void c() {
        this.f11142b.setEnabled(false);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        if (this.f11146f == null) {
            this.f11146f = new q(this);
        }
        super.d(cVar);
        q qVar = this.f11146f;
        cVar.getClass();
        t7.g.b("Must be called from the main thread.");
        if (qVar != null) {
            cVar.f25584d.add(qVar);
        }
        f();
    }

    @Override // m7.a
    public final void e() {
        q qVar;
        this.f11142b.setEnabled(false);
        j7.c cVarC = j7.b.c(this.f11145e).b().c();
        if (cVarC != null && (qVar = this.f11146f) != null) {
            t7.g.b("Must be called from the main thread.");
            cVarC.f25584d.remove(qVar);
        }
        this.f28250a = null;
    }

    public final void f() {
        j7.c cVarC = j7.b.c(this.f11145e).b().c();
        boolean z10 = false;
        ImageView imageView = this.f11142b;
        if (cVarC == null || !cVarC.c()) {
            imageView.setEnabled(false);
            return;
        }
        k7.d dVar = this.f28250a;
        if (dVar == null || !dVar.j()) {
            imageView.setEnabled(false);
        } else {
            imageView.setEnabled(true);
        }
        t7.g.b("Must be called from the main thread.");
        i7.c0 c0Var = cVarC.f25588h;
        if (c0Var != null) {
            c0Var.g();
            if (c0Var.f24439v) {
                z10 = true;
            }
        }
        imageView.setSelected(z10);
        imageView.setContentDescription(z10 ? this.f11144d : this.f11143c);
    }
}
