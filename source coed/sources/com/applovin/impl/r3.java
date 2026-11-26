package com.applovin.impl;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.mediation.MaxDebuggerActivity;
import com.applovin.sdk.AppLovinSdkUtils;
import com.huawei.hms.framework.common.hianalytics.CrashHianalyticsData;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class r3 implements r0.e {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static WeakReference f8005l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final AtomicBoolean f8006m = new AtomicBoolean();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f8007a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f8008b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Context f8009c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final q3 f8010d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f8013g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f8015i;
    private Map j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private final b0 f8016k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Map f8011e = new HashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final AtomicBoolean f8012f = new AtomicBoolean();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f8014h = 2;

    public class a extends b {
        public a() {
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
            if (activity instanceof MaxDebuggerActivity) {
                com.applovin.impl.sdk.p.g("AppLovinSdk", "Started mediation debugger");
                if (!r3.this.c() || r3.f8005l.get() != activity) {
                    MaxDebuggerActivity maxDebuggerActivity = (MaxDebuggerActivity) activity;
                    WeakReference unused = r3.f8005l = new WeakReference(maxDebuggerActivity);
                    maxDebuggerActivity.setListAdapter(r3.this.f8010d, r3.this.f8007a.e());
                }
                r3.f8006m.set(false);
            }
        }

        @Override // com.applovin.impl.b, android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
            if (activity instanceof MaxDebuggerActivity) {
                com.applovin.impl.sdk.p.g("AppLovinSdk", "Mediation debugger destroyed");
                WeakReference unused = r3.f8005l = null;
            }
        }
    }

    public r3(com.applovin.impl.sdk.l lVar) {
        this.f8007a = lVar;
        this.f8008b = lVar.Q();
        Context contextP = com.applovin.impl.sdk.l.p();
        this.f8009c = contextP;
        q3 q3Var = new q3(contextP);
        this.f8010d = q3Var;
        this.f8016k = new b0(lVar, q3Var);
    }

    private List a(List list, com.applovin.impl.sdk.l lVar) {
        List<String> adUnitIds = lVar.L() != null ? lVar.L().getAdUnitIds() : null;
        if (adUnitIds == null || adUnitIds.isEmpty()) {
            return Collections.EMPTY_LIST;
        }
        ArrayList arrayList = new ArrayList(adUnitIds.size());
        Iterator it = list.iterator();
        while (it.hasNext()) {
            n nVar = (n) it.next();
            if (adUnitIds.contains(nVar.c())) {
                arrayList.add(nVar);
            }
        }
        return arrayList;
    }

    private List a(JSONObject jSONObject) {
        ArrayList arrayList = new ArrayList();
        for (String str : JsonUtils.getList(jSONObject, "required_app_ads_txt_entries", new ArrayList())) {
            a0 a0Var = new a0(str);
            if (a0Var.h()) {
                arrayList.add(a0Var);
            } else if (com.applovin.impl.sdk.p.a()) {
                this.f8008b.b("MediationDebuggerService", "app-ads.txt entry passed down for validation is misformatted: " + str);
            }
        }
        return arrayList;
    }

    private List a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "networks");
        ArrayList arrayList = new ArrayList(jSONArrayG.length());
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null);
            if (jSONObject2 != null) {
                g3 g3Var = new g3(jSONObject2, lVar);
                arrayList.add(g3Var);
                this.f8011e.put(g3Var.b(), g3Var);
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    private List a(JSONObject jSONObject, List list, com.applovin.impl.sdk.l lVar) {
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "ad_units");
        ArrayList arrayList = new ArrayList(jSONArrayG.length());
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null);
            if (jSONObject2 != null) {
                arrayList.add(new n(jSONObject2, this.f8011e, lVar));
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(DialogInterface dialogInterface, int i10) {
        h();
    }

    private void a(List list) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            g3 g3Var = (g3) it.next();
            if (g3Var.z() && g3Var.q() == g3.a.INVALID_INTEGRATION) {
                AppLovinSdkUtils.runOnUiThreadDelayed(new c5.o1(this, 2), TimeUnit.SECONDS.toMillis(2L));
                return;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean c() {
        WeakReference weakReference = f8005l;
        return (weakReference == null || weakReference.get() == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d() {
        Activity activityW0 = this.f8007a.w0();
        if (activityW0 == null || activityW0.isFinishing()) {
            com.applovin.impl.sdk.p.h("AppLovinSdk", "MAX Mediation Debugger has flagged several errors in your build. Make sure to resolve these before you go live.\n\nNote that this log will only be shown in your development builds. Live apps will not be affected.");
        } else {
            new AlertDialog.Builder(activityW0).setTitle("Review Integration Errors").setMessage("Looks like MAX Mediation Debugger flagged several errors in your build. Make sure to resolve these before you go live.\n\nNote that this prompt will only be shown in your development builds. Live apps will not be affected.").setPositiveButton("Show Mediation Debugger", new DialogInterface.OnClickListener() { // from class: com.applovin.impl.ab
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i10) {
                    this.f6101a.a(dialogInterface, i10);
                }
            }).setNegativeButton("DISMISS", (DialogInterface.OnClickListener) null).create().show();
        }
    }

    private void f() {
        this.f8007a.e().a(new a());
    }

    public List a(String str) {
        Map map = this.j;
        if (map == null || map.isEmpty()) {
            return null;
        }
        return (List) this.j.get(str);
    }

    @Override // com.applovin.impl.r0.e
    public void a(String str, int i10, String str2, JSONObject jSONObject) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f8008b.b("MediationDebuggerService", "Unable to fetch mediation debugger info: server returned " + i10);
        }
        com.applovin.impl.sdk.p.h("AppLovinSdk", "Unable to show mediation debugger.");
        this.f8007a.E().a("fetchMediationDebuggerInfo", str, i10, str2);
        this.f8010d.a(null, null, null, null, null, null, null, false, this.f8007a);
        this.f8012f.set(false);
    }

    @Override // com.applovin.impl.r0.e
    public void a(String str, JSONObject jSONObject, int i10) {
        List listA = a(jSONObject, this.f8007a);
        List listA2 = a(jSONObject, listA, this.f8007a);
        List listA3 = a(listA2, this.f8007a);
        List listA4 = a(jSONObject);
        JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONObject, "alert", (JSONObject) null);
        this.f8010d.a(listA, listA2, listA3, listA4, JsonUtils.getString(jSONObject2, com.huawei.openalliance.ad.constant.w.ck, null), JsonUtils.getString(jSONObject2, CrashHianalyticsData.MESSAGE, null), JsonUtils.getString(jSONObject, "account_id", null), JsonUtils.getBoolean(jSONObject, "should_display_cmp_details", Boolean.TRUE).booleanValue(), this.f8007a);
        if (!listA4.isEmpty()) {
            this.f8016k.a();
        }
        if (g()) {
            AppLovinSdkUtils.runOnUiThreadDelayed(new androidx.mediarouter.media.f(this, 2), TimeUnit.SECONDS.toMillis(this.f8014h));
        } else {
            a(listA);
        }
    }

    public void a(Map map) {
        this.j = map;
        e();
        if (c() || !f8006m.compareAndSet(false, true)) {
            com.applovin.impl.sdk.p.h("AppLovinSdk", "Mediation debugger is already showing");
            return;
        }
        if (!this.f8015i) {
            f();
            this.f8015i = true;
        }
        Intent intent = new Intent(this.f8009c, (Class<?>) MaxDebuggerActivity.class);
        intent.setFlags(268435456);
        com.applovin.impl.sdk.p.g("AppLovinSdk", "Starting mediation debugger...");
        this.f8009c.startActivity(intent);
    }

    public void a(boolean z10, int i10) {
        this.f8013g = z10;
        this.f8014h = i10;
    }

    public void e() {
        if (this.f8012f.compareAndSet(false, true)) {
            this.f8007a.s0().a((k5) new y5(this, this.f8007a), f6.b.OTHER);
        }
    }

    public boolean g() {
        return this.f8013g;
    }

    public void h() {
        a((Map) null);
    }

    public String toString() {
        return "MediationDebuggerService{, listAdapter=" + this.f8010d + "}";
    }
}
