package com.google.android.exoplayer2.ui;

import android.content.Context;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.CaptioningManager;
import android.widget.FrameLayout;
import d7.j0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class SubtitleView extends FrameLayout implements r6.j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public List<r6.a> f10154a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public com.google.android.exoplayer2.ui.a f10155b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10156c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f10157d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f10158e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f10159f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f10160g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10161h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public a f10162i;
    public View j;

    public interface a {
        void a(List<r6.a> list, com.google.android.exoplayer2.ui.a aVar, float f10, int i10, float f11);
    }

    public SubtitleView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f10154a = Collections.EMPTY_LIST;
        this.f10155b = com.google.android.exoplayer2.ui.a.f10189g;
        this.f10156c = 0;
        this.f10157d = 0.0533f;
        this.f10158e = 0.08f;
        this.f10159f = true;
        this.f10160g = true;
        CanvasSubtitleOutput canvasSubtitleOutput = new CanvasSubtitleOutput(context, 0);
        this.f10162i = canvasSubtitleOutput;
        this.j = canvasSubtitleOutput;
        addView(canvasSubtitleOutput);
        this.f10161h = 1;
    }

    private List<r6.a> getCuesWithStylingPreferencesApplied() {
        if (this.f10159f && this.f10160g) {
            return this.f10154a;
        }
        ArrayList arrayList = new ArrayList(this.f10154a.size());
        for (int i10 = 0; i10 < this.f10154a.size(); i10++) {
            r6.a.C0327a c0327aA = this.f10154a.get(i10).a();
            if (!this.f10159f) {
                c0327aA.f32075n = false;
                CharSequence charSequence = c0327aA.f32063a;
                if (charSequence instanceof Spanned) {
                    if (!(charSequence instanceof Spannable)) {
                        c0327aA.f32063a = SpannableString.valueOf(charSequence);
                    }
                    CharSequence charSequence2 = c0327aA.f32063a;
                    charSequence2.getClass();
                    Spannable spannable = (Spannable) charSequence2;
                    for (Object obj : spannable.getSpans(0, spannable.length(), Object.class)) {
                        if (!(obj instanceof v6.b)) {
                            spannable.removeSpan(obj);
                        }
                    }
                }
                j.a(c0327aA);
            } else if (!this.f10160g) {
                j.a(c0327aA);
            }
            arrayList.add(c0327aA.a());
        }
        return arrayList;
    }

    private float getUserCaptionFontScale() {
        CaptioningManager captioningManager;
        if (j0.f21513a < 19 || isInEditMode() || (captioningManager = (CaptioningManager) getContext().getSystemService("captioning")) == null || !captioningManager.isEnabled()) {
            return 1.0f;
        }
        return captioningManager.getFontScale();
    }

    private com.google.android.exoplayer2.ui.a getUserCaptionStyle() {
        CaptioningManager captioningManager;
        int i10 = j0.f21513a;
        com.google.android.exoplayer2.ui.a aVar = com.google.android.exoplayer2.ui.a.f10189g;
        if (i10 < 19 || isInEditMode() || (captioningManager = (CaptioningManager) getContext().getSystemService("captioning")) == null || !captioningManager.isEnabled()) {
            return aVar;
        }
        CaptioningManager.CaptionStyle userStyle = captioningManager.getUserStyle();
        if (i10 >= 21) {
            return new com.google.android.exoplayer2.ui.a(userStyle.hasForegroundColor() ? userStyle.foregroundColor : -1, userStyle.hasBackgroundColor() ? userStyle.backgroundColor : -16777216, userStyle.hasWindowColor() ? userStyle.windowColor : 0, userStyle.hasEdgeType() ? userStyle.edgeType : 0, userStyle.hasEdgeColor() ? userStyle.edgeColor : -1, userStyle.getTypeface());
        }
        return new com.google.android.exoplayer2.ui.a(userStyle.foregroundColor, userStyle.backgroundColor, 0, userStyle.edgeType, userStyle.edgeColor, userStyle.getTypeface());
    }

    private <T extends View & a> void setView(T t10) {
        removeView(this.j);
        View view = this.j;
        if (view instanceof WebViewSubtitleOutput) {
            ((WebViewSubtitleOutput) view).f10182b.destroy();
        }
        this.j = t10;
        this.f10162i = t10;
        addView(t10);
    }

    public final void a() {
        this.f10162i.a(getCuesWithStylingPreferencesApplied(), this.f10155b, this.f10157d, this.f10156c, this.f10158e);
    }

    @Override // r6.j
    public final void e(List<r6.a> list) {
        setCues(list);
    }

    public void setApplyEmbeddedFontSizes(boolean z10) {
        this.f10160g = z10;
        a();
    }

    public void setApplyEmbeddedStyles(boolean z10) {
        this.f10159f = z10;
        a();
    }

    public void setBottomPaddingFraction(float f10) {
        this.f10158e = f10;
        a();
    }

    public void setCues(List<r6.a> list) {
        if (list == null) {
            list = Collections.EMPTY_LIST;
        }
        this.f10154a = list;
        a();
    }

    public void setFractionalTextSize(float f10) {
        this.f10156c = 0;
        this.f10157d = f10;
        a();
    }

    public void setStyle(com.google.android.exoplayer2.ui.a aVar) {
        this.f10155b = aVar;
        a();
    }

    public void setViewType(int i10) {
        if (this.f10161h == i10) {
            return;
        }
        if (i10 == 1) {
            setView(new CanvasSubtitleOutput(getContext(), 0));
        } else {
            if (i10 != 2) {
                throw new IllegalArgumentException();
            }
            setView(new WebViewSubtitleOutput(getContext()));
        }
        this.f10161h = i10;
    }
}
