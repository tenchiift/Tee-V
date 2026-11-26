package com.google.android.gms.internal.cast;

import android.widget.TextView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class x extends m7.a implements k7.d.InterfaceC0260d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f11219b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bg.g f11220c;

    public x(TextView textView, bg.g gVar) {
        this.f11219b = textView;
        this.f11220c = gVar;
        f();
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
        this.f28250a = null;
        f();
    }

    public final void f() {
        k7.d dVar = this.f28250a;
        TextView textView = this.f11219b;
        if (dVar == null || !dVar.j()) {
            textView.setText(textView.getContext().getString(R.string.cast_invalid_stream_duration_text));
            return;
        }
        boolean zL = dVar.l();
        bg.g gVar = this.f11220c;
        if (zL && gVar.j() == null) {
            textView.setVisibility(8);
            return;
        }
        textView.setVisibility(0);
        textView.setText(gVar.m(gVar.g() + ((long) gVar.b())));
    }
}
