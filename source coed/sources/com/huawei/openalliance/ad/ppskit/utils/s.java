package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.content.Context;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.Looper;
import android.webkit.JavascriptInterface;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import java.lang.ref.WeakReference;
import java.util.List;
import java.util.concurrent.Callable;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18764a = "AGSIJS";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final long f18765b = 5000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final long f18766c = 1000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final long f18767d = 2000;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static Location f18768e = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18771h = "resultCode";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18772i = "latitude";
    private static final String j = "longitude";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f18773k = "phoneNumber";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static LocationManager f18774l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static String f18775m;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private WeakReference<PPSWebView> f18779p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private String f18780q;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private WeakReference<Context> f18782t;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f18783v;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static String[] f18769f = {"android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static String[] f18770g = {"android.permission.MODIFY_PHONE_STATE"};

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static boolean f18776n = true;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static boolean f18777o = true;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static String f18778s = "";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f18781r = null;
    private boolean u = false;

    public static class a implements ai.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f18795a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private WeakReference<s> f18796b;

        public a(Context context, s sVar) {
            this.f18795a = context;
            this.f18796b = new WeakReference<>(sVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
        public void a() {
            lw.b(s.f18764a, "accept loc auth");
            try {
                s sVar = this.f18796b.get();
                if (sVar == null) {
                    lw.c(s.f18764a, "object is null");
                } else {
                    sVar.a(this.f18795a);
                }
            } catch (Throwable unused) {
                lw.c(s.f18764a, "loc diag err");
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
        public void b() {
            lw.b(s.f18764a, "refuse loc auth");
            try {
                s sVar = this.f18796b.get();
                if (sVar == null) {
                    lw.c(s.f18764a, "object is null");
                } else {
                    sVar.b(2);
                }
            } catch (Throwable unused) {
                lw.c(s.f18764a, "loc diag err");
            }
        }
    }

    public static class b implements ai.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f18797a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private WeakReference<s> f18798b;

        public b(Context context, s sVar) {
            this.f18797a = context;
            this.f18798b = new WeakReference<>(sVar);
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
        public void a() {
            lw.b(s.f18764a, "accept pn auth");
            lw.a(s.f18764a, "get num, start time:%s", Long.valueOf(System.currentTimeMillis()));
            try {
                s sVar = this.f18798b.get();
                if (sVar == null) {
                    lw.c(s.f18764a, "object is null");
                    return;
                }
                String unused = s.f18778s = (String) dg.a(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.b.1
                    @Override // java.util.concurrent.Callable
                    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                    public String call() {
                        return cn.a(b.this.f18797a);
                    }
                }, s.f18767d, "");
                lw.a(s.f18764a, "get num, end time:%s", Long.valueOf(System.currentTimeMillis()));
                sVar.c(0);
            } catch (Throwable unused2) {
                lw.c(s.f18764a, "pn diag err");
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.ai.d
        public void b() {
            lw.b(s.f18764a, "refuse num auth");
            try {
                s sVar = this.f18798b.get();
                if (sVar == null) {
                    lw.c(s.f18764a, "object is null");
                } else {
                    sVar.c(2);
                }
            } catch (Throwable unused) {
                lw.c(s.f18764a, "pn diag err");
            }
        }
    }

    public s(Context context, PPSWebView pPSWebView, String str) {
        this.f18782t = new WeakReference<>(context);
        this.f18779p = new WeakReference<>(pPSWebView);
        this.f18783v = str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(Context context) {
        lw.a(f18764a, "loc_tag getLocationByNative");
        LocationManager locationManager = (LocationManager) context.getApplicationContext().getSystemService(com.huawei.openalliance.ad.constant.av.at);
        f18774l = locationManager;
        if (locationManager == null) {
            lw.d(f18764a, "loc_tag getLocationByNative, nativeLocationManager is null, return");
            b(1);
            return;
        }
        List<String> providers = locationManager.getProviders(true);
        String str = "network";
        if (!providers.contains("network")) {
            str = "gps";
            if (!providers.contains("gps")) {
                lw.c(f18764a, "loc_tag nativeLocationProvider wrong, return");
                b(1);
                return;
            }
        }
        this.f18781r = str;
        if (lw.a()) {
            lw.a(f18764a, "loc_tag native location provider is: %s", this.f18781r);
        }
        try {
            lw.b(f18764a, "loc_tag getLocationByNative requestLocationUpdates");
            final LocationListener locationListener = new LocationListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.1
                @Override // android.location.LocationListener
                public void onLocationChanged(Location location) {
                    if (location != null) {
                        lw.b(s.f18764a, "loc not null");
                        lw.a(s.f18764a, "loc_tag getLocationByNative Listener lat = %s, lon = %s", dp.a(String.valueOf(location.getLatitude())), dp.a(String.valueOf(location.getLongitude())));
                        Location unused = s.f18768e = location;
                        s.this.b(0);
                    } else {
                        lw.c(s.f18764a, "loc_tag getLocationByNative Listener, but location is null");
                        s.this.b(1);
                    }
                    s.this.a(this);
                }

                @Override // android.location.LocationListener
                public void onProviderDisabled(String str2) {
                    lw.a(s.f18764a, "loc_tag getLocationByNative onProviderDisabled");
                    s.this.a(this);
                }

                @Override // android.location.LocationListener
                public void onProviderEnabled(String str2) {
                    lw.a(s.f18764a, "loc_tag getLocationByNative onProviderEnabled");
                    s.this.a(this);
                }

                @Override // android.location.LocationListener
                public void onStatusChanged(String str2, int i10, Bundle bundle) {
                    lw.a(s.f18764a, "loc_tag getLocationByNative onStatusChanged");
                    s.this.a(this);
                }
            };
            f18774l.requestSingleUpdate(this.f18781r, locationListener, Looper.getMainLooper());
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Location unused = s.f18768e = s.f18774l.getLastKnownLocation(s.this.f18781r);
                        if (s.f18768e != null) {
                            lw.b(s.f18764a, "last loc not null");
                            s.this.b(0);
                            s.this.a(locationListener);
                        }
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("get last loc err, ", s.f18764a, th2);
                    }
                }
            }, 1000L);
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.3
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        lw.c(s.f18764a, "remove loc list finally");
                        s.this.b(1);
                        s.this.a(locationListener);
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("get last loc err, ", s.f18764a, th2);
                    }
                }
            }, 5000L);
        } catch (Throwable th2) {
            a9.b.f("loc_tag getLocationByNative, exception = ", f18764a, th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(LocationListener locationListener) {
        try {
            if (f18774l == null || locationListener == null) {
                return;
            }
            lw.b(f18764a, "loc_tag remove native location updates");
            f18774l.removeUpdates(locationListener);
        } catch (Throwable unused) {
            lw.c(f18764a, "remv loc err");
        }
    }

    public static void a(boolean z10) {
        f18776n = z10;
    }

    public static boolean a() {
        return f18776n;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(int i10) {
        try {
            if (this.u) {
                return;
            }
            lw.b(f18764a, "loc code: " + i10);
            this.u = true;
            final JSONObject jSONObject = new JSONObject();
            if (i10 == 0) {
                Location location = f18768e;
                if (location != null) {
                    jSONObject.put("longitude", location.getLongitude());
                    jSONObject.put("latitude", f18768e.getLatitude());
                } else {
                    lw.c(f18764a, "get loc err");
                    i10 = 1;
                }
            }
            jSONObject.put("resultCode", i10);
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.5
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        PPSWebView pPSWebView = (PPSWebView) s.this.f18779p.get();
                        if (pPSWebView == null || !s.this.c(s.f18775m)) {
                            return;
                        }
                        pPSWebView.getWebView().loadUrl("javascript:" + s.f18775m + "(" + jSONObject.toString() + ")");
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("call wenus err, ", s.f18764a, th2);
                    }
                }
            });
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("location callback err: ", f18764a, th2);
        }
    }

    public static void b(boolean z10) {
        f18777o = z10;
    }

    public static boolean b() {
        return f18777o;
    }

    private boolean b(String str) {
        return com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f18782t.get()).bY(str) && b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(int i10) {
        try {
            lw.b(f18764a, "pn code: " + i10);
            final JSONObject jSONObject = new JSONObject();
            if (i10 == 0) {
                if (de.a(f18778s)) {
                    lw.c(f18764a, "get pn err");
                    i10 = 1;
                } else {
                    jSONObject.put(f18773k, f18778s);
                }
            }
            jSONObject.put("resultCode", i10);
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.6
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        PPSWebView pPSWebView = (PPSWebView) s.this.f18779p.get();
                        if (pPSWebView != null) {
                            s sVar = s.this;
                            if (sVar.c(sVar.f18780q)) {
                                pPSWebView.getWebView().loadUrl("javascript:" + s.this.f18780q + "(" + jSONObject.toString() + ")");
                            }
                        }
                    } catch (Throwable th2) {
                        androidx.appcompat.widget.q.e("call wenus err, ", s.f18764a, th2);
                    }
                }
            });
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("num callback err: ", f18764a, th2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c(String str) {
        if (de.a(str)) {
            return false;
        }
        return str.matches("^[0-9a-zA-Z_]+$");
    }

    private static void d(String str) {
        f18775m = str;
    }

    private void f() {
        final Context context = this.f18782t.get();
        if (context == null) {
            lw.a(f18764a, "pn context null");
            return;
        }
        if (!cm.a(context, f18770g)) {
            lw.b(f18764a, "no ph per");
            c(2);
            return;
        }
        if (b(this.f18783v)) {
            ai.a(context, context.getString(R.string.hiad_phone_num_title), context.getString(R.string.hiad_phone_message), context.getString(R.string.hiad_dialog_allow), context.getString(R.string.hiad_dialog_deny), new b(context.getApplicationContext(), this));
        } else {
            f18778s = (String) dg.a(new Callable<String>() { // from class: com.huawei.openalliance.ad.ppskit.utils.s.4
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public String call() {
                    return cn.a(context);
                }
            }, f18767d, "");
            c(0);
        }
        b(true);
    }

    private void g() {
        this.u = false;
        Context context = this.f18782t.get();
        if (context != null) {
            if (!cm.a(context, f18769f)) {
                lw.b(f18764a, "request loc permissions");
                cm.a((Activity) context, f18769f, 21);
            } else if (a()) {
                ai.a(context, context.getString(R.string.hiad_loc_title), context.getString(R.string.hiad_loc_message), context.getString(R.string.hiad_dialog_allow_tmp), context.getString(R.string.hiad_dialog_deny), new a(context.getApplicationContext(), this));
            } else {
                a(context);
            }
            a(true);
        }
    }

    public void a(int i10) {
        try {
            Context context = this.f18782t.get();
            if (i10 == 0 && context != null) {
                a(context);
                return;
            }
            if (i10 == 2) {
                b(2);
            } else {
                b(3);
            }
            lw.c(f18764a, "loc per denied");
        } catch (Throwable unused) {
            lw.c(f18764a, "loc result del err");
        }
    }

    @JavascriptInterface
    public void getGeolocation(String str) {
        try {
            lw.b(f18764a, "get loc");
            lw.b(f18764a, "loc switch: %s", Boolean.valueOf(a()));
            if (de.a(str)) {
                lw.c(f18764a, "location recall funcName is empty.");
            }
            d(str);
            g();
        } catch (Throwable unused) {
            lw.c(f18764a, "get geo err");
        }
    }

    @JavascriptInterface
    public void getGeolocationV2(String str, boolean z10) {
        a(z10);
        getGeolocation(str);
    }

    @JavascriptInterface
    public void getPhoneNumber(String str) {
        try {
            lw.b(f18764a, "get nu");
            lw.b(f18764a, "phn switch: %s", Boolean.valueOf(b()));
            if (de.a(str)) {
                lw.c(f18764a, "pn recall funcName is empty.");
            }
            this.f18780q = str;
            f();
        } catch (Throwable unused) {
            lw.c(f18764a, "get num err");
        }
    }

    @JavascriptInterface
    public void getPhoneNumberV2(String str, boolean z10) {
        b(z10);
        getPhoneNumber(str);
    }
}
