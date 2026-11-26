package com.applovin.mediation.ads;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.mediarouter.media.x;
import com.TryRoom;
import com.applovin.impl.g8;
import com.applovin.impl.mediation.ads.MaxAdViewImpl;
import com.applovin.impl.s;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.mediation.MaxAdRequestListener;
import com.applovin.mediation.MaxAdRevenueListener;
import com.applovin.mediation.MaxAdReviewListener;
import com.applovin.mediation.MaxAdViewAdListener;
import com.applovin.mediation.MaxAdViewConfiguration;
import com.applovin.sdk.AppLovinSdk;
import com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer;

/* JADX INFO: loaded from: classes.dex */
public class MaxAdView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private MaxAdViewImpl f9252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private View f9253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f9254c;

    public MaxAdView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MaxAdView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        String strA = s.a(context, attributeSet, "http://=", HandleInvocationsFromAdViewer.KEY_AD_UNIT_ID);
        String strA2 = s.a(context, attributeSet, "http://=", "adFormat");
        MaxAdFormat fromString = StringUtils.isValidString(strA2) ? MaxAdFormat.formatFromString(strA2) : s.a(context);
        int attributeIntValue = attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "gravity", 49);
        if (strA == null) {
            throw new IllegalArgumentException("No ad unit ID specified");
        }
        if (TextUtils.isEmpty(strA)) {
            throw new IllegalArgumentException("Empty ad unit ID specified");
        }
        if (isInEditMode()) {
            a(context);
        } else {
            a(strA, fromString, null, attributeIntValue, context);
        }
    }

    public MaxAdView(String str) {
        this(str, (MaxAdViewConfiguration) null);
    }

    @Deprecated
    public MaxAdView(String str, Context context) {
        this(str, AppLovinSdk.getInstance(context), context);
    }

    public MaxAdView(String str, MaxAdFormat maxAdFormat) {
        this(str, maxAdFormat, (MaxAdViewConfiguration) null);
    }

    @Deprecated
    public MaxAdView(String str, MaxAdFormat maxAdFormat, Context context) {
        this(str, maxAdFormat, AppLovinSdk.getInstance(context), context);
    }

    public MaxAdView(String str, MaxAdFormat maxAdFormat, MaxAdViewConfiguration maxAdViewConfiguration) {
        super(l.p());
        String str2 = "MaxAdView(adUnitId=" + str + ", adFormat=" + maxAdFormat + ", configuration=" + maxAdViewConfiguration + ")";
        a(str, maxAdFormat, maxAdViewConfiguration, 49, l.p());
    }

    @Deprecated
    public MaxAdView(String str, MaxAdFormat maxAdFormat, AppLovinSdk appLovinSdk, Context context) {
        super(context);
        String str2 = "MaxAdView(adUnitId=" + str + ", adFormat=" + maxAdFormat + ")";
        a(str, maxAdFormat, null, 49, context);
    }

    public MaxAdView(String str, MaxAdViewConfiguration maxAdViewConfiguration) {
        this(str, s.a(l.p()), maxAdViewConfiguration);
    }

    @Deprecated
    public MaxAdView(String str, AppLovinSdk appLovinSdk, Context context) {
        this(str, s.a(context), context);
    }

    private void a(Context context) {
        DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
        int i10 = displayMetrics.widthPixels;
        int i11 = displayMetrics.heightPixels;
        TextView textView = new TextView(context);
        textView.setBackgroundColor(Color.rgb(220, 220, 220));
        textView.setTextColor(-16777216);
        textView.setText("AppLovin MAX Ad");
        textView.setGravity(17);
        addView(textView, i10, i11);
    }

    private void a(String str, MaxAdFormat maxAdFormat, MaxAdViewConfiguration maxAdViewConfiguration, int i10, Context context) {
        View view = new View(context.getApplicationContext());
        this.f9253b = view;
        view.setBackgroundColor(0);
        addView(this.f9253b);
        this.f9253b.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.f9254c = getVisibility();
        this.f9252a = new MaxAdViewImpl(str.trim(), maxAdFormat, maxAdViewConfiguration, this, this.f9253b, context);
        setGravity(i10);
        if (getBackground() instanceof ColorDrawable) {
            setBackgroundColor(((ColorDrawable) getBackground()).getColor());
        }
        super.setBackgroundColor(0);
    }

    public void destroy() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        this.f9252a.destroy();
    }

    public MaxAdFormat getAdFormat() {
        return this.f9252a.getAdFormat();
    }

    public String getAdUnitId() {
        return this.f9252a.getAdUnitId();
    }

    public String getPlacement() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        return this.f9252a.getPlacement();
    }

    public void loadAd() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        MaxAdViewImpl maxAdViewImpl2 = this.f9252a;
        TryRoom.DianePie();
    }

    @Override // android.view.View
    public void onWindowVisibilityChanged(int i10) {
        super.onWindowVisibilityChanged(i10);
        if (isInEditMode()) {
            return;
        }
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "onWindowVisibilityChanged(visibility=" + i10 + ")";
        if (this.f9252a != null && g8.a(this.f9254c, i10)) {
            this.f9252a.onWindowVisibilityChanged(i10);
        }
        this.f9254c = i10;
    }

    public void setAdReviewListener(MaxAdReviewListener maxAdReviewListener) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setAdReviewListener(listener=" + maxAdReviewListener + ")";
        this.f9252a.setAdReviewListener(maxAdReviewListener);
    }

    @Override // android.view.View
    public void setAlpha(float f10) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setAlpha(alpha=" + f10 + ")";
        View view = this.f9253b;
        if (view != null) {
            view.setAlpha(f10);
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i10) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setBackgroundColor(color=" + i10 + ")";
        MaxAdViewImpl maxAdViewImpl2 = this.f9252a;
        if (maxAdViewImpl2 != null) {
            maxAdViewImpl2.setPublisherBackgroundColor(i10);
        }
        View view = this.f9253b;
        if (view != null) {
            view.setBackgroundColor(i10);
        }
    }

    public void setCustomData(String str) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str2 = "setCustomData(value=" + str + ")";
        this.f9252a.setCustomData(str);
    }

    public void setExtraParameter(String str, String str2) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        x.d("setExtraParameter(key=", str, ", value=", str2, ")");
        this.f9252a.setExtraParameter(str, str2);
    }

    public void setListener(MaxAdViewAdListener maxAdViewAdListener) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setListener(listener=" + maxAdViewAdListener + ")";
        this.f9252a.setListener(maxAdViewAdListener);
    }

    public void setLocalExtraParameter(String str, Object obj) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str2 = "setLocalExtraParameter(key=" + str + ", value=" + obj + ")";
        this.f9252a.setLocalExtraParameter(str, obj);
    }

    public void setPlacement(String str) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str2 = "setPlacement(placement=" + str + ")";
        this.f9252a.setPlacement(str);
    }

    public void setRequestListener(MaxAdRequestListener maxAdRequestListener) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setRequestListener(listener=" + maxAdRequestListener + ")";
        this.f9252a.setRequestListener(maxAdRequestListener);
    }

    public void setRevenueListener(MaxAdRevenueListener maxAdRevenueListener) {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        String str = "setRevenueListener(listener=" + maxAdRevenueListener + ")";
        this.f9252a.setRevenueListener(maxAdRevenueListener);
    }

    public void startAutoRefresh() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        this.f9252a.startAutoRefresh();
    }

    public void stopAutoRefresh() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        this.f9252a.stopAutoRefresh();
    }

    @Override // android.view.View
    public String toString() {
        MaxAdViewImpl maxAdViewImpl = this.f9252a;
        return maxAdViewImpl != null ? maxAdViewImpl.toString() : "MaxAdView";
    }
}
