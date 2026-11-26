package com.google.android.gms.internal.cast;

import android.widget.ProgressBar;

/* JADX INFO: loaded from: classes.dex */
public final class p extends m7.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ProgressBar f11099b;

    public p(ProgressBar progressBar) {
        this.f11099b = progressBar;
    }

    @Override // m7.a
    public final void b() {
        k7.d dVar = this.f28250a;
        ProgressBar progressBar = this.f11099b;
        if (dVar == null || !dVar.j() || dVar.k()) {
            progressBar.setVisibility(0);
        } else {
            progressBar.setVisibility(8);
        }
    }

    @Override // m7.a
    public final void c() {
        this.f11099b.setVisibility(0);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        k7.d dVar = this.f28250a;
        ProgressBar progressBar = this.f11099b;
        if (dVar == null || !dVar.j() || dVar.k()) {
            progressBar.setVisibility(0);
        } else {
            progressBar.setVisibility(8);
        }
    }

    @Override // m7.a
    public final void e() {
        this.f11099b.setVisibility(8);
        this.f28250a = null;
    }
}
