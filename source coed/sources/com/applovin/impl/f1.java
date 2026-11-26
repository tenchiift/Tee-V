package com.applovin.impl;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Base64;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import com.applovin.creative.MaxCreativeDebuggerActivity;
import com.applovin.creative.MaxCreativeDebuggerDisplayedAdActivity;
import com.applovin.impl.sdk.utils.BundleUtils;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.mediation.MaxAdFormat;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import com.applovin.sdk.R;
import com.unity3d.ads.core.domain.AndroidInitializeBoldSDK;
import java.io.Serializable;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class f1 implements n1.a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static WeakReference f6547m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final AtomicBoolean f6548n = new AtomicBoolean();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6549a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f6550b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f6551c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final e1 f6553e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private n1 f6555g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private j7 f6556h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6557i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private long f6558k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f6559l;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Object f6552d = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private WeakReference f6554f = new WeakReference(null);

    public class a extends LinkedHashMap {
        public a(int i10) {
            super(i10);
        }

        @Override // java.util.LinkedHashMap
        public boolean removeEldestEntry(Map.Entry entry) {
            return size() > 10;
        }
    }

    public class b extends com.applovin.impl.b {
        public b() {
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
            if (activity instanceof MaxCreativeDebuggerActivity) {
                com.applovin.impl.sdk.p.g("AppLovinSdk", "Started Creative Debugger");
                if (!f1.this.h() || f1.f6547m.get() != activity) {
                    MaxCreativeDebuggerActivity maxCreativeDebuggerActivity = (MaxCreativeDebuggerActivity) activity;
                    WeakReference unused = f1.f6547m = new WeakReference(maxCreativeDebuggerActivity);
                    maxCreativeDebuggerActivity.a(f1.this.f6553e, f1.this.f6549a.e());
                }
                f1.f6548n.set(false);
            }
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            if (activity instanceof MaxCreativeDebuggerActivity) {
                com.applovin.impl.sdk.p.g("AppLovinSdk", "Creative Debugger destroyed");
                WeakReference unused = f1.f6547m = null;
            }
        }
    }

    public class c implements d.b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Object f6562a;

        public c(Object obj) {
            this.f6562a = obj;
        }

        @Override // com.applovin.impl.d.b
        public void a(MaxCreativeDebuggerDisplayedAdActivity maxCreativeDebuggerDisplayedAdActivity) {
            maxCreativeDebuggerDisplayedAdActivity.a(new r1(this.f6562a, f1.this.f6549a.J().b()), f1.this.f6549a);
            f1.f6548n.set(false);
        }
    }

    public f1(com.applovin.impl.sdk.l lVar) {
        this.f6549a = lVar;
        Context contextP = com.applovin.impl.sdk.l.p();
        this.f6550b = contextP;
        this.f6551c = new a(10);
        this.f6553e = new e1(contextP);
    }

    private Bundle a(Object obj) {
        this.f6549a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6549a.Q().a("CreativeDebuggerService", "Retrieving Ad Review info for ad: " + obj);
        }
        String strA = q7.a(obj);
        Bundle bundleA = this.f6549a.k().a(strA);
        this.f6549a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Serve id: ", strA, this.f6549a.Q(), "CreativeDebuggerService");
        }
        this.f6549a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6549a.Q().a("CreativeDebuggerService", "Public data: " + bundleA);
        }
        if (bundleA == null) {
            return null;
        }
        for (String str : bundleA.keySet()) {
            Object obj2 = bundleA.get(str);
            bundleA.remove(str);
            BundleUtils.put(StringUtils.toHumanReadableString(str), obj2, bundleA);
        }
        return bundleA;
    }

    private View a(final FrameLayout frameLayout, Activity activity) {
        View view;
        int iDpToPx = AppLovinSdkUtils.dpToPx(activity, 40);
        int i10 = iDpToPx / 10;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iDpToPx, iDpToPx, 8388629);
        layoutParams.setMargins(i10, i10, i10, i10);
        try {
            ImageButton imageButton = new ImageButton(activity);
            imageButton.setImageDrawable(activity.getResources().getDrawable(R.drawable.applovin_ic_white_small));
            imageButton.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageButton.setPadding(i10, i10, i10, i10 * 2);
            view = imageButton;
        } catch (Throwable unused) {
            Button button = new Button(activity);
            button.setText("ⓘ");
            button.setTextColor(-1);
            button.setAllCaps(false);
            button.setTextSize(2, 20.0f);
            button.setPadding(0, 0, 0, 0);
            view = button;
        }
        view.setLayoutParams(layoutParams);
        view.setBackground(f());
        if (this.j) {
            view.setOnTouchListener(new View.OnTouchListener() { // from class: com.applovin.impl.d9
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view2, MotionEvent motionEvent) {
                    return this.f6481a.a(frameLayout, view2, motionEvent);
                }
            });
        } else {
            view.setOnClickListener(new e9(this, 0));
        }
        view.setElevation(AppLovinSdkUtils.dpToPx(activity, 5));
        return view;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view) {
        n();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view, FrameLayout frameLayout) {
        if (view.getParent() != null || this.f6554f.get() == null) {
            return;
        }
        frameLayout.addView(view);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(View view, FrameLayout frameLayout, ViewTreeObserver viewTreeObserver, ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener) {
        if (this.f6558k <= 0 || !this.j) {
            b(view, frameLayout);
        } else {
            view.setVisibility(4);
        }
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnGlobalLayoutListener(onGlobalLayoutListener);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(FrameLayout frameLayout, View view, MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.f6558k = SystemClock.elapsedRealtime();
            AppLovinSdkUtils.runOnUiThreadDelayed(new na(this, 2), TimeUnit.SECONDS.toMillis(10L));
            return true;
        }
        if (motionEvent.getAction() != 1 && motionEvent.getAction() != 3) {
            return true;
        }
        if (view.getVisibility() != 0) {
            b(view, frameLayout);
            return true;
        }
        this.f6558k = 0L;
        n();
        return true;
    }

    private String b(Object obj) {
        String strT;
        if (obj instanceof com.applovin.impl.sdk.ad.b) {
            strT = ((com.applovin.impl.sdk.ad.b) obj).getMediationServeId();
        } else {
            strT = obj instanceof a3 ? ((a3) obj).T() : null;
        }
        return StringUtils.isValidString(strT) ? strT : UUID.randomUUID().toString();
    }

    private void b(View view, FrameLayout frameLayout) {
        if (this.j) {
            view.setOnTouchListener(null);
            this.f6558k = 0L;
        }
        frameLayout.removeView(view);
        this.f6554f = new WeakReference(null);
    }

    private boolean c(Object obj) {
        MaxAdFormat format;
        if (obj instanceof com.applovin.impl.sdk.ad.b) {
            format = ((com.applovin.impl.sdk.ad.b) obj).getAdZone().d();
        } else {
            format = obj instanceof a3 ? ((a3) obj).getFormat() : null;
        }
        return format != null && format.isFullscreenAd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [android.view.ViewTreeObserver$OnGlobalLayoutListener, com.applovin.impl.b9] */
    public void e() {
        if (g() && this.f6554f.get() == null && !h()) {
            Activity activityB = this.f6549a.e().b();
            if (activityB == null) {
                this.f6549a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6549a.Q().b("AppLovinSdk", "Failed to display Creative Debugger button");
                }
            } else {
                View viewFindViewById = activityB.findViewById(android.R.id.content);
                if (viewFindViewById instanceof FrameLayout) {
                    final FrameLayout frameLayout = (FrameLayout) viewFindViewById;
                    final View viewA = a(frameLayout, activityB);
                    frameLayout.addView(viewA);
                    AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
                    alphaAnimation.setDuration(150L);
                    viewA.startAnimation(alphaAnimation);
                    final ViewTreeObserver viewTreeObserver = viewFindViewById.getViewTreeObserver();
                    final ?? r10 = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.applovin.impl.b9
                        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                        public final void onGlobalLayout() {
                            this.f6307a.a(viewA, frameLayout);
                        }
                    };
                    viewTreeObserver.addOnGlobalLayoutListener(r10);
                    AppLovinSdkUtils.runOnUiThreadDelayed(new Runnable() { // from class: com.applovin.impl.c9
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f6378a.a(viewA, frameLayout, viewTreeObserver, r10);
                        }
                    }, TimeUnit.SECONDS.toMillis(5L));
                    this.f6554f = new WeakReference(viewA);
                }
            }
        }
    }

    private void e(Object obj) {
        com.applovin.impl.sdk.p.g("AppLovinSdk", "Starting Creative Debugger for current fullscreen ad...");
        d.a(this.f6550b, MaxCreativeDebuggerDisplayedAdActivity.class, this.f6549a.e(), new c(obj));
    }

    private Drawable f() {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(Color.rgb(5, 131, 170));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setShape(1);
        gradientDrawable2.setColor(Color.rgb(2, 98, 127));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, gradientDrawable2);
        stateListDrawable.addState(new int[0], gradientDrawable);
        return stateListDrawable;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean h() {
        WeakReference weakReference = f6547m;
        return (weakReference == null || weakReference.get() == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void i() {
        long seconds = TimeUnit.MILLISECONDS.toSeconds(SystemClock.elapsedRealtime() - this.f6558k);
        if (this.f6558k == 0 || seconds < 10) {
            return;
        }
        this.f6549a.E().a(f2.f6571d, "showingMediationDebuggerFromHoldingCreativeDebuggerButton");
        this.f6549a.Y0();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void j() {
        this.f6557i = 0;
    }

    private void m() {
        this.f6549a.e().a(new b());
    }

    public String a(r1 r1Var) {
        x2 x2Var = new x2();
        x2Var.b("Ad Info:\n");
        a3 a3VarE = r1Var.e();
        com.applovin.impl.sdk.ad.b bVarC = r1Var.c();
        if (a3VarE != null) {
            x2Var.a(a3VarE);
        } else if (bVarC != null) {
            x2Var.a(AndroidInitializeBoldSDK.MSG_NETWORK, "APPLOVIN").a(bVarC).b(bVarC);
        }
        x2Var.a(this.f6549a);
        x2Var.a("Epoch Timestamp (ms)", Long.valueOf(r1Var.b()));
        x2 x2Var2 = new x2();
        Map mapG = this.f6549a.B().G();
        x2Var2.a("Platform", "fireos".equals(mapG.get("platform")) ? "Fire OS" : "Android").a("OS Version", Build.VERSION.RELEASE).a("Device", Build.BRAND + " " + Build.MODEL + " (" + Build.DEVICE + ")").a("App Package Name", this.f6550b.getPackageName()).a("App Version", mapG.get("app_version")).a("App Version Code", mapG.get("app_version_code")).a("User ID", this.f6549a.y0().e() != null ? this.f6549a.y0().e() : "None");
        x2Var.a("\nApp Info:").a(x2Var2.toString());
        x2 x2Var3 = new x2();
        x2Var3.a("AppLovin SDK Version", AppLovinSdk.VERSION).a("Plugin Version", this.f6549a.a(z4.R3)).a("AppLovin Random Token", this.f6549a.j0()).a("Ad Review Version", j.b()).a(a(r1Var.a())).a("MD", this.f6549a.a(z4.f9152t));
        x2Var.a("\nDebug Info:\n").a(w4.b(x2Var3.toString(), q7.a(this.f6549a), w4.a.V2, this.f6549a));
        return x2Var.toString();
    }

    @Override // com.applovin.impl.n1.a
    public void a() {
        int i10 = this.f6557i;
        if (i10 % 2 == 1) {
            this.f6557i = i10 + 1;
        }
        if (this.f6557i / 2 == 2) {
            AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.adview.r(this, 2));
            this.f6557i = 0;
            this.f6556h.a();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r9v10, types: [java.io.Serializable, java.lang.Object[]] */
    public void a(r1 r1Var, Context context, boolean z10) {
        String strA = a(r1Var);
        x2 x2Var = new x2();
        if (z10) {
            x2Var.b("Please describe the issue you had with this ad:\n\n\n\n");
        }
        x2Var.b(strA);
        String strB = b(r1Var);
        if (strB != null) {
            x2Var.a("\nBid Response:\n");
            x2Var.a(strB);
        }
        String str = r1Var.c() != null ? "AppLovin Ad Report" : "MAX Ad Report";
        Intent intentCreateChooser = Intent.createChooser(new Intent("android.intent.action.SEND").setType(com.huawei.openalliance.ad.ppskit.net.http.c.f17101l).putExtra("android.intent.extra.SUBJECT", str).putExtra("android.intent.extra.TEXT", x2Var.toString()).setPackage(null), "Share Ad Report");
        if (!z10) {
            context.startActivity(intentCreateChooser);
            return;
        }
        try {
            Intent intent = new Intent("android.intent.action.SENDTO", Uri.parse("mailto:")).putExtra("android.intent.extra.SUBJECT", str).putExtra("android.intent.extra.TEXT", x2Var.toString()).setPackage("com.google.android.gm");
            String str2 = this.f6549a.p0().getExtraParameters().get("creative_debugger_email_recipients");
            if (StringUtils.isValidString(str2)) {
                intent.putExtra("android.intent.extra.EMAIL", (Serializable) CollectionUtils.explode(str2).toArray());
            }
            context.startActivity(intent);
        } catch (ActivityNotFoundException unused) {
            context.startActivity(intentCreateChooser);
        }
    }

    public String b(r1 r1Var) {
        com.applovin.impl.sdk.ad.b bVarC = r1Var.c();
        a3 a3VarE = r1Var.e();
        if (bVarC == null) {
            if (a3VarE != null) {
                return a3VarE.E();
            }
            return null;
        }
        return "json_v3!" + Base64.encodeToString(bVarC.getOriginalFullResponse().toString().getBytes(), 2);
    }

    @Override // com.applovin.impl.n1.a
    public void b() {
        if (this.f6557i == 0) {
            this.f6556h = j7.a(TimeUnit.SECONDS.toMillis(3L), this.f6549a, new ec(this, 2));
        }
        int i10 = this.f6557i;
        if (i10 % 2 == 0) {
            this.f6557i = i10 + 1;
        }
    }

    public void d(Object obj) {
        if (g() && obj != null) {
            if (!y3.a(obj) || c(obj)) {
                String strB = b(obj);
                synchronized (this.f6552d) {
                    try {
                        r1 r1Var = (r1) this.f6551c.get(strB);
                        if (r1Var != null) {
                            r1Var.a(obj);
                        } else {
                            this.f6551c.put(strB, new r1(obj, System.currentTimeMillis()));
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            }
        }
    }

    public boolean g() {
        return ((Boolean) this.f6549a.a(z4.f9110o1)).booleanValue() && this.f6549a.p0().isCreativeDebuggerEnabled();
    }

    public void k() {
        n1 n1Var = this.f6555g;
        if (n1Var != null) {
            n1Var.b();
        }
    }

    public void l() {
        if (g()) {
            this.j = ((Boolean) this.f6549a.a(z4.f9119p1)).booleanValue();
            if (this.f6555g == null) {
                this.f6555g = new n1(this.f6549a, this);
            }
            this.f6555g.a();
        }
    }

    public void n() {
        ArrayList arrayList;
        if (h() || !f6548n.compareAndSet(false, true)) {
            com.applovin.impl.sdk.p.h("AppLovinSdk", "Creative Debugger is already showing");
            return;
        }
        Object objA = this.f6549a.J().a();
        if (objA != null) {
            e(objA);
            return;
        }
        synchronized (this.f6552d) {
            arrayList = new ArrayList(this.f6551c.values());
        }
        Collections.reverse(arrayList);
        this.f6553e.a(arrayList, this.f6549a);
        if (!this.f6559l) {
            m();
            this.f6559l = true;
        }
        com.applovin.impl.sdk.p.g("AppLovinSdk", "Starting Creative Debugger...");
        d.a(this.f6550b, MaxCreativeDebuggerActivity.class);
    }
}
