package com.huawei.openalliance.ad.inter;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Process;
import android.util.Log;
import androidx.appcompat.app.q;
import androidx.appcompat.widget.x;
import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.annotation.AllApi;
import com.huawei.hms.ads.consent.inter.Consent;
import com.huawei.hms.ads.da;
import com.huawei.hms.ads.ec;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jd;
import com.huawei.openalliance.ad.inter.listeners.AppDownloadListener;
import com.huawei.openalliance.ad.inter.listeners.ExtensionActionListener;
import com.huawei.openalliance.ad.inter.listeners.IAppDownloadManager;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.media.IMultiMediaPlayingManager;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.utils.ag;
import com.huawei.openalliance.ad.utils.aq;
import com.huawei.openalliance.ad.utils.au;
import com.huawei.openalliance.ad.utils.av;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.r;
import com.huawei.openalliance.ad.utils.w;
import com.unity3d.services.core.fid.Constants;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class HiAd implements IHiAd {
    private static final byte[] B = new byte[0];
    private static final String I = "hw_sc.build.os.enable";
    private static final String V = "HiAd";
    private static HiAd Z;
    private Context C;
    private IMultiMediaPlayingManager D;
    private AppDownloadListener L;
    private ec S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private IAppDownloadManager f13416a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ExtensionActionListener f13417b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Integer f13419d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f13420e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Boolean f13421f;
    private Map<BroadcastReceiver, IntentFilter> F = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f13418c = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private BroadcastReceiver f13422g = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.inter.HiAd.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent != null) {
                try {
                    if (intent.getExtras() == null) {
                        return;
                    }
                    if (!intent.getExtras().getBoolean("connected")) {
                        HiAd.this.f13420e = false;
                    } else {
                        HiAd.this.f13420e = true;
                        jd.Code();
                    }
                } catch (Throwable th2) {
                    x.g("onReceive error:", HiAd.V, th2);
                }
            }
        }
    };

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private BroadcastReceiver f13423h = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.inter.HiAd.10
        @Override // android.content.BroadcastReceiver
        public void onReceive(final Context context, final Intent intent) {
            if (intent == null) {
                return;
            }
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.10.1
                @Override // java.lang.Runnable
                public void run() {
                    String action = intent.getAction();
                    for (Map.Entry entry : HiAd.this.F.entrySet()) {
                        BroadcastReceiver broadcastReceiver = (BroadcastReceiver) entry.getKey();
                        IntentFilter intentFilter = (IntentFilter) entry.getValue();
                        if (intentFilter != null && intentFilter.matchAction(action)) {
                            broadcastReceiver.onReceive(context, intent);
                        }
                    }
                }
            });
        }
    };
    RequestOptions Code = new RequestOptions.Builder().build();

    public static class a implements RemoteCallResultCallback<String> {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
        public void onRemoteCallResult(String str, CallResult<String> callResult) {
            if (callResult.getCode() == 200) {
                ex.Code(HiAd.V, "success: set install permission in hms, %s", str);
            } else {
                ex.I(HiAd.V, "error: set install permission in hms, %s", str);
            }
        }
    }

    public static class b implements Runnable {
        private final AppDownloadListener Code;

        public b(AppDownloadListener appDownloadListener) {
            this.Code = appDownloadListener;
        }

        @Override // java.lang.Runnable
        public void run() {
            com.huawei.openalliance.ad.download.a.Code().Code(this.Code);
        }
    }

    private HiAd(Context context) {
        this.C = context.getApplicationContext();
        L();
        a();
        this.S = ec.Code(this.C);
        b();
        av.Code(this.C);
        C();
        if (isEnableUserInfo()) {
            D();
        }
        F();
        if (this.S.f()) {
            S();
        }
    }

    public static boolean B() {
        String strCode = bb.Code("hw_sc.build.os.enable");
        if (ex.Code()) {
            ex.Code(V, "hmftype: %s", strCode);
        }
        return Boolean.parseBoolean(strCode);
    }

    private void C() {
        if (w.C()) {
            com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.5
                @Override // java.lang.Runnable
                public void run() {
                    Consent.getInstance(HiAd.this.C).getNpaAccordingToServerConsent();
                }
            });
        }
    }

    @com.huawei.openalliance.ad.annotations.b
    public static HiAd Code(Context context) {
        return V(context);
    }

    private void Code(final String str) {
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.11
            @Override // java.lang.Runnable
            public void run() {
                Object objCode;
                Class clsCode = aq.Code("com.huawei.openalliance.ad.inter.n");
                if (clsCode == null || (objCode = aq.Code(null, clsCode, Constants.GET_INSTANCE, new Class[]{Context.class}, new Object[]{HiAd.this.C})) == null) {
                    return;
                }
                aq.Code(objCode, clsCode, str, null, null);
            }
        });
    }

    private void D() {
        com.huawei.openalliance.ad.utils.g.V(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.8
            @Override // java.lang.Runnable
            public void run() {
                int iAd = HiAd.this.S.ad();
                boolean zV = com.huawei.openalliance.ad.utils.m.V(HiAd.this.C);
                ex.V(HiAd.V, "preRequest, type: %s, isTv: %s", Integer.valueOf(iAd), Boolean.valueOf(zV));
                if (iAd != 0 || zV) {
                    try {
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("preReqType", iAd);
                        jSONObject.put("isTv", zV);
                        com.huawei.openalliance.ad.ipc.g.V(HiAd.this.C.getApplicationContext()).Code("preRequest", jSONObject.toString(), null, null);
                    } catch (JSONException unused) {
                        ex.I(HiAd.V, "preRequest error.");
                    }
                }
            }
        });
    }

    private void F() {
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.7
            @Override // java.lang.Runnable
            public void run() {
                da.Code(HiAd.this.C);
                com.huawei.hms.ads.g.Code(HiAd.this.C);
            }
        });
    }

    private void I(Context context) {
        boolean zA = bb.a(context);
        ex.Code(V, "has install permission is: %s", Boolean.valueOf(zA));
        com.huawei.openalliance.ad.download.app.c.V(context.getApplicationContext(), zA, new a(), String.class);
    }

    private void L() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        intentFilter.addAction("android.intent.action.USER_PRESENT");
        intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
        this.C.registerReceiver(this.f13423h, intentFilter);
    }

    private void S() {
        if (r.Code() && B()) {
            com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.6
                @Override // java.lang.Runnable
                public void run() {
                    ex.V(HiAd.V, "init abilitySDK retCode is %s", Integer.valueOf(KitSdkManager.getInstance().initSync(HiAd.this.C)));
                }
            });
        }
    }

    private static HiAd V(Context context) {
        HiAd hiAd;
        synchronized (B) {
            try {
                if (Z == null) {
                    Z = new HiAd(context);
                }
                hiAd = Z;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return hiAd;
    }

    private void a() {
        ex.Code(V, "registerUSBObserver");
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.hardware.usb.action.USB_STATE");
        this.C.registerReceiver(this.f13422g, intentFilter);
    }

    private void b() {
        com.huawei.openalliance.ad.download.app.g.Code(this.C);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        d();
        e();
    }

    private void d() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(au.Z(this.C));
        String str = File.separator;
        String strC = q.c(sb2, str, com.huawei.openalliance.ad.constant.w.f13358i, str);
        if (ax.Code(strC)) {
            return;
        }
        com.huawei.openalliance.ad.utils.q.Code(strC);
    }

    @AllApi
    public static void disableUserInfo(Context context) {
        Log.i(V, "disableUserInfo, context ".concat(context == null ? "is null" : "not null"));
        if (context == null) {
            return;
        }
        ec.Code(context).Code(false);
        getInstance(context).enableUserInfo(false);
    }

    private void e() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(au.B(this.C));
        String str = File.separator;
        String strC = q.c(sb2, str, com.huawei.openalliance.ad.constant.w.f13358i, str);
        if (ax.Code(strC)) {
            return;
        }
        com.huawei.openalliance.ad.utils.q.Code(strC);
    }

    @AllApi
    public static IHiAd getInstance(Context context) {
        return V(context);
    }

    @com.huawei.openalliance.ad.annotations.b
    public AppDownloadListener Code() {
        return this.L;
    }

    public void Code(BroadcastReceiver broadcastReceiver) {
        if (broadcastReceiver == null) {
            return;
        }
        this.F.remove(broadcastReceiver);
    }

    public void Code(BroadcastReceiver broadcastReceiver, IntentFilter intentFilter) {
        if (broadcastReceiver == null) {
            return;
        }
        this.F.put(broadcastReceiver, intentFilter);
    }

    @com.huawei.openalliance.ad.annotations.b
    public Integer I() {
        return this.f13419d;
    }

    public IMultiMediaPlayingManager V() {
        IMultiMediaPlayingManager iMultiMediaPlayingManager = this.D;
        return iMultiMediaPlayingManager != null ? iMultiMediaPlayingManager : com.huawei.openalliance.ad.media.d.Code(this.C);
    }

    public boolean Z() {
        return this.f13420e;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void enableSharePd(boolean z10) {
        if (w.Code(this.C)) {
            this.S.V(z10);
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void enableUserInfo(boolean z10) {
        if (w.Code(this.C)) {
            this.S.Code(z10);
            if (z10) {
                S();
            } else {
                com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.9
                    @Override // java.lang.Runnable
                    public void run() {
                        HiAd.this.c();
                    }
                });
            }
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public int getAppActivateStyle() {
        return ec.Code(this.C).Y();
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public IAppDownloadManager getAppDownloadManager() {
        if (this.f13416a == null) {
            this.f13416a = (IAppDownloadManager) aq.V(com.huawei.openalliance.ad.constant.w.f13322ad);
        }
        return this.f13416a;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public ExtensionActionListener getExtensionActionListener() {
        return this.f13417b;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public RequestOptions getRequestConfiguration() {
        return this.Code;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void informReady() {
        e.Code(this.C).V();
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void initGrs(String str) {
        try {
            ex.V(V, "initGrs, appName: %s", str);
            aq.Code(null, ServerConfig.class, "setGrsAppName", new Class[]{String.class}, new Object[]{str});
            aq.Code(null, ServerConfig.class, "init", new Class[]{Context.class}, new Object[]{this.C});
        } catch (Throwable unused) {
            ex.I(V, "fail to find ServerConfig in adscore");
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void initGrs(String str, String str2) {
        initGrs(str);
        try {
            ex.V(V, "initGrs, appName: %s, countryCode: %s", str, str2);
            aq.Code(null, ServerConfig.class, "setRouterCountryCode", new Class[]{String.class}, new Object[]{str2});
            this.S.Z(str2);
        } catch (Throwable unused) {
            ex.I(V, "fail to find ServerConfig in adscore");
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void initLog(boolean z10, int i10) {
        initLog(z10, i10, null);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void initLog(boolean z10, int i10, String str) {
        if (w.Code(this.C) && z10) {
            ag.Code(this.C, i10, str);
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public boolean isAppAutoOpenForbidden() {
        return ec.Code(this.C).ac();
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public boolean isAppInstalledNotify() {
        return ec.Code(this.C).X();
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public boolean isEnableUserInfo() {
        if (w.Code(this.C)) {
            return this.S.f();
        }
        return false;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public boolean isNewProcess() {
        boolean z10 = this.f13418c != Process.myPid();
        if (z10) {
            this.f13418c = Process.myPid();
        }
        ex.V(V, "isNewProcess:" + z10);
        return z10;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public Boolean isOpenWebPageByBrowser() {
        return this.f13421f;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void onBackground() {
        Code("stopTimer");
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void onForeground() {
        Code("startTimer");
        Context context = this.C;
        if (context != null) {
            I(context);
        }
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppActivateStyle(final int i10) {
        com.huawei.openalliance.ad.download.app.c.Code(this.C, isAppInstalledNotify(), i10, "activate_style", new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.HiAd.3
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                if (callResult.getCode() == 200) {
                    ec.Code(HiAd.this.C).F(i10);
                }
            }
        }, String.class);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppAutoOpenForbidden(final boolean z10) {
        ex.V(V, "set app AutoOpenForbidden: " + z10);
        com.huawei.openalliance.ad.download.app.c.Code(this.C, z10, new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.HiAd.4
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                if (callResult.getCode() == 200) {
                    ex.V(HiAd.V, "set app AutoOpenForbidden: " + z10);
                    ec.Code(HiAd.this.C).Z(z10);
                }
            }
        }, String.class);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppDownloadListener(AppDownloadListener appDownloadListener) {
        this.L = appDownloadListener;
        bd.Code(new b(appDownloadListener));
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppInstalledNotify(final boolean z10) {
        ex.Code(V, "set app installed notify: " + z10);
        com.huawei.openalliance.ad.download.app.c.Code(this.C, z10, getAppActivateStyle(), "full_screen_notify", new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.HiAd.2
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                if (callResult.getCode() == 200) {
                    ec.Code(HiAd.this.C).I(z10);
                }
            }
        }, String.class);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppMuted(boolean z10) {
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setAppVolume(float f10) {
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setApplicationCode(String str) {
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setBrand(int i10) {
        this.f13419d = Integer.valueOf(i10);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setConsent(final String str) {
        ex.V(V, "set TCF consent string");
        com.huawei.openalliance.ad.utils.g.I(new Runnable() { // from class: com.huawei.openalliance.ad.inter.HiAd.12
            @Override // java.lang.Runnable
            public void run() {
                com.huawei.openalliance.ad.ipc.d.Code(HiAd.this.C).Code("setTCFConsentString", str, null, null);
            }
        });
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setCountryCode(String str) {
        this.S.Code(str);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setExtensionActionListener(ExtensionActionListener extensionActionListener) {
        this.f13417b = extensionActionListener;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setMultiMediaPlayingManager(IMultiMediaPlayingManager iMultiMediaPlayingManager) {
        this.D = iMultiMediaPlayingManager;
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setOpenWebPageByBrowser(boolean z10) {
        this.f13421f = Boolean.valueOf(z10);
    }

    @Override // com.huawei.openalliance.ad.inter.IHiAd
    public void setRequestConfiguration(RequestOptions requestOptions) {
        this.Code = requestOptions;
    }
}
