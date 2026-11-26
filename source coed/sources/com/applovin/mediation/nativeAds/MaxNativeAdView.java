package com.applovin.mediation.nativeAds;

import ah.p5;
import android.app.Activity;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.y;
import com.applovin.impl.f3;
import com.applovin.impl.mediation.ads.b;
import com.applovin.impl.mediation.debugger.ui.testmode.d;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.nativeAd.AppLovinStarRatingView;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.ImageViewUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.sdk.R;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MaxNativeAdView extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final View f9276a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final TextView f9277b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final TextView f9278c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final TextView f9279d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Button f9280e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ImageView f9281f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final FrameLayout f9282g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final ViewGroup f9283h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final FrameLayout f9284i;
    private final ViewGroup j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final ViewGroup f9285k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private final FrameLayout f9286l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private b f9287m;

    public class a implements ViewTreeObserver.OnPreDrawListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ WeakReference f9288a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ViewGroup f9289b;

        public a(WeakReference weakReference, ViewGroup viewGroup) {
            this.f9288a = weakReference;
            this.f9289b = viewGroup;
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            ViewTreeObserver viewTreeObserver = (ViewTreeObserver) this.f9288a.get();
            if (viewTreeObserver == null || !viewTreeObserver.isAlive()) {
                l.E0.Q();
                if (p.a()) {
                    l.E0.Q().k("MaxNativeAdView", "Failed to remove onPreDrawListener since the view tree observer is not alive.");
                }
            } else {
                viewTreeObserver.removeOnPreDrawListener(this);
            }
            this.f9288a.clear();
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f9289b.getLayoutParams();
            layoutParams.height = ((View) this.f9289b.getParent()).getWidth();
            this.f9289b.setLayoutParams(layoutParams);
            return true;
        }
    }

    public MaxNativeAdView(MaxNativeAd maxNativeAd, Activity activity) {
        this(maxNativeAd, (String) null, activity);
    }

    public MaxNativeAdView(MaxNativeAd maxNativeAd, MaxNativeAdViewBinder maxNativeAdViewBinder, Context context) {
        super(context);
        boolean z10 = maxNativeAdViewBinder.templateType != null;
        MaxAdFormat format = maxNativeAd != null ? maxNativeAd.getFormat() : MaxAdFormat.NATIVE;
        View view = maxNativeAdViewBinder.mainView;
        if (view != null) {
            this.f9276a = view;
        } else {
            this.f9276a = LayoutInflater.from(context).inflate(z10 ? a(maxNativeAdViewBinder.templateType, format) : maxNativeAdViewBinder.layoutResourceId, (ViewGroup) this, false);
        }
        addView(this.f9276a);
        this.f9277b = (TextView) findViewById(maxNativeAdViewBinder.titleTextViewId);
        this.f9278c = (TextView) findViewById(maxNativeAdViewBinder.advertiserTextViewId);
        this.f9279d = (TextView) findViewById(maxNativeAdViewBinder.bodyTextViewId);
        this.f9280e = (Button) findViewById(maxNativeAdViewBinder.callToActionButtonId);
        this.f9281f = (ImageView) findViewById(maxNativeAdViewBinder.iconImageViewId);
        this.f9282g = (FrameLayout) findViewById(maxNativeAdViewBinder.iconContentViewId);
        this.f9283h = (ViewGroup) findViewById(maxNativeAdViewBinder.optionsContentViewGroupId);
        this.f9284i = (FrameLayout) findViewById(maxNativeAdViewBinder.optionsContentFrameLayoutId);
        this.j = (ViewGroup) findViewById(maxNativeAdViewBinder.starRatingContentViewGroupId);
        this.f9285k = (ViewGroup) findViewById(maxNativeAdViewBinder.mediaContentViewGroupId);
        this.f9286l = (FrameLayout) findViewById(maxNativeAdViewBinder.mediaContentFrameLayoutId);
        if (maxNativeAd != null) {
            b(maxNativeAd);
        }
    }

    @Deprecated
    public MaxNativeAdView(MaxNativeAd maxNativeAd, String str, Activity activity) {
        this(maxNativeAd, str, activity.getApplicationContext());
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public MaxNativeAdView(MaxNativeAd maxNativeAd, String str, Context context) {
        MaxNativeAdViewBinder.Builder iconContentViewId = new MaxNativeAdViewBinder.Builder(-1).setTemplateType(str).setTitleTextViewId(R.id.applovin_native_title_text_view).setAdvertiserTextViewId(R.id.applovin_native_advertiser_text_view).setBodyTextViewId(R.id.applovin_native_body_text_view).setCallToActionButtonId(R.id.applovin_native_cta_button).setIconImageViewId(R.id.applovin_native_icon_image_view).setIconContentViewId(R.id.applovin_native_icon_view);
        int i10 = R.id.applovin_native_options_view;
        MaxNativeAdViewBinder.Builder starRatingContentViewGroupId = iconContentViewId.setOptionsContentViewGroupId(i10).setOptionsContentFrameLayoutId(i10).setStarRatingContentViewGroupId(R.id.applovin_native_star_rating_view);
        int i11 = R.id.applovin_native_media_content_view;
        this(maxNativeAd, starRatingContentViewGroupId.setMediaContentViewGroupId(i11).setMediaContentFrameLayoutId(i11).build(), context);
    }

    public MaxNativeAdView(MaxNativeAdViewBinder maxNativeAdViewBinder, Context context) {
        this((MaxNativeAd) null, maxNativeAdViewBinder, context);
    }

    private int a(String str, MaxAdFormat maxAdFormat) {
        if (maxAdFormat == MaxAdFormat.BANNER) {
            if ("vertical_banner_template".equals(str)) {
                return R.layout.max_native_ad_vertical_banner_view;
            }
            if ("media_banner_template".equals(str) || "no_body_banner_template".equals(str)) {
                return R.layout.max_native_ad_media_banner_view;
            }
            return "vertical_media_banner_template".equals(str) ? R.layout.max_native_ad_vertical_media_banner_view : R.layout.max_native_ad_banner_view;
        }
        if (maxAdFormat == MaxAdFormat.LEADER) {
            return "vertical_leader_template".equals(str) ? R.layout.max_native_ad_vertical_leader_view : R.layout.max_native_ad_leader_view;
        }
        if (maxAdFormat == MaxAdFormat.MREC) {
            return R.layout.max_native_ad_mrec_view;
        }
        if (maxAdFormat == MaxAdFormat.NATIVE) {
            throw new IllegalArgumentException(y.e("Attempting to render MAX native ad with invalid template: ", str));
        }
        throw new IllegalArgumentException("Unsupported ad format: " + maxAdFormat);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a() {
        setSelected(true);
    }

    private void a(MaxNativeAd maxNativeAd) {
        TextView textView = this.f9277b;
        if (textView != null) {
            textView.setText(maxNativeAd.getTitle());
        }
        TextView textView2 = this.f9279d;
        if (textView2 != null) {
            textView2.setText(maxNativeAd.getBody());
        }
        TextView textView3 = this.f9278c;
        if (textView3 != null) {
            textView3.setText(maxNativeAd.getAdvertiser());
        }
        Button button = this.f9280e;
        if (button != null) {
            button.setText(maxNativeAd.getCallToAction());
        }
        MaxNativeAd.MaxNativeAdImage icon = maxNativeAd.getIcon();
        ImageView imageView = this.f9281f;
        if (imageView != null) {
            if (icon == null) {
                imageView.setImageDrawable(null);
            } else if (icon.getDrawable() != null) {
                this.f9281f.setImageDrawable(icon.getDrawable());
            } else if (icon.getUri() != null) {
                ImageViewUtils.setAndDownscaleImageUri(this.f9281f, icon.getUri());
            } else {
                this.f9281f.setImageDrawable(null);
            }
        }
        View mediaView = maxNativeAd.getMediaView();
        ViewGroup viewGroup = this.f9285k;
        if (viewGroup != null) {
            viewGroup.removeAllViews();
            if (mediaView != null) {
                ViewParent parent = mediaView.getParent();
                if (parent != null) {
                    ((ViewGroup) parent).removeAllViews();
                }
                mediaView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                this.f9285k.addView(mediaView);
            }
        }
        View optionsView = maxNativeAd.getOptionsView();
        ViewGroup viewGroup2 = this.f9283h;
        if (viewGroup2 != null) {
            viewGroup2.removeAllViews();
            if (optionsView != null) {
                ViewParent parent2 = optionsView.getParent();
                if (parent2 != null) {
                    ((ViewGroup) parent2).removeAllViews();
                }
                optionsView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                this.f9283h.addView(optionsView);
                this.f9283h.bringToFront();
            }
        }
        ViewGroup viewGroup3 = this.j;
        if (viewGroup3 != null) {
            viewGroup3.removeAllViews();
            Double starRating = maxNativeAd.getStarRating();
            if (starRating != null) {
                AppLovinStarRatingView appLovinStarRatingView = new AppLovinStarRatingView(starRating, getContext());
                appLovinStarRatingView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                this.j.addView(appLovinStarRatingView);
            }
        }
    }

    private void b() {
        ViewGroup viewGroup = (ViewGroup) findViewById(R.id.applovin_native_inner_parent_layout);
        if (viewGroup == null) {
            return;
        }
        ViewTreeObserver viewTreeObserver = getViewTreeObserver();
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.addOnPreDrawListener(new a(new WeakReference(viewTreeObserver), viewGroup));
        }
    }

    private void b(MaxNativeAd maxNativeAd) {
        if (StringUtils.isValidString(maxNativeAd.getTitle())) {
            this.f9277b.setText(maxNativeAd.getTitle());
        } else {
            this.f9277b.setVisibility(8);
        }
        if (this.f9278c != null) {
            if (StringUtils.isValidString(maxNativeAd.getAdvertiser())) {
                this.f9278c.setText(maxNativeAd.getAdvertiser());
            } else {
                this.f9278c.setVisibility(8);
            }
        }
        if (this.f9279d != null) {
            if (StringUtils.isValidString(maxNativeAd.getBody())) {
                this.f9279d.setText(maxNativeAd.getBody());
            } else if (maxNativeAd.getFormat() == MaxAdFormat.NATIVE || maxNativeAd.getFormat() == MaxAdFormat.MREC) {
                this.f9279d.setVisibility(8);
            } else {
                this.f9279d.setVisibility(4);
            }
        }
        if (this.f9280e != null) {
            if (StringUtils.isValidString(maxNativeAd.getCallToAction())) {
                this.f9280e.setText(maxNativeAd.getCallToAction());
            } else if (maxNativeAd.getFormat() == MaxAdFormat.NATIVE || maxNativeAd.getFormat() == MaxAdFormat.MREC) {
                this.f9280e.setVisibility(8);
            } else {
                this.f9280e.setVisibility(4);
            }
        }
        MaxNativeAd.MaxNativeAdImage icon = maxNativeAd.getIcon();
        View iconView = maxNativeAd.getIconView();
        FrameLayout frameLayout = this.f9282g;
        if (frameLayout != null) {
            if (icon == null || this.f9281f == null) {
                if (iconView != null) {
                    iconView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                    this.f9282g.removeAllViews();
                    this.f9282g.addView(iconView);
                } else {
                    frameLayout.setVisibility(8);
                }
            } else if (icon.getDrawable() != null) {
                this.f9281f.setImageDrawable(icon.getDrawable());
            } else if (icon.getUri() == null || !StringUtils.isValidString(icon.getUri().toString())) {
                this.f9282g.setVisibility(8);
            } else {
                ImageViewUtils.setAndDownscaleImageUri(this.f9281f, icon.getUri());
            }
        }
        View optionsView = maxNativeAd.getOptionsView();
        FrameLayout frameLayout2 = this.f9284i;
        if (frameLayout2 != null && optionsView != null) {
            optionsView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            this.f9284i.addView(optionsView);
            this.f9284i.bringToFront();
        } else if (frameLayout2 != null) {
            frameLayout2.setVisibility(8);
        }
        View mediaView = maxNativeAd.getMediaView();
        if (this.f9286l != null) {
            if (mediaView != null) {
                mediaView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                this.f9286l.addView(mediaView);
            } else if (maxNativeAd.getFormat() == MaxAdFormat.LEADER) {
                this.f9286l.setVisibility(8);
            }
        }
        if (this.j != null) {
            Double starRating = maxNativeAd.getStarRating();
            if (starRating != null) {
                this.j.removeAllViews();
                AppLovinStarRatingView appLovinStarRatingView = new AppLovinStarRatingView(starRating, getContext());
                appLovinStarRatingView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
                this.j.addView(appLovinStarRatingView);
            } else {
                this.j.setVisibility(8);
            }
        }
        b();
        postDelayed(new p5(this, 7), 2000L);
    }

    public b getAdViewTracker() {
        return this.f9287m;
    }

    public TextView getAdvertiserTextView() {
        return this.f9278c;
    }

    public TextView getBodyTextView() {
        return this.f9279d;
    }

    public Button getCallToActionButton() {
        return this.f9280e;
    }

    public List<View> getClickableViews() {
        ArrayList arrayList = new ArrayList(5);
        TextView textView = this.f9277b;
        if (textView != null) {
            arrayList.add(textView);
        }
        TextView textView2 = this.f9278c;
        if (textView2 != null) {
            arrayList.add(textView2);
        }
        TextView textView3 = this.f9279d;
        if (textView3 != null) {
            arrayList.add(textView3);
        }
        Button button = this.f9280e;
        if (button != null) {
            arrayList.add(button);
        }
        ImageView imageView = this.f9281f;
        if (imageView != null) {
            arrayList.add(imageView);
        }
        return arrayList;
    }

    @Deprecated
    public FrameLayout getIconContentView() {
        return this.f9282g;
    }

    public ImageView getIconImageView() {
        return this.f9281f;
    }

    public View getMainView() {
        return this.f9276a;
    }

    @Deprecated
    public FrameLayout getMediaContentView() {
        return this.f9286l;
    }

    public ViewGroup getMediaContentViewGroup() {
        ViewGroup viewGroup = this.f9285k;
        return viewGroup != null ? viewGroup : this.f9286l;
    }

    @Deprecated
    public FrameLayout getOptionsContentView() {
        return this.f9284i;
    }

    public ViewGroup getOptionsContentViewGroup() {
        ViewGroup viewGroup = this.f9283h;
        return viewGroup != null ? viewGroup : this.f9284i;
    }

    public ViewGroup getStarRatingContentViewGroup() {
        return this.j;
    }

    public TextView getTitleTextView() {
        return this.f9277b;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        b bVar = this.f9287m;
        if (bVar != null) {
            bVar.c();
        }
        if (isHardwareAccelerated()) {
            return;
        }
        p.j("MaxNativeAdView", "Attached to non-hardware accelerated window: some native ad views require hardware accelerated Activities to render properly.");
    }

    public void recycle() {
        setOnClickListener(null);
        b bVar = this.f9287m;
        if (bVar != null) {
            bVar.a();
            this.f9287m = null;
        }
        View view = this.f9276a;
        if (view == null || view.getParent() == this) {
            return;
        }
        ViewGroup viewGroup = (ViewGroup) this.f9276a.getParent();
        if (viewGroup != null) {
            viewGroup.removeAllViews();
            removeView(viewGroup);
        }
        addView(this.f9276a);
    }

    public void render(f3 f3Var, com.applovin.impl.mediation.ads.a.InterfaceC0070a interfaceC0070a, l lVar) {
        recycle();
        if (!f3Var.y0().get() || !f3Var.x0().get()) {
            this.f9287m = new b(f3Var, this, interfaceC0070a, lVar);
        }
        MaxNativeAd nativeAd = f3Var.getNativeAd();
        if (f3Var.z0() && nativeAd.isContainerClickable()) {
            lVar.Q();
            if (p.a()) {
                lVar.Q().a("MaxNativeAdView", "Enabling container click");
            }
            setOnClickListener(new d(nativeAd, 1));
        }
        lVar.Q();
        if (p.a()) {
            lVar.Q().a("MaxNativeAdView", "Rendering custom ad view");
        }
        a(nativeAd);
    }
}
