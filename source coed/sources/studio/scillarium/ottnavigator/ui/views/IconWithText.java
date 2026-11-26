package studio.scillarium.ottnavigator.ui.views;

import android.content.Context;
import android.graphics.PorterDuff;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import cc.r;
import gg.a;
import k0.h;
import studio.scillarium.icon.IconView;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class IconWithText extends LinearLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final IconView f33730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final OutlineTextView f33731b;

    public IconWithText(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        setOrientation(0);
        setGravity(16);
        boolean z10 = m1.f35931a;
        setMinimumWidth(m1.m(50));
        IconView iconView = new IconView(context, null, 6);
        iconView.setColorFilter(m1.c(R.attr.fg_normal, context), PorterDuff.Mode.SRC_IN);
        int iM = m1.m(8);
        iconView.setPadding(iM, iM, iM, iM);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(m1.m(48), m1.m(48));
        layoutParams.gravity = 16;
        r rVar = r.f5602a;
        addView(iconView, layoutParams);
        this.f33730a = iconView;
        OutlineTextView outlineTextView = new OutlineTextView(context, null, 6, 0);
        outlineTextView.setVisibility(8);
        outlineTextView.setTypeface(h.b(R.font.clear, context));
        outlineTextView.setIncludeFontPadding(false);
        outlineTextView.setPadding(0, 0, m1.m(8), 0);
        outlineTextView.setTextColor(m1.c(R.attr.fg_normal, context));
        outlineTextView.setTextScaleX(0.9f);
        outlineTextView.setTextSize(0, m1.d(R.attr.font_normal, context));
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams2.gravity = 16;
        addView(outlineTextView, layoutParams2);
        this.f33731b = outlineTextView;
    }

    public final void a(final String str, boolean z10) {
        OutlineTextView outlineTextView = this.f33731b;
        outlineTextView.setText(str);
        outlineTextView.setVisibility(8);
        if (!z10) {
            outlineTextView.setVisibility(str.length() != 0 ? 0 : 8);
            return;
        }
        if (isFocused()) {
            outlineTextView.setVisibility(str.length() != 0 ? 0 : 8);
        }
        setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: rh.g
            @Override // android.view.View.OnFocusChangeListener
            public final void onFocusChange(View view, boolean z11) {
                this.f32209a.f33731b.setVisibility((!z11 || str.length() <= 0) ? 8 : 0);
            }
        });
    }

    /* JADX INFO: renamed from: setIcon-QDZElBA, reason: not valid java name */
    public final void m471setIconQDZElBA(int i10) {
        this.f33730a.m470setIcongaSuzFI(new a(i10));
    }
}
