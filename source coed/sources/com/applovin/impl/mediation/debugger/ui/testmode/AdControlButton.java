package com.applovin.impl.mediation.debugger.ui.testmode;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import com.applovin.mediation.MaxAdFormat;

/* JADX INFO: loaded from: classes.dex */
public class AdControlButton extends RelativeLayout implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final GradientDrawable f7386a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Button f7387b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final com.applovin.impl.a f7388c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private b f7389d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private MaxAdFormat f7390e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private a f7391f;

    public interface a {
        void onClick(AdControlButton adControlButton);
    }

    public enum b {
        LOAD,
        LOADING,
        SHOW
    }

    public AdControlButton(Context context) {
        this(context, null, 0);
    }

    public AdControlButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AdControlButton(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        GradientDrawable gradientDrawable = new GradientDrawable();
        this.f7386a = gradientDrawable;
        Button button = new Button(getContext());
        this.f7387b = button;
        com.applovin.impl.a aVar = new com.applovin.impl.a(getContext(), 20, R.attr.progressBarStyleSmall);
        this.f7388c = aVar;
        b bVar = b.LOAD;
        this.f7389d = bVar;
        setBackgroundColor(0);
        FrameLayout frameLayout = new FrameLayout(context);
        addView(frameLayout, new FrameLayout.LayoutParams(-1, -1, 17));
        button.setOnClickListener(this);
        frameLayout.addView(button, new FrameLayout.LayoutParams(-1, -1, 17));
        gradientDrawable.setCornerRadius(20.0f);
        button.setBackground(gradientDrawable);
        a();
        aVar.setColor(-1);
        addView(aVar, new FrameLayout.LayoutParams(-1, -1, 17));
        c(bVar);
    }

    private int a(b bVar) {
        if (b.LOAD != bVar && b.LOADING != bVar) {
            return getContext().getColor(com.applovin.sdk.R.color.applovin_sdk_adControlbutton_brightBlueColor);
        }
        return getContext().getColor(com.applovin.sdk.R.color.applovin_sdk_brand_color);
    }

    private void a() {
        this.f7387b.setTextColor(new ColorStateList(new int[][]{new int[]{R.attr.state_pressed}, new int[0]}, new int[]{getContext().getColor(com.applovin.sdk.R.color.applovin_sdk_highlightTextColor), -1}));
    }

    private String b(b bVar) {
        if (b.LOAD == bVar) {
            return "Load";
        }
        return b.LOADING == bVar ? "" : "Show";
    }

    private void c(b bVar) {
        if (b.LOADING == bVar) {
            setEnabled(false);
            this.f7388c.a();
        } else {
            setEnabled(true);
            this.f7388c.b();
        }
        this.f7387b.setText(b(bVar));
        this.f7386a.setColor(a(bVar));
    }

    public b getControlState() {
        return this.f7389d;
    }

    public MaxAdFormat getFormat() {
        return this.f7390e;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        a aVar = this.f7391f;
        if (aVar != null) {
            aVar.onClick(this);
        }
    }

    public void setControlState(b bVar) {
        if (this.f7389d != bVar) {
            c(bVar);
        }
        this.f7389d = bVar;
    }

    public void setFormat(MaxAdFormat maxAdFormat) {
        this.f7390e = maxAdFormat;
    }

    public void setOnClickListener(a aVar) {
        this.f7391f = aVar;
    }
}
