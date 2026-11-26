package com.applovin.mediation.nativeAds;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class MaxNativeAdViewBinder {
    protected final int advertiserTextViewId;
    protected final int bodyTextViewId;
    protected final int callToActionButtonId;
    protected final int iconContentViewId;
    protected final int iconImageViewId;
    protected final int layoutResourceId;
    protected final View mainView;
    protected final int mediaContentFrameLayoutId;
    protected final int mediaContentViewGroupId;
    protected final int optionsContentFrameLayoutId;
    protected final int optionsContentViewGroupId;
    protected final int starRatingContentViewGroupId;
    protected final String templateType;
    protected final int titleTextViewId;

    public static class Builder {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final View f9291a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f9292b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f9293c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f9294d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f9295e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private int f9296f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private int f9297g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f9298h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private int f9299i;
        private int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private int f9300k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private int f9301l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        private int f9302m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        private String f9303n;

        public Builder(int i10) {
            this(i10, null);
        }

        private Builder(int i10, View view) {
            this.f9293c = -1;
            this.f9294d = -1;
            this.f9295e = -1;
            this.f9296f = -1;
            this.f9297g = -1;
            this.f9298h = -1;
            this.f9299i = -1;
            this.j = -1;
            this.f9300k = -1;
            this.f9301l = -1;
            this.f9302m = -1;
            this.f9292b = i10;
            this.f9291a = view;
        }

        public Builder(View view) {
            this(-1, view);
        }

        public MaxNativeAdViewBinder build() {
            return new MaxNativeAdViewBinder(this.f9291a, this.f9292b, this.f9293c, this.f9294d, this.f9295e, this.f9296f, this.f9297g, this.j, this.f9298h, this.f9299i, this.f9300k, this.f9301l, this.f9302m, this.f9303n);
        }

        public Builder setAdvertiserTextViewId(int i10) {
            this.f9294d = i10;
            return this;
        }

        public Builder setBodyTextViewId(int i10) {
            this.f9295e = i10;
            return this;
        }

        public Builder setCallToActionButtonId(int i10) {
            this.f9302m = i10;
            return this;
        }

        @Deprecated
        public Builder setIconContentViewId(int i10) {
            this.f9297g = i10;
            return this;
        }

        public Builder setIconImageViewId(int i10) {
            this.f9296f = i10;
            return this;
        }

        @Deprecated
        public Builder setMediaContentFrameLayoutId(int i10) {
            this.f9301l = i10;
            return this;
        }

        public Builder setMediaContentViewGroupId(int i10) {
            this.f9300k = i10;
            return this;
        }

        @Deprecated
        public Builder setOptionsContentFrameLayoutId(int i10) {
            this.f9299i = i10;
            return this;
        }

        public Builder setOptionsContentViewGroupId(int i10) {
            this.f9298h = i10;
            return this;
        }

        public Builder setStarRatingContentViewGroupId(int i10) {
            this.j = i10;
            return this;
        }

        public Builder setTemplateType(String str) {
            this.f9303n = str;
            return this;
        }

        public Builder setTitleTextViewId(int i10) {
            this.f9293c = i10;
            return this;
        }
    }

    private MaxNativeAdViewBinder(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17, int i18, int i19, int i20, int i21, String str) {
        this.mainView = view;
        this.layoutResourceId = i10;
        this.titleTextViewId = i11;
        this.advertiserTextViewId = i12;
        this.bodyTextViewId = i13;
        this.iconImageViewId = i14;
        this.iconContentViewId = i15;
        this.starRatingContentViewGroupId = i16;
        this.optionsContentViewGroupId = i17;
        this.optionsContentFrameLayoutId = i18;
        this.mediaContentViewGroupId = i19;
        this.mediaContentFrameLayoutId = i20;
        this.callToActionButtonId = i21;
        this.templateType = str;
    }
}
