package com.google.android.gms.internal.cast;

import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class y extends m7.a implements k7.d.InterfaceC0260d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final TextView f11230b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ImageView f11231c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final bg.g f11232d;

    public y(View view, bg.g gVar) {
        this.f11230b = (TextView) view.findViewById(R.id.live_indicator_text);
        ImageView imageView = (ImageView) view.findViewById(R.id.live_indicator_dot);
        this.f11231c = imageView;
        this.f11232d = gVar;
        TypedArray typedArrayObtainStyledAttributes = imageView.getContext().obtainStyledAttributes(null, j7.e.f25593a, R.attr.castExpandedControllerStyle, R.style.CastExpandedController);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(13, 0);
        typedArrayObtainStyledAttributes.recycle();
        imageView.getDrawable().setColorFilter(imageView.getContext().getResources().getColor(resourceId), PorterDuff.Mode.SRC_IN);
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
        boolean zN;
        k7.d dVar = this.f28250a;
        ImageView imageView = this.f11231c;
        TextView textView = this.f11230b;
        if (dVar == null || !dVar.j() || !dVar.l()) {
            textView.setVisibility(8);
            imageView.setVisibility(8);
            return;
        }
        if (dVar.y()) {
            bg.g gVar = this.f11232d;
            zN = gVar.n(gVar.g() + ((long) gVar.a()));
        } else {
            zN = dVar.o();
        }
        textView.setVisibility(0);
        imageView.setVisibility(true == zN ? 0 : 8);
        c3.a(c2.CAF_EXPANDED_CONTROLLER_WITH_LIVE_CONTENT);
    }
}
