package com.google.android.gms.internal.cast;

import android.widget.TextView;
import com.google.android.gms.cast.MediaInfo;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class z extends m7.a implements k7.d.InterfaceC0260d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f11243b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bg.g f11244c;

    public z(TextView textView, bg.g gVar) {
        this.f11243b = textView;
        this.f11244c = gVar;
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
        TextView textView = this.f11243b;
        if (dVar == null || !dVar.j()) {
            textView.setText(textView.getContext().getString(R.string.cast_invalid_stream_duration_text));
            return;
        }
        long jD = dVar.d();
        if (jD == MediaInfo.f10396t) {
            jD = dVar.i();
        }
        textView.setText(this.f11244c.m(jD));
    }
}
