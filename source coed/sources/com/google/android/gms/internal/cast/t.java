package com.google.android.gms.internal.cast;

import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public final class t extends m7.a implements k7.d.InterfaceC0260d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ImageView f11177b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bg.g f11178c;

    public t(ImageView imageView, bg.g gVar) {
        this.f11177b = imageView;
        this.f11178c = gVar;
        imageView.setEnabled(false);
    }

    @Override // k7.d.InterfaceC0260d
    public final void a(long j) {
        f();
    }

    @Override // m7.a
    public final void b() {
        f();
    }

    @Override // m7.a
    public final void c() {
        this.f11177b.setEnabled(false);
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        k7.d dVar = this.f28250a;
        if (dVar != null) {
            dVar.b(this, 1000L);
        }
        f();
    }

    @Override // m7.a
    public final void e() {
        k7.d dVar = this.f28250a;
        if (dVar != null) {
            dVar.q(this);
        }
        this.f11177b.setEnabled(false);
        this.f28250a = null;
        f();
    }

    public final void f() {
        k7.d dVar = this.f28250a;
        boolean z10 = false;
        ImageView imageView = this.f11177b;
        if (dVar == null || !dVar.j() || dVar.p()) {
            imageView.setEnabled(false);
            return;
        }
        if (!dVar.l()) {
            imageView.setEnabled(true);
            return;
        }
        if (dVar.y()) {
            bg.g gVar = this.f11178c;
            if ((gVar.g() + ((long) gVar.a())) - (gVar.g() + ((long) gVar.e())) >= 10000) {
                z10 = true;
            }
        }
        imageView.setEnabled(z10);
    }
}
