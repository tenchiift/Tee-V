package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.provider.Settings;
import com.applovin.impl.mediation.ads.d;
import com.huawei.hianalytics.process.HiAnalyticsInstance;
import com.huawei.hms.analytics.Tracker;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import java.util.LinkedHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public final class zu {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f20322a = "PpsBITracker";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f20323b = "HMS_API_CALLED";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f20324c = "thirdpart";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f20325d = "opendevice";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f20326f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final zu f20327g = new zu();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final ExecutorService f20328e = Executors.newFixedThreadPool(1);

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f20329a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f20330b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final LinkedHashMap<String, String> f20331c;

        public a(Context context, String str, LinkedHashMap<String, String> linkedHashMap) {
            this.f20329a = context.getApplicationContext();
            this.f20330b = str;
            this.f20331c = linkedHashMap;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (zu.b(this.f20329a)) {
                lw.b(zu.f20322a, "OpenDevice onReport BI");
                HiAnalyticsInstance analyticsInstance = Tracker.getInstance().getAnalyticsInstance();
                if (analyticsInstance == null) {
                    lw.b(zu.f20322a, "instance is null return.");
                } else {
                    analyticsInstance.onEvent(this.f20330b, this.f20331c);
                    analyticsInstance.onReport(0);
                }
            }
        }
    }

    public static class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f20332a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f20333b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final String f20334c;

        public b(Context context, String str, String str2) {
            this.f20332a = context.getApplicationContext();
            this.f20333b = str;
            this.f20334c = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (zu.b(this.f20332a)) {
                    lw.b(zu.f20322a, "OpenDevice reportEventTrack");
                    HiAnalyticsInstance analyticsInstance = Tracker.getInstance().getAnalyticsInstance();
                    if (analyticsInstance == null) {
                        lw.b(zu.f20322a, "instance is null return.");
                    } else {
                        analyticsInstance.onEvent(this.f20332a, this.f20333b, this.f20334c);
                    }
                }
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("ReportETRunnable ", zu.f20322a, th2);
            }
        }
    }

    private zu() {
    }

    public static zu a() {
        return f20327g;
    }

    private void a(Context context, String str, LinkedHashMap<String, String> linkedHashMap) {
        if (b()) {
            try {
                this.f20328e.execute(new a(context, str, linkedHashMap));
            } catch (RuntimeException e10) {
                androidx.appcompat.view.menu.r.h(e10, "reportBI error:", f20322a);
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("reportBI error:", f20322a, th2);
            }
        }
    }

    private static boolean b() {
        return cs.b("com.huawei.hianalytics.process.HiAnalyticsInstance") && cs.b("com.huawei.hms.analytics.Tracker");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean b(Context context) {
        int i10;
        try {
            i10 = Settings.Secure.getInt(context.getContentResolver(), "user_experience_involved", 0);
        } catch (Exception e10) {
            lw.c(f20322a, "isUserExperienceOpen()  " + e10.toString());
            i10 = 0;
        }
        return i10 == 1;
    }

    private void d(Context context, String str, String str2) {
        if (b()) {
            try {
                this.f20328e.execute(new b(context, str, str2));
            } catch (RuntimeException e10) {
                androidx.appcompat.view.menu.r.h(e10, "reportEventTrack error:", f20322a);
            } catch (Throwable th2) {
                androidx.appcompat.widget.q.e("reportEventTrack error:", f20322a, th2);
            }
        }
    }

    public void a(Context context, String str, String str2) {
        LinkedHashMap<String, String> linkedHashMap = new LinkedHashMap<>();
        linkedHashMap.put("old", str);
        linkedHashMap.put("new", str2);
        a(context, "HMS_OPEN_DEVICE_CLICK_OAID_RESET", linkedHashMap);
    }

    public void b(Context context, String str, String str2) {
        LinkedHashMap<String, String> linkedHashMap = new LinkedHashMap<>();
        linkedHashMap.put("oaid", str);
        linkedHashMap.put("track_limit", str2);
        a(context, "HMS_OPEN_DEVICE_CLICK_OAID_TRACK_LIMIT", linkedHashMap);
    }

    public void c(Context context, String str, String str2) {
        try {
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("appid", f20324c);
            jSONObject.put("appname", str);
            jSONObject.put(WiseOpenHianalyticsData.UNION_SERVICE, f20325d);
            jSONObject.put("apiname", str2);
            d(context, f20323b, jSONObject.toString());
        } catch (JSONException unused) {
            lw.c(f20322a, "trackReport JSONException");
        } catch (Exception e10) {
            d.e(e10, "trackReport ", f20322a);
        }
    }
}
