package com.google.android.gms.internal.cast;

import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.google.android.gms.cast.framework.media.widget.CastSeekBar;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends w {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final RelativeLayout f10882c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final TextView f10883d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CastSeekBar f10884e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final bg.g f10885f;

    public a0(RelativeLayout relativeLayout, CastSeekBar castSeekBar, bg.g gVar) {
        this.f10882c = relativeLayout;
        TextView textView = (TextView) relativeLayout.findViewById(R.id.tooltip);
        this.f10883d = textView;
        this.f10884e = castSeekBar;
        this.f10885f = gVar;
        TypedArray typedArrayObtainStyledAttributes = textView.getContext().obtainStyledAttributes(null, j7.e.f25593a, R.attr.castExpandedControllerStyle, R.style.CastExpandedController);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(22, 0);
        typedArrayObtainStyledAttributes.recycle();
        textView.getBackground().setColorFilter(textView.getContext().getResources().getColor(resourceId), PorterDuff.Mode.SRC_IN);
    }

    @Override // m7.a
    public final void b() {
        h();
    }

    @Override // m7.a
    public final void d(j7.c cVar) {
        super.d(cVar);
        h();
    }

    @Override // m7.a
    public final void e() {
        this.f28250a = null;
        h();
    }

    @Override // com.google.android.gms.internal.cast.w
    public final void f(boolean z10) {
        this.f11213b = z10;
        h();
    }

    @Override // com.google.android.gms.internal.cast.w
    public final void g() {
        h();
    }

    public final void h() {
        k7.d dVar = this.f28250a;
        RelativeLayout relativeLayout = this.f10882c;
        if (dVar == null || !dVar.j() || this.f11213b) {
            relativeLayout.setVisibility(8);
            return;
        }
        relativeLayout.setVisibility(0);
        CastSeekBar castSeekBar = this.f10884e;
        long progress = castSeekBar.getProgress();
        bg.g gVar = this.f10885f;
        String strM = gVar.m(gVar.g() + progress);
        TextView textView = this.f10883d;
        textView.setText(strM);
        int measuredWidth = (castSeekBar.getMeasuredWidth() - castSeekBar.getPaddingLeft()) - castSeekBar.getPaddingRight();
        textView.measure(View.MeasureSpec.makeMeasureSpec(measuredWidth, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(0, 0));
        int measuredWidth2 = textView.getMeasuredWidth();
        int iMin = Math.min(Math.max(0, ((int) ((((double) castSeekBar.getProgress()) / ((double) castSeekBar.getMaxProgress())) * ((double) measuredWidth))) - (measuredWidth2 / 2)), measuredWidth - measuredWidth2);
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textView.getLayoutParams();
        layoutParams.leftMargin = iMin;
        textView.setLayoutParams(layoutParams);
    }
}
