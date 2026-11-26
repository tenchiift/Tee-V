package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.KitPreloadCfg;
import com.huawei.openalliance.ad.ppskit.beans.inner.TvAdFailedInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SleepLightAllowPkgList;
import com.huawei.openalliance.ad.ppskit.beans.server.KitConfigRsp;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cu;
import com.huawei.openalliance.ad.ppskit.constant.cv;
import com.huawei.openalliance.ad.ppskit.constant.cx;
import com.huawei.openalliance.ad.ppskit.ku;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cs;
import com.huawei.openalliance.ad.ppskit.utils.cz;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.xd;
import java.io.File;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static final String f15935a = "HiAd_url_cache_sp";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected static final int f15936b = 21600000;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final byte[] f15937c = new byte[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final byte[] f15938d = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected final Map<String, String> f15939e = new HashMap();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected final byte[] f15940f = new byte[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected final SharedPreferences f15941g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected final String f15942h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected final byte[] f15943i;
    protected Context j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected boolean f15944k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected Map<String, String> f15945l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected ArrayList<Integer> f15946m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected ArrayList<Integer> f15947n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected ArrayList<String> f15948o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected ArrayList<TvAdFailedInfo> f15949p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    protected JSONArray f15950q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    protected SleepLightAllowPkgList f15951r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    protected long f15952s;

    public h(Context context) {
        byte[] bArr = new byte[0];
        this.f15943i = bArr;
        this.f15944k = true;
        this.j = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
        this.f15944k = s.a(context).c();
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.j.getFilesDir());
        String str = File.separator;
        this.f15942h = androidx.transition.j.g(sb2, str, com.huawei.openalliance.ad.constant.w.f13358i, str, "configSp.config");
        this.f15941g = this.j.getSharedPreferences(f15935a, 4);
        synchronized (bArr) {
            this.f15951r = new SleepLightAllowPkgList();
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.h.1
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(h.this.f15942h);
                if (serializableA == null || !(serializableA instanceof SleepLightAllowPkgList)) {
                    return;
                }
                synchronized (h.this.f15943i) {
                    h.this.f15951r = (SleepLightAllowPkgList) serializableA;
                }
            }
        });
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.h.2
            @Override // java.lang.Runnable
            public void run() {
                h.this.g();
            }
        });
    }

    private void a(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("installReferrerWhiteList", jSONObject);
            a(editor, cu.f14616v, jSONObject2.toString());
        } catch (JSONException unused) {
            lw.d(a(), "putInstallReferrerWhiteList JSONException");
        }
    }

    private void a(SharedPreferences.Editor editor, String str, Integer num) {
        if (num != null) {
            editor.putInt(str, num.intValue());
        }
    }

    private void a(SharedPreferences.Editor editor, List<Integer> list) {
        JSONArray jSONArray = new JSONArray();
        this.f15946m = new ArrayList<>();
        if (list != null && list.size() > 0) {
            for (Integer num : list) {
                this.f15946m.add(num);
                jSONArray.put(num);
            }
        }
        a(editor, cu.H, jSONArray.toString());
    }

    private void a(KitPreloadCfg kitPreloadCfg) {
        synchronized (this.f15937c) {
            try {
                if (kitPreloadCfg == null) {
                    return;
                }
                SharedPreferences.Editor editorEdit = b().edit();
                int iA = kitPreloadCfg.a();
                if (cx.f14649e.contains(Integer.valueOf(iA))) {
                    editorEdit.putInt(cu.f14589a, iA);
                } else {
                    editorEdit.putInt(cu.f14589a, 0);
                }
                editorEdit.putString(cu.f14598b, bq.b(kitPreloadCfg.b()));
                int iC = kitPreloadCfg.c();
                if (iC < 30 || iC > 360) {
                    iC = 60;
                }
                editorEdit.putInt(cu.f14599c, iC);
                editorEdit.commit();
                if (kitPreloadCfg.a() == 0) {
                    ku.a(this.j).b();
                } else {
                    ku.a(this.j).a();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(Integer num) {
        if (num == null || num.intValue() != 0) {
            return;
        }
        com.huawei.openalliance.ad.ppskit.utils.al.b(this.j);
    }

    private void b(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            a(editor, cu.f14609n, jSONObject.toString());
            this.f15945l = (Map) bq.b(jSONObject.toString(), Map.class, new Class[0]);
        } catch (JSONException unused) {
            lw.d(a(), "putConfigMap JSONException");
        }
    }

    private void b(SharedPreferences.Editor editor, List<Integer> list) {
        JSONArray jSONArray = new JSONArray();
        this.f15947n = new ArrayList<>();
        if (list != null && list.size() > 0) {
            for (Integer num : list) {
                this.f15947n.add(num);
                jSONArray.put(num);
            }
        }
        a(editor, cu.I, jSONArray.toString());
    }

    private void c(SharedPreferences.Editor editor, String str) {
        JSONArray jSONArray = new JSONArray();
        this.f15948o = new ArrayList<>();
        if (!de.a(str)) {
            for (String str2 : str.split(",")) {
                this.f15948o.add(str2);
                jSONArray.put(str2);
            }
        }
        a(editor, cu.L, jSONArray.toString());
    }

    private void d(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("uuidWhiteList", jSONObject);
            a(editor, cu.f14618x, jSONObject2.toString());
        } catch (JSONException unused) {
            lw.d(a(), "putUUIDWhiteList JSONException");
        }
    }

    private void f() {
        if (dh.a(this.j)) {
            xd.a().a(d() > 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        Map<String, ?> all = this.f15941g.getAll();
        synchronized (this.f15940f) {
            try {
                for (Map.Entry<String, ?> entry : all.entrySet()) {
                    this.f15939e.put(entry.getKey(), (String) entry.getValue());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public abstract String a();

    public void a(SharedPreferences.Editor editor, String str, Long l10) {
        if (l10 != null) {
            editor.putLong(str, l10.longValue());
        }
    }

    public void a(SharedPreferences.Editor editor, String str, String str2) {
        if (str2 != null) {
            editor.putString(str, str2);
        }
    }

    public void a(KitConfigRsp kitConfigRsp) {
        synchronized (this.f15937c) {
            try {
                SharedPreferences.Editor editorEdit = b().edit();
                a(editorEdit, cu.f14602f, kitConfigRsp.b());
                a(editorEdit, cu.f14606k, kitConfigRsp.c());
                a(editorEdit, cu.f14607l, kitConfigRsp.d());
                a(editorEdit, cu.f14608m, kitConfigRsp.f());
                a(editorEdit, cu.f14600d, kitConfigRsp.e());
                a(editorEdit, cu.f14611p, kitConfigRsp.g());
                a(editorEdit, cu.f14612q, kitConfigRsp.h());
                a(editorEdit, cu.f14614s, kitConfigRsp.i());
                a(editorEdit, cu.f14615t, kitConfigRsp.j());
                a(editorEdit, cu.u, kitConfigRsp.k());
                a(editorEdit, kitConfigRsp.l());
                d(editorEdit, kitConfigRsp.m());
                a(editorEdit, cu.f14617w, kitConfigRsp.n());
                editorEdit.putLong(cu.f14601e, System.currentTimeMillis());
                editorEdit.putBoolean(cu.f14619y, !"n".equalsIgnoreCase(kitConfigRsp.o()));
                a(editorEdit, cu.f14620z, kitConfigRsp.u());
                a(editorEdit, cu.B, kitConfigRsp.w());
                a(editorEdit, cu.C, kitConfigRsp.x());
                a(editorEdit, cu.E, kitConfigRsp.y());
                a(editorEdit, cu.J, kitConfigRsp.B());
                a(editorEdit, cu.K, kitConfigRsp.C());
                a(editorEdit, cu.O, kitConfigRsp.I());
                b(editorEdit, kitConfigRsp.v());
                a(editorEdit, kitConfigRsp.z());
                b(editorEdit, kitConfigRsp.A());
                c(editorEdit, kitConfigRsp.E());
                a(editorEdit, "sha256", kitConfigRsp.J());
                a(editorEdit, "support_sdk_server_gzip", kitConfigRsp.K());
                a(kitConfigRsp.L());
                if (kitConfigRsp.p() != null) {
                    editorEdit.putString(cu.aD, kitConfigRsp.p());
                    editorEdit.putString(cu.aE, kitConfigRsp.q());
                    editorEdit.putString(cu.aF, kitConfigRsp.r());
                    editorEdit.putString(cu.aG, kitConfigRsp.s());
                }
                Integer numT = kitConfigRsp.t();
                a(numT);
                a(editorEdit, cu.f14594ae, numT);
                synchronized (this.f15943i) {
                    this.f15951r.a(kitConfigRsp.D());
                }
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.h.3
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (h.this.f15943i) {
                            h hVar = h.this;
                            cz.a(hVar.f15951r, hVar.f15942h);
                        }
                    }
                });
                f();
                editorEdit.commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(boolean z10) {
        synchronized (this.f15937c) {
            SharedPreferences sharedPreferencesB = b();
            boolean z11 = a(sharedPreferencesB) || z10;
            lw.a(a(), "need reload configmap: %s", Boolean.valueOf(z11));
            if (this.f15945l == null || z11) {
                lw.a(a(), "reload map");
                this.f15945l = (Map) bq.b(sharedPreferencesB.getString(cu.f14609n, ""), Map.class, new Class[0]);
            }
        }
    }

    public boolean a(SharedPreferences sharedPreferences) {
        Object objB = cs.b(sharedPreferences, "hasFileChangedUnexpectedly", null, null);
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (objB instanceof Boolean) {
            return ((Boolean) objB).booleanValue();
        }
        if (objB != null || jCurrentTimeMillis - this.f15952s <= 21600000) {
            return false;
        }
        this.f15952s = jCurrentTimeMillis;
        return true;
    }

    public SharedPreferences b() {
        return this.j.getSharedPreferences(aw.dP, 4);
    }

    public Map<String, String> b(boolean z10) {
        Map<String, String> map;
        synchronized (this.f15937c) {
            a(z10);
            map = this.f15945l;
        }
        return map;
    }

    public SharedPreferences c() {
        return this.j.getSharedPreferences(aw.dQ, 4);
    }

    public long d() {
        synchronized (this.f15937c) {
            try {
                Long lH = !bv.a(e()) ? de.h(this.f15945l.get(cv.f14625e)) : null;
                if (lH != null && lH.longValue() >= 0) {
                    return lH.longValue();
                }
                return 0L;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Map<String, String> e() {
        return b(false);
    }
}
