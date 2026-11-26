package com.applovin.mediation.nativeAds;

import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import com.applovin.impl.mediation.nativeAds.MaxNativeAdImpl;
import com.applovin.mediation.MaxAdFormat;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MaxNativeAd extends MaxNativeAdImpl {
    private static final float MINIMUM_STARS_TO_RENDER = 3.0f;
    private final String advertiser;
    private final String body;
    private final String callToAction;
    private final MaxAdFormat format;
    private final MaxNativeAdImage icon;
    private final View iconView;
    private boolean isExpired;
    private final MaxNativeAdImage mainImage;
    private final float mediaContentAspectRatio;
    private final View mediaView;
    private MaxNativeAdView nativeAdView;
    private final View optionsView;
    private final Double starRating;
    private final String title;

    public static class Builder {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private MaxAdFormat f9262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f9263b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f9264c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f9265d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f9266e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private MaxNativeAdImage f9267f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private View f9268g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private View f9269h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private View f9270i;
        private MaxNativeAdImage j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private float f9271k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private Double f9272l;

        public MaxNativeAd build() {
            return new MaxNativeAd(this);
        }

        public Builder setAdFormat(MaxAdFormat maxAdFormat) {
            this.f9262a = maxAdFormat;
            return this;
        }

        public Builder setAdvertiser(String str) {
            this.f9264c = str;
            return this;
        }

        public Builder setBody(String str) {
            this.f9265d = str;
            return this;
        }

        public Builder setCallToAction(String str) {
            this.f9266e = str;
            return this;
        }

        public Builder setIcon(MaxNativeAdImage maxNativeAdImage) {
            this.f9267f = maxNativeAdImage;
            return this;
        }

        public Builder setIconView(View view) {
            this.f9268g = view;
            return this;
        }

        public Builder setMainImage(MaxNativeAdImage maxNativeAdImage) {
            this.j = maxNativeAdImage;
            return this;
        }

        public Builder setMediaContentAspectRatio(float f10) {
            this.f9271k = f10;
            return this;
        }

        public Builder setMediaView(View view) {
            this.f9270i = view;
            return this;
        }

        public Builder setOptionsView(View view) {
            this.f9269h = view;
            return this;
        }

        public Builder setStarRating(Double d10) {
            this.f9272l = d10;
            return this;
        }

        public Builder setTitle(String str) {
            this.f9263b = str;
            return this;
        }
    }

    public static class MaxNativeAdImage {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Drawable f9273a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Uri f9274b;

        public MaxNativeAdImage(Drawable drawable) {
            this.f9273a = drawable;
        }

        public MaxNativeAdImage(Uri uri) {
            this.f9274b = uri;
        }

        public Drawable getDrawable() {
            return this.f9273a;
        }

        public Uri getUri() {
            return this.f9274b;
        }
    }

    public MaxNativeAd(Builder builder) {
        this.format = builder.f9262a;
        this.title = builder.f9263b;
        this.advertiser = builder.f9264c;
        this.body = builder.f9265d;
        this.callToAction = builder.f9266e;
        this.icon = builder.f9267f;
        this.iconView = builder.f9268g;
        this.optionsView = builder.f9269h;
        this.mediaView = builder.f9270i;
        this.mainImage = builder.j;
        this.mediaContentAspectRatio = builder.f9271k;
        Double d10 = builder.f9272l;
        this.starRating = (d10 == null || d10.doubleValue() < 3.0d) ? null : d10;
    }

    public final String getAdvertiser() {
        return this.advertiser;
    }

    public final String getBody() {
        return this.body;
    }

    public final String getCallToAction() {
        return this.callToAction;
    }

    public final MaxAdFormat getFormat() {
        return this.format;
    }

    public final MaxNativeAdImage getIcon() {
        return this.icon;
    }

    public final View getIconView() {
        return this.iconView;
    }

    public final MaxNativeAdImage getMainImage() {
        return this.mainImage;
    }

    public final float getMediaContentAspectRatio() {
        return this.mediaContentAspectRatio;
    }

    public final View getMediaView() {
        return this.mediaView;
    }

    public final View getOptionsView() {
        return this.optionsView;
    }

    public final Double getStarRating() {
        return this.starRating;
    }

    public final String getTitle() {
        return this.title;
    }

    public boolean isContainerClickable() {
        return false;
    }

    public final boolean isExpired() {
        return this.isExpired;
    }

    public void performClick() {
        Button callToActionButton;
        MaxNativeAdView maxNativeAdView = this.nativeAdView;
        if (maxNativeAdView == null || (callToActionButton = maxNativeAdView.getCallToActionButton()) == null) {
            return;
        }
        callToActionButton.performClick();
    }

    public boolean prepareForInteraction(List<View> list, ViewGroup viewGroup) {
        return false;
    }

    @Deprecated
    public void prepareViewForInteraction(MaxNativeAdView maxNativeAdView) {
    }

    public void setExpired() {
        this.isExpired = true;
    }

    public void setNativeAdView(MaxNativeAdView maxNativeAdView) {
        this.nativeAdView = maxNativeAdView;
    }

    public boolean shouldPrepareViewForInteractionOnMainThread() {
        return true;
    }
}
