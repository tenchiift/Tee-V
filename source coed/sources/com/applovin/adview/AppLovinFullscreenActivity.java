package com.applovin.adview;

import android.R;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Insets;
import android.os.Bundle;
import android.os.Process;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowInsets;
import android.webkit.WebView;
import android.window.OnBackInvokedCallback;
import androidx.mediarouter.media.t;
import com.applovin.impl.adview.activity.AppRestartDuringAdDetectionService;
import com.applovin.impl.adview.activity.FullscreenAdService;
import com.applovin.impl.b5;
import com.applovin.impl.d;
import com.applovin.impl.e;
import com.applovin.impl.f2;
import com.applovin.impl.g;
import com.applovin.impl.g8;
import com.applovin.impl.h2;
import com.applovin.impl.i0;
import com.applovin.impl.o1;
import com.applovin.impl.p0;
import com.applovin.impl.p2;
import com.applovin.impl.q7;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.y1;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinSdk;
import com.applovin.sdk.AppLovinSdkUtils;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.WeakHashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class AppLovinFullscreenActivity extends Activity implements o1 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final Set f5993n = Collections.newSetFromMap(new WeakHashMap());

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final Object f5994o = new Object();

    @SuppressLint({"StaticFieldLeak"})
    public static p2 parentInterstitialWrapper;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private l f5995a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private y1 f5996b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final AtomicBoolean f5997c = new AtomicBoolean(true);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f5998d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private com.applovin.impl.adview.activity.a f5999e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private c f6000f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private i0 f6001g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private long f6002h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f6003i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f6004k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f6005l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f6006m;

    public class a implements View.OnApplyWindowInsetsListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Boolean f6007a;

        public a(Boolean bool) {
            this.f6007a = bool;
        }

        @Override // android.view.View.OnApplyWindowInsetsListener
        public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
            if (this.f6007a.booleanValue()) {
                AppLovinFullscreenActivity.this.a(windowInsets);
            }
            if (!AppLovinFullscreenActivity.this.f6006m) {
                Insets insets = windowInsets.getInsets(((Integer) AppLovinFullscreenActivity.this.f5995a.a(z4.f9196y2)).intValue());
                view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
                return windowInsets;
            }
            int iIntValue = ((Integer) AppLovinFullscreenActivity.this.f5995a.a(z4.f9196y2)).intValue();
            Insets insets2 = windowInsets.getInsets(AppLovinFullscreenActivity.this.f6005l ? iIntValue & (~WindowInsets.Type.displayCutout()) : iIntValue | WindowInsets.Type.displayCutout());
            view.setPadding(insets2.left, insets2.top, insets2.right, insets2.bottom);
            return windowInsets;
        }
    }

    public class b implements y1.g {
        public b() {
        }

        @Override // com.applovin.impl.y1.g
        public void a(y1 y1Var) {
            AppLovinFullscreenActivity.this.f5996b = y1Var;
            y1Var.w();
        }

        @Override // com.applovin.impl.y1.g
        public void a(String str, Throwable th2) {
            com.applovin.impl.sdk.ad.b bVarF = AppLovinFullscreenActivity.parentInterstitialWrapper.f();
            p2.a(bVarF, AppLovinFullscreenActivity.parentInterstitialWrapper.c(), str, th2, AppLovinFullscreenActivity.this);
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "createAppLovinFullscreenActivity");
            CollectionUtils.putStringIfValid("error_message", str, mapHashMap);
            CollectionUtils.putStringIfValid("top_main_method", th2.toString(), mapHashMap);
            AppLovinFullscreenActivity.this.f5995a.g().a(f2.G, bVarF, mapHashMap);
        }
    }

    public static class c implements OnBackInvokedCallback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Runnable f6010a;

        public c(Runnable runnable) {
            this.f6010a = runnable;
        }

        @Override // android.window.OnBackInvokedCallback
        public void onBackInvoked() {
            this.f6010a.run();
        }
    }

    private String a(l lVar) {
        Integer num = (Integer) lVar.a(z4.f9028e7);
        if (num.intValue() < 0) {
            return null;
        }
        StackTraceElement[] stackTrace = new Throwable().getStackTrace();
        if (stackTrace.length <= num.intValue()) {
            return null;
        }
        return stackTrace[num.intValue()].toString();
    }

    private void a() {
        p2 p2Var;
        l lVar = this.f5995a;
        if (lVar == null || !((Boolean) lVar.a(z4.B2)).booleanValue() || (p2Var = parentInterstitialWrapper) == null || p2Var.f() == null) {
            return;
        }
        com.applovin.impl.sdk.ad.b bVarF = parentInterstitialWrapper.f();
        List listK = bVarF.k();
        if (CollectionUtils.isEmpty(listK)) {
            return;
        }
        e eVar = (e) listK.get(0);
        JSONObject jSONObject = new JSONObject();
        JsonUtils.putStringIfValid(jSONObject, "app_killed_postback_url", eVar.c());
        JsonUtils.putStringIfValid(jSONObject, "app_killed_postback_backup_url", eVar.a());
        this.f5995a.r0().b(b5.P, jSONObject.toString());
        this.f5995a.r0().b(b5.N, Long.valueOf(System.currentTimeMillis()));
        this.f5995a.r0().b(b5.Q, CollectionUtils.toJsonString(h2.a((AppLovinAdImpl) bVarF), JsonUtils.EMPTY_JSON));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(WindowInsets windowInsets) {
        p0.a aVarA = p0.a(windowInsets, this.f5995a);
        p0.a aVarC = p0.c(windowInsets, this.f5995a);
        p0.a aVarB = p0.b(windowInsets, this.f5995a);
        String strB = q7.b(this);
        p0.a(aVarA, strB);
        p0.c(aVarC, strB);
        p0.b(aVarB, strB);
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.a(aVarA, aVarC, aVarB);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(p2 p2Var) {
        boolean zY = this.f5996b.y();
        boolean zI = (p2Var == null || !zY) ? false : p2Var.i();
        if (!zI) {
            this.f5996b.d(false);
        }
        a(this.f5996b, zY, zI);
    }

    private void a(y1 y1Var, boolean z10, boolean z11) {
        y1Var.a("activity_destroyed_by_app_relaunch");
        if (this.f5995a != null) {
            HashMap<String, String> mapHashMap = CollectionUtils.hashMap("source", "onDestroyAppLovinFullScreenActivity");
            p2 p2Var = parentInterstitialWrapper;
            com.applovin.impl.sdk.ad.b bVarF = p2Var != null ? p2Var.f() : null;
            mapHashMap.putAll(h2.a((AppLovinAdImpl) bVarF));
            JSONObject jSONObject = new JSONObject();
            JsonUtils.putBoolean(jSONObject, "reshow_attempted", z10);
            JsonUtils.putBoolean(jSONObject, "reshow_success", z11);
            if (bVarF != null) {
                JsonUtils.putInt(jSONObject, "reshow_count", bVarF.T());
                JsonUtils.putInt(jSONObject, "reshow_count_from_render_process_gone", bVarF.U());
            }
            mapHashMap.put("details", jSONObject.toString());
            this.f5995a.E().d(f2.K0, mapHashMap);
        }
        y1Var.r();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(Long l10) {
        this.f6002h = l10.longValue() + this.f6002h;
        this.f5995a.r0().b(b5.O, Long.valueOf(this.f6002h));
    }

    private void b() {
        l lVar = this.f5995a;
        if (lVar == null || !((Boolean) lVar.a(z4.C2)).booleanValue()) {
            return;
        }
        Long l10 = (Long) this.f5995a.a(z4.D2);
        this.f6001g = i0.a(l10.longValue(), true, this.f5995a, new com.applovin.adview.a(0, this, l10));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.q();
        }
        if (q7.g(getApplicationContext())) {
            super.onBackPressed();
        }
    }

    public void configureSystemUiBars(boolean z10, boolean z11, boolean z12, boolean z13) {
        this.f6006m = z10 || z11 || z12;
        if (!p0.b() || !this.f6006m) {
            getWindow().setFlags(1024, 1024);
            d.c(this);
            return;
        }
        this.f6003i = z10;
        this.j = z11;
        this.f6004k = z12;
        this.f6005l = z13;
        if (z12) {
            this.f6003i = false;
            this.j = false;
        }
        getWindow().getAttributes().layoutInDisplayCutoutMode = 1;
        if (this.f6003i) {
            d.b((Activity) this);
        } else {
            d.f(this);
        }
        if (this.j) {
            d.a((Activity) this);
        } else {
            d.e(this);
        }
    }

    @Override // com.applovin.impl.o1
    public void dismiss(String str) {
        if (p0.h() && this.f6000f != null) {
            getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(this.f6000f);
            this.f6000f = null;
        }
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.a(str);
        } else {
            finishFromSdk();
        }
    }

    @Override // android.app.Activity
    public void finish() {
        l lVar = this.f5995a;
        if (lVar != null && !this.f5998d) {
            if (((Boolean) lVar.a(z4.f9010c7)).booleanValue()) {
                p2 p2Var = parentInterstitialWrapper;
                Map mapA = h2.a((AppLovinAdImpl) (p2Var != null ? p2Var.f() : null));
                CollectionUtils.putStringIfValid("details", a(lVar), mapA);
                lVar.E().d(f2.N0, mapA);
            }
            if (((Boolean) lVar.a(z4.f9019d7)).booleanValue()) {
                return;
            }
        }
        super.finish();
    }

    public void finishFromSdk() {
        this.f5998d = true;
        finish();
    }

    public boolean isAllowingAdRenderingWithinDisplayCutout() {
        return this.f6005l;
    }

    public boolean isHidingNavigationBar() {
        return this.j;
    }

    public boolean isHidingStatusBar() {
        return this.f6003i;
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        c();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.a(configuration);
        }
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null && parentInterstitialWrapper == null) {
            p.j("AppLovinFullscreenActivity", "Dismissing ad. Activity was destroyed while in background.");
            dismiss("activity_destroyed_while_in_background");
            return;
        }
        try {
            requestWindowFeature(1);
        } catch (Throwable th2) {
            p.c("AppLovinFullscreenActivity", "Failed to request window feature", th2);
        }
        getWindow().addFlags(16777216);
        getWindow().addFlags(128);
        View viewFindViewById = findViewById(R.id.content);
        viewFindViewById.setBackgroundColor(-16777216);
        if (TextUtils.isEmpty(getIntent().getStringExtra("com.applovin.interstitial.sdk_key"))) {
            p2 p2Var = parentInterstitialWrapper;
            if (p2Var != null && p2Var.f() != null) {
                p2.a(parentInterstitialWrapper.f(), parentInterstitialWrapper.c(), "Empty SDK key", (Throwable) null, this);
            }
            finishFromSdk();
            return;
        }
        this.f5995a = AppLovinSdk.getInstance(this).a();
        p2 p2Var2 = parentInterstitialWrapper;
        com.applovin.impl.sdk.ad.b bVarF = p2Var2 != null ? p2Var2.f() : null;
        Boolean bool = (Boolean) this.f5995a.a(z4.J4);
        if (bVarF != null) {
            this.f6003i = bVarF.U0();
            this.j = bVarF.S0();
            this.f6004k = bVarF.T0();
            this.f6005l = bVarF.H0();
            this.f6006m = bVarF.L0();
        }
        if (p0.b() && (bool.booleanValue() || this.f6006m)) {
            getWindow().setDecorFitsSystemWindows(false);
            viewFindViewById.setOnApplyWindowInsetsListener(new a(bool));
            configureSystemUiBars(this.f6003i, this.j, this.f6004k, this.f6005l);
        } else {
            viewFindViewById.setFitsSystemWindows(true);
            if (p0.b()) {
                g8.a(viewFindViewById, this.f5995a);
            }
            configureSystemUiBars(this.f6003i, this.j, this.f6004k, this.f6005l);
        }
        if (bVarF != null) {
            g.a(bVarF, this, this.f5995a);
        }
        if (p0.h() && ((Boolean) this.f5995a.a(z4.f9098m6)).booleanValue()) {
            this.f6000f = new c(new androidx.core.view.insets.b(this, 1));
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, this.f6000f);
        }
        a();
        b();
        Integer num = (Integer) this.f5995a.a(z4.L6);
        if (num.intValue() > 0) {
            synchronized (f5994o) {
                Set set = f5993n;
                set.add(this);
                q7.a("AppLovinFullscreenActivity", set.size(), num.intValue(), this.f5995a.E());
            }
        }
        p2 p2Var3 = parentInterstitialWrapper;
        if (p2Var3 != null) {
            y1.a(p2Var3.f(), parentInterstitialWrapper.b(), parentInterstitialWrapper.c(), parentInterstitialWrapper.d(), parentInterstitialWrapper.h(), this.f5995a, this, new b());
            return;
        }
        Intent intent = new Intent(this, (Class<?>) FullscreenAdService.class);
        com.applovin.impl.adview.activity.a aVar = new com.applovin.impl.adview.activity.a(this, this.f5995a);
        this.f5999e = aVar;
        bindService(intent, aVar, 1);
        if (p0.f()) {
            String str = this.f5995a.p0().getExtraParameters().get("disable_set_data_dir_suffix");
            if (StringUtils.isValidString(str) && Boolean.parseBoolean(str)) {
                return;
            }
            try {
                WebView.setDataDirectorySuffix(String.valueOf(Process.myPid()));
            } catch (Throwable unused) {
            }
        }
    }

    @Override // android.app.Activity
    public void onDestroy() {
        l lVar = this.f5995a;
        if (lVar != null) {
            if (((Boolean) lVar.a(z4.B2)).booleanValue()) {
                this.f5995a.r0().b(b5.N);
                this.f5995a.r0().b(b5.P);
                this.f5995a.r0().b(b5.Q);
            }
            if (((Boolean) this.f5995a.a(z4.U6)).booleanValue()) {
                stopService(new Intent(this, (Class<?>) AppRestartDuringAdDetectionService.class));
            }
        }
        if (this.f6001g != null) {
            this.f5995a.r0().b(b5.O);
            this.f6001g.a();
            this.f6001g = null;
        }
        com.applovin.impl.adview.activity.a aVar = this.f5999e;
        if (aVar != null) {
            try {
                unbindService(aVar);
            } catch (Throwable unused) {
            }
        }
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            if (y1Var.g()) {
                this.f5996b.r();
            } else {
                long jA = this.f5996b.a();
                if (jA >= 0) {
                    if (jA == 0) {
                        this.f5996b.d(true);
                    }
                    AppLovinSdkUtils.runOnUiThreadDelayed(new t(1, this, parentInterstitialWrapper), jA);
                } else {
                    a(this.f5996b, false, false);
                }
            }
        }
        parentInterstitialWrapper = null;
        super.onDestroy();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i10, KeyEvent keyEvent) {
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.a(i10, keyEvent);
        }
        return super.onKeyDown(i10, keyEvent);
    }

    @Override // android.app.Activity
    public void onPause() {
        super.onPause();
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.s();
        }
    }

    @Override // android.app.Activity
    public void onResume() {
        y1 y1Var;
        try {
            super.onResume();
            if (this.f5997c.get() || (y1Var = this.f5996b) == null) {
                return;
            }
            y1Var.t();
        } catch (IllegalArgumentException e10) {
            this.f5995a.Q();
            if (p.a()) {
                this.f5995a.Q().a("AppLovinFullscreenActivity", "Error was encountered in onResume().", e10);
            }
            this.f5995a.E().a("AppLovinFullscreenActivity", "onResume", e10);
            dismiss("activity_on_resume_error");
        }
    }

    @Override // android.app.Activity
    public void onStop() {
        super.onStop();
        y1 y1Var = this.f5996b;
        if (y1Var != null) {
            y1Var.u();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z10) {
        l lVar = this.f5995a;
        if (lVar != null && ((Boolean) lVar.a(z4.U6)).booleanValue()) {
            if (z10) {
                stopService(new Intent(this, (Class<?>) AppRestartDuringAdDetectionService.class));
            } else {
                getApplicationContext().startService(new Intent(getApplicationContext(), (Class<?>) AppRestartDuringAdDetectionService.class));
            }
        }
        if (this.f5996b != null) {
            if (!this.f5997c.getAndSet(false)) {
                this.f5996b.b(z10);
            }
            if (z10) {
                configureSystemUiBars(this.f6003i, this.j, this.f6004k, this.f6005l);
            }
        }
        super.onWindowFocusChanged(z10);
    }

    public void setPresenter(y1 y1Var) {
        this.f5996b = y1Var;
    }
}
