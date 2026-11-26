package com.huawei.hms.ads;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.ppskit.utils.SdkSpFunctionWrapper;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ec {
    private static final String A = "swipeDesc";
    private static final String B = "location_collected_switch";
    private static final String C = "splash_show_time";
    private static final String Code = "SpHandler";
    private static final String D = "slogan_show_time";
    private static final String E = "swipeDp";
    private static final String F = "splash_skip_area";
    private static final String G = "twistDesc";
    private static final String H = "twistDegree";
    private static final String I = "location_expire_time";
    private static final String J = "twistAcc";
    private static final String K = "proHeight";
    private static final String L = "cache_slogan_show_time_def";
    private static final String M = "proBotMargin";
    private static final String N = "proTextSize";
    private static final String O = "proRadius";
    private static final String P = "preRequest";
    private static final String Q = "clctCtxIntvl";
    private static final String R = "clctCtxMap";
    private static final String S = "splash_show_mode";
    private static final int T = 60;
    private static final String U = "clctCtxSize";
    private static final String V = "HiAdSharedPreferences";
    private static final int W = 200;
    private static final String X = "clctCtx";
    private static final String Y = "ads_core_selection";
    private static final String Z = "location_refresh_interval_time";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f12762a = "smart_screen_slogan_time";
    private static final String aA = "oaid_report_on_npa";
    private static final String aB = "shield_other_splash_fashion";
    private static final String aC = "splashInteractCloseEffectiveTime";
    private static final int aD = 85;
    private static final int aE = 119;
    private static final String aF = "notification_app_list";
    private static final String aG = "singleInstanceLSModelList";
    private static final String aH = "sha256";

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private static final String f12763aa = "test_country_code";

    /* JADX INFO: renamed from: ab, reason: collision with root package name */
    private static final String f12764ab = "exsplash_slogan_start_time";

    /* JADX INFO: renamed from: ac, reason: collision with root package name */
    private static final String f12765ac = "exsplash_slogan_show_time";

    /* JADX INFO: renamed from: ad, reason: collision with root package name */
    private static final String f12766ad = "linked_content_id";

    /* JADX INFO: renamed from: ae, reason: collision with root package name */
    private static final String f12767ae = "exsplash_redundancy_time";

    /* JADX INFO: renamed from: af, reason: collision with root package name */
    private static final String f12768af = "third_country_code";

    /* JADX INFO: renamed from: ag, reason: collision with root package name */
    private static final String f12769ag = "default_splash_mode";

    /* JADX INFO: renamed from: ah, reason: collision with root package name */
    private static final String f12770ah = "full_screen_notify";
    private static final String ai = "activate_notify_style";
    private static final String aj = "allow_ad_skip_time";
    private static final int ak = 0;
    private static final String al = "auto_open_forbidden";
    private static final String am = "has_restore_config";
    private static final String an = "ipcFlag";
    private static final int ao = 30;
    private static final String ap = "config_map";
    private static final String aq = "remindAgain";
    private static ec at = null;
    private static final byte[] av = new byte[0];
    private static final String az = "trust_app_list";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f12771b = "clct_ctx_time";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f12772c = "slogan_real_min_show_time";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f12773d = "splash_app_day_impfc";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f12774e = "today_show_times";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f12775f = "today_date";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f12776g = "config_refresh_interval";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f12777h = "config_refresh_last_time";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f12778i = "enable_user_info";
    private static final String j = "enable_share_pd";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f12779k = "no_show_ad_time";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f12780l = "img_size_upper_limit";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f12781m = "global_switch";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f12782n = "def_broswer_pkg_list";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f12783o = "ad_preload_interval";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f12784p = "preload_splash_req_time_interval";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f12785q = "min_banner_interval";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final String f12786r = "max_banner_interval";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final String f12787s = "default_banner_interval";

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f12788t = "country_code";
    private static final String u = "gif_time_lower_limit_frame";

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static final String f12789v = "limit_of_container_aspect_ratio";

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f12790w = "testDeviceConfigRefreshInterval";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f12791x = "splashInteractCfg";

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private static final String f12792y = "clickDesc";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final String f12793z = "clickExtraArea";
    private final SharedPreferences ar;
    private SharedPreferences as;
    private Map<String, String> au;
    private final byte[] aw = new byte[0];
    private String ax;
    private Context ay;

    private ec(Context context) {
        this.au = new HashMap();
        Context contextL = com.huawei.openalliance.ad.utils.m.L(context.getApplicationContext());
        this.ay = contextL;
        this.ar = contextL.getSharedPreferences(V, 0);
        try {
            this.as = context.getSharedPreferences(V, 0);
        } catch (Throwable unused) {
            this.as = null;
            ex.I(Code, "create sp error.");
        }
        am();
        this.ax = new com.huawei.openalliance.ad.utils.k(this.ay).Code();
        this.au = (Map) com.huawei.openalliance.ad.utils.aa.V(ao(), Map.class, new Class[0]);
    }

    private void B(boolean z10) {
        synchronized (this.aw) {
            this.ar.edit().putBoolean(am, z10).commit();
        }
    }

    public static ec Code(Context context) {
        return I(context);
    }

    private void Code(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("trustAppList", jSONObject);
            Code(editor, "trust_app_list", jSONObject2.toString());
        } catch (JSONException unused) {
            ex.Z(Code, "putTrustAppList JSONException");
        }
    }

    private void Code(SharedPreferences.Editor editor, String str, Integer num) {
        if (num != null) {
            editor.putInt(str, num.intValue());
        }
    }

    private void Code(SharedPreferences.Editor editor, String str, Integer num, int i10) {
        if (num != null) {
            editor.putInt(str, num.intValue());
        } else {
            editor.putInt(str, i10);
        }
    }

    private void Code(SharedPreferences.Editor editor, String str, Long l10) {
        if (l10 != null) {
            editor.putLong(str, l10.longValue());
        }
    }

    private void Code(SharedPreferences.Editor editor, String str, String str2) {
        if (str2 != null) {
            editor.putString(str, str2);
        }
    }

    private void Code(Map.Entry<String, ?> entry, SharedPreferences.Editor editor) {
        if (entry == null || editor == null) {
            return;
        }
        Object value = entry.getValue();
        String key = entry.getKey();
        if (value instanceof Integer) {
            editor.putInt(key, ((Integer) value).intValue());
            return;
        }
        if (value instanceof Boolean) {
            editor.putBoolean(key, ((Boolean) value).booleanValue());
            return;
        }
        if (value instanceof Long) {
            editor.putLong(key, ((Long) value).longValue());
            return;
        }
        if (value instanceof Float) {
            editor.putFloat(key, ((Float) value).floatValue());
        } else if (value instanceof String) {
            editor.putString(key, (String) value);
        } else if (value instanceof Set) {
            editor.putStringSet(key, new HashSet((Set) value));
        }
    }

    private static ec I(Context context) {
        ec ecVar;
        synchronized (av) {
            try {
                if (at == null) {
                    at = new ec(context);
                }
                ecVar = at;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return ecVar;
    }

    private void V(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            editor.putString("config_map", jSONObject.toString());
            this.au = (Map) com.huawei.openalliance.ad.utils.aa.V(jSONObject.toString(), Map.class, new Class[0]);
        } catch (JSONException unused) {
            ex.Z(Code, "putConfigMap JSONException");
        }
    }

    private void am() {
        if (an()) {
            return;
        }
        try {
            SharedPreferences sharedPreferences = this.as;
            if (sharedPreferences != null) {
                Map<String, ?> all = sharedPreferences.getAll();
                if (all != null && !all.isEmpty()) {
                    Set<Map.Entry<String, ?>> setEntrySet = all.entrySet();
                    if (setEntrySet != null && !setEntrySet.isEmpty()) {
                        SharedPreferences.Editor editorEdit = this.ar.edit();
                        Iterator<Map.Entry<String, ?>> it = setEntrySet.iterator();
                        while (it.hasNext()) {
                            Code(it.next(), editorEdit);
                        }
                        editorEdit.commit();
                    }
                    B(true);
                    return;
                }
                if (!ex.Code()) {
                    return;
                }
            } else if (!ex.Code()) {
                return;
            }
            ex.Code(Code, "there is no old config file");
        } catch (Throwable th2) {
            androidx.appcompat.widget.x.g("restore config error:", Code, th2);
        }
    }

    private boolean an() {
        boolean z10;
        synchronized (this.aw) {
            z10 = this.ar.getBoolean(am, false);
        }
        return z10;
    }

    private String ao() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("config_map", "");
        }
        return string;
    }

    private String ap() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("global_switch", "");
        }
        return string;
    }

    private int aq() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(f12769ag, 2);
        }
        return i10;
    }

    public int A() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("swipeDp")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 100 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public void B(int i10) {
        synchronized (this.aw) {
            if (i10 > 0) {
                try {
                    this.ar.edit().putInt(f12767ae, i10).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public void B(String str) {
        synchronized (this.aw) {
            this.ar.edit().putString("shield_other_splash_fashion", str).commit();
        }
    }

    public boolean B() {
        synchronized (this.aw) {
            try {
                return this.ar.getInt("location_collected_switch", 0) == 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public long C() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong("location_expire_time", 1800000L);
        }
        return j10;
    }

    public void C(int i10) {
        synchronized (this.aw) {
            this.ar.edit().putInt("splash_skip_area", i10).commit();
        }
    }

    public void C(String str) {
        synchronized (this.aw) {
            this.ar.edit().putString("sha256", str).commit();
        }
    }

    public String Code() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("trust_app_list", "");
        }
        return string;
    }

    public void Code(int i10) {
        synchronized (this.aw) {
            this.ar.edit().putInt("cache_slogan_show_time_def", i10).commit();
        }
    }

    public void Code(long j10) {
        synchronized (this.aw) {
            this.ar.edit().putLong("config_refresh_last_time", j10).commit();
        }
    }

    @SuppressLint({"ApplySharedPref"})
    public void Code(AppConfigRsp appConfigRsp) {
        synchronized (this.aw) {
            try {
                SharedPreferences.Editor editorEdit = this.ar.edit();
                editorEdit.putLong("location_expire_time", appConfigRsp.e().longValue());
                editorEdit.putLong("location_refresh_interval_time", appConfigRsp.g().longValue());
                editorEdit.putInt("location_collected_switch", appConfigRsp.f());
                editorEdit.putInt("splash_show_time", appConfigRsp.C());
                Code(editorEdit, "splash_show_mode", appConfigRsp.S());
                editorEdit.putInt("splash_skip_area", appConfigRsp.F());
                if (com.huawei.openalliance.ad.utils.m.V(this.ay)) {
                    Code(editorEdit, "slogan_show_time", appConfigRsp.B());
                } else {
                    Code(editorEdit, "slogan_show_time", appConfigRsp.B(), 2000);
                }
                editorEdit.putLong("slogan_real_min_show_time", appConfigRsp.Z());
                editorEdit.putInt("splash_app_day_impfc", appConfigRsp.I());
                Code(editorEdit, "config_refresh_interval", appConfigRsp.D());
                editorEdit.putLong("config_refresh_last_time", System.currentTimeMillis());
                editorEdit.putString("global_switch", appConfigRsp.L());
                editorEdit.putLong("preload_splash_req_time_interval", appConfigRsp.b());
                editorEdit.putFloat(f12789v, (float) appConfigRsp.h());
                Code(editorEdit, f12785q, appConfigRsp.c());
                Code(editorEdit, f12786r, appConfigRsp.d());
                Code(editorEdit, Y, appConfigRsp.i());
                editorEdit.putString("test_country_code", appConfigRsp.j());
                V(editorEdit, appConfigRsp.k());
                Code(editorEdit, f12787s, appConfigRsp.l());
                Code(editorEdit, appConfigRsp.V());
                Code(editorEdit, "oaid_report_on_npa", appConfigRsp.m());
                Code(editorEdit, aj, appConfigRsp.n());
                Code(editorEdit, "splashInteractCloseEffectiveTime", appConfigRsp.o());
                Code(appConfigRsp.p());
                Code(editorEdit, "sha256", appConfigRsp.q());
                List<String> listA = appConfigRsp.a();
                if (!com.huawei.openalliance.ad.utils.ad.Code(listA)) {
                    editorEdit.putStringSet("def_broswer_pkg_list", new HashSet(listA));
                }
                editorEdit.commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(String str) {
        synchronized (this.aw) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    this.ar.edit().putString(f12788t, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(List<String> list) {
        synchronized (this.aw) {
            try {
                if (!com.huawei.openalliance.ad.utils.ad.Code(list)) {
                    this.ar.edit().putStringSet(aG, com.huawei.openalliance.ad.utils.ad.Code(list, true)).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(Set<String> set) {
        synchronized (this.aw) {
            try {
                SharedPreferences.Editor editorEdit = this.ar.edit();
                if (com.huawei.openalliance.ad.utils.ad.Code(set)) {
                    editorEdit.putStringSet(aF, null);
                } else {
                    editorEdit.putStringSet(aF, set);
                }
                editorEdit.commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Code(boolean z10) {
        synchronized (this.aw) {
            this.ar.edit().putBoolean("enable_user_info", z10).commit();
        }
    }

    public int D() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("cache_slogan_show_time_def", 0);
        }
        return i10;
    }

    public String E() {
        String strV;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                strV = map != null ? com.huawei.openalliance.ad.utils.ax.V(map.get("twistDesc")) : null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return strV;
    }

    public int F() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("splash_skip_area", 0);
        }
        return i10;
    }

    public void F(int i10) {
        synchronized (this.aw) {
            this.ar.edit().putInt("activate_notify_style", i10).commit();
        }
    }

    public int G() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("twistDegree")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 15 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int H() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("twistAcc")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 5 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int I() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("splash_show_mode", aq());
        }
        return i10;
    }

    public void I(int i10) {
        synchronized (this.aw) {
            SharedPreferences.Editor editorEdit = this.ar.edit();
            editorEdit.putInt(f12783o, i10);
            editorEdit.commit();
        }
    }

    public void I(long j10) {
        synchronized (this.aw) {
            this.ar.edit().putLong(f12771b, j10).commit();
        }
    }

    public void I(String str) {
        synchronized (this.aw) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    this.ar.edit().putString("global_switch", str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void I(boolean z10) {
        synchronized (this.aw) {
            this.ar.edit().putBoolean("full_screen_notify", z10).commit();
        }
    }

    public int J() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("proHeight")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 56 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int K() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("proTextSize")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 16 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int L() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(f12762a, 2000);
        }
        return i10;
    }

    public int M() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("proRadius")) : null;
                iIntValue = (numF == null || numF.intValue() <= 0) ? 36 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int N() {
        int iIntValue;
        synchronized (this.aw) {
            synchronized (this.aw) {
                try {
                    Map<String, String> map = this.au;
                    Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get(Q)) : null;
                    iIntValue = (numF == null || numF.intValue() < 0) ? 60 : numF.intValue();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return iIntValue;
    }

    public int O() {
        int iIntValue;
        synchronized (this.aw) {
            synchronized (this.aw) {
                try {
                    Map<String, String> map = this.au;
                    Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get(U)) : null;
                    iIntValue = (numF == null || numF.intValue() <= 0) ? 200 : numF.intValue();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return iIntValue;
    }

    public Map<String, String> P() {
        Map<String, String> map;
        synchronized (this.aw) {
            synchronized (this.aw) {
                try {
                    Map<String, String> map2 = this.au;
                    map = map2 != null ? (Map) com.huawei.openalliance.ad.utils.aa.V(map2.get(R), Map.class, new Class[0]) : null;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return map;
    }

    public Long Q() {
        Long lValueOf;
        synchronized (this.aw) {
            lValueOf = Long.valueOf(this.ar.getLong(f12764ab, 0L));
        }
        return lValueOf;
    }

    public int R() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(f12765ac, 0);
        }
        return i10;
    }

    public long S() {
        long jMax;
        synchronized (this.aw) {
            jMax = Math.max(this.ar.getLong("location_refresh_interval_time", 1800000L), 300000L);
        }
        return jMax;
    }

    public void S(int i10) {
        synchronized (this.aw) {
            this.ar.edit().putInt(f12769ag, i10).commit();
        }
    }

    public String T() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString(f12766ad, null);
        }
        return string;
    }

    public int U() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(f12767ae, 100);
        }
        return i10;
    }

    public int V() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("splash_show_time", 3000);
        }
        return i10;
    }

    public int V(Context context) {
        int iIntValue;
        synchronized (this.aw) {
            try {
                boolean zG = com.huawei.openalliance.ad.utils.w.g(context);
                iIntValue = zG ? 98 : 64;
                int i10 = zG ? 119 : 85;
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("proBotMargin")) : null;
                if (numF != null && numF.intValue() > 0 && numF.intValue() <= i10) {
                    iIntValue = numF.intValue();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public void V(int i10) {
        synchronized (this.aw) {
            this.ar.edit().putInt(f12762a, i10).commit();
        }
    }

    public void V(long j10) {
        synchronized (this.aw) {
            if (j10 > 0) {
                try {
                    this.ar.edit().putLong(f12764ab, j10).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public void V(String str) {
        synchronized (this.aw) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    this.ar.edit().putString(f12766ad, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void V(boolean z10) {
        synchronized (this.aw) {
            this.ar.edit().putBoolean(j, z10).commit();
        }
    }

    public String W() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString(f12768af, this.ax);
        }
        return string;
    }

    public boolean X() {
        boolean z10;
        synchronized (this.aw) {
            z10 = this.ar.getBoolean("full_screen_notify", true);
        }
        return z10;
    }

    public int Y() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("activate_notify_style", 0);
        }
        return i10;
    }

    public int Z() {
        int i10;
        synchronized (this.aw) {
            try {
                int i11 = 0;
                i10 = this.ar.getInt("splash_show_mode", 0);
                if (i10 == 0) {
                    int iAq = aq();
                    if (iAq != 1) {
                        i11 = iAq;
                    }
                    i10 = i11;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return i10;
    }

    public void Z(int i10) {
        synchronized (this.aw) {
            if (i10 > 0) {
                try {
                    this.ar.edit().putInt(f12765ac, i10).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public void Z(String str) {
        synchronized (this.aw) {
            try {
                if (!com.huawei.openalliance.ad.utils.ax.Code(str)) {
                    this.ar.edit().putString(f12768af, str).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void Z(boolean z10) {
        synchronized (this.aw) {
            this.ar.edit().putBoolean("auto_open_forbidden", z10).commit();
        }
    }

    public int a() {
        int i10;
        synchronized (this.aw) {
            try {
                int iD = 1 == I() ? D() : 2000;
                if (com.huawei.openalliance.ad.utils.m.V(this.ay)) {
                    iD = L();
                }
                i10 = this.ar.getInt("slogan_show_time", iD);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return i10;
    }

    public int aa() {
        synchronized (this.aw) {
            try {
                if (!cl.Code(this.ay).V()) {
                    return 0;
                }
                return this.ar.getInt("oaid_report_on_npa", 0);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public int ab() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(aj, 0) * 1000;
        }
        return i10;
    }

    public boolean ac() {
        boolean z10;
        synchronized (this.aw) {
            z10 = this.ar.getBoolean("auto_open_forbidden", false);
        }
        return z10;
    }

    public int ad() {
        synchronized (this.aw) {
            try {
                Integer numF = !com.huawei.openalliance.ad.utils.ai.Code(this.au) ? com.huawei.openalliance.ad.utils.ax.F(this.au.get("preRequest")) : null;
                if (numF == null) {
                    return 0;
                }
                return numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0021  */
    public boolean ae() {
        boolean z10;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get(X)) : null;
                if (numF != null) {
                    z10 = true;
                    if (numF.intValue() != 1) {
                        z10 = false;
                    }
                } else {
                    z10 = false;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    public long af() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong(f12771b, 0L);
        }
        return j10;
    }

    public int ag() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("splashInteractCloseEffectiveTime", 30);
        }
        return i10;
    }

    public String ah() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("shield_other_splash_fashion", "");
        }
        return string;
    }

    public Set<String> ai() {
        Set<String> stringSet;
        synchronized (this.aw) {
            stringSet = this.ar.getStringSet(aF, new HashSet());
        }
        return stringSet;
    }

    public boolean aj() {
        synchronized (this.aw) {
            try {
                if (!com.huawei.openalliance.ad.utils.m.V(this.ay)) {
                    return false;
                }
                ex.Code(Code, "isSingleMediaPlayerInstance, is tv");
                Set<String> stringSet = this.ar.getStringSet(aG, new HashSet());
                String strCode = com.huawei.openalliance.ad.utils.m.Code();
                if (!com.huawei.openalliance.ad.utils.ad.Code(stringSet) && !TextUtils.isEmpty(strCode)) {
                    return com.huawei.openalliance.ad.utils.ax.Code(stringSet, strCode.toUpperCase(Locale.ENGLISH));
                }
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public int ak() {
        int i10;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                i10 = 0;
                int iCode = (map == null || TextUtils.isEmpty(map.get("ipcFlag"))) ? 0 : com.huawei.openalliance.ad.utils.ax.Code(this.au.get("ipcFlag"), 0);
                if (iCode == 0 || iCode == 1) {
                    i10 = iCode;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return i10;
    }

    public String al() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("sha256", "");
        }
        return string;
    }

    public long b() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong("slogan_real_min_show_time", 300L);
        }
        return j10;
    }

    public int c() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("splash_app_day_impfc", 0);
        }
        return i10;
    }

    public int d() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("today_show_times", 0);
        }
        return i10;
    }

    public String e() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("today_date", "");
        }
        return string;
    }

    public boolean f() {
        boolean z10;
        synchronized (this.aw) {
            z10 = this.ar.getBoolean("enable_user_info", false);
        }
        return z10;
    }

    public boolean g() {
        boolean z10;
        synchronized (this.aw) {
            z10 = this.ar.getBoolean(j, true);
        }
        return z10;
    }

    public long h() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong("no_show_ad_time", 0L);
        }
        return j10;
    }

    public int i() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("config_refresh_interval", com.huawei.openalliance.ad.ppskit.constant.ct.f14572b);
        }
        return i10;
    }

    public long j() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong("config_refresh_last_time", 0L);
        }
        return j10;
    }

    public boolean k() {
        Integer numCode = com.huawei.openalliance.ad.utils.ay.Code(ap(), 1);
        return numCode != null && numCode.intValue() == 1;
    }

    public Set<String> l() {
        Set<String> stringSet;
        synchronized (this.aw) {
            stringSet = this.ar.getStringSet("def_broswer_pkg_list", com.huawei.openalliance.ad.constant.z.Code);
        }
        return stringSet;
    }

    public int m() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt(f12783o, 0);
        }
        return i10;
    }

    public long n() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong(f12785q, 30L);
        }
        return j10;
    }

    public long o() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getInt(f12787s, 60);
        }
        return j10;
    }

    public long p() {
        long j10;
        synchronized (this.aw) {
            j10 = this.ar.getLong(f12786r, 120L);
        }
        return j10;
    }

    public int q() {
        int i10;
        synchronized (this.aw) {
            i10 = this.ar.getInt("img_size_upper_limit", 52428800);
        }
        return i10;
    }

    public String r() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString(f12788t, null);
        }
        return string;
    }

    public float s() {
        float f10;
        synchronized (this.aw) {
            f10 = this.ar.getFloat(f12789v, 0.05f);
        }
        return f10;
    }

    public int t() {
        int i10;
        try {
            return ((Integer) SdkSpFunctionWrapper.class.getMethod("getAdsCoreSelection", null).invoke(null, null)).intValue();
        } catch (Throwable unused) {
            ex.V(Code, "function wrapper not found");
            int i11 = 1;
            if (!cl.V(this.ay) && cl.Code(this.ay).V()) {
                return 1;
            }
            synchronized (this.aw) {
                try {
                    String strCode = com.huawei.openalliance.ad.utils.bb.Code(this.ay, com.huawei.openalliance.ad.constant.w.bG);
                    if (!TextUtils.isEmpty(strCode)) {
                        if (com.huawei.openalliance.ad.constant.f.Z.equalsIgnoreCase(strCode)) {
                            i10 = 1;
                        } else if (com.huawei.openalliance.ad.constant.f.B.equalsIgnoreCase(strCode)) {
                            i10 = 0;
                        } else {
                            i10 = com.huawei.openalliance.ad.constant.f.C.equalsIgnoreCase(strCode) ? 2 : -1;
                        }
                        if (i10 != -1) {
                            return i10;
                        }
                    }
                    if (cl.V(this.ay) && !cl.Code(this.ay).V()) {
                        i11 = 0;
                    }
                    return this.ar.getInt(Y, i11);
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public String u() {
        String string;
        synchronized (this.aw) {
            string = this.ar.getString("test_country_code", "");
        }
        return string;
    }

    public int v() {
        int iIntValue;
        synchronized (this.aw) {
            synchronized (this.aw) {
                try {
                    Map<String, String> map = this.au;
                    Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get(f12790w)) : null;
                    iIntValue = (numF == null || numF.intValue() <= 0) ? 10 : numF.intValue();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        return iIntValue;
    }

    public int w() {
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("splashInteractCfg")) : null;
                if (numF != null && numF.intValue() >= 0 && numF.intValue() <= 4) {
                    return numF.intValue();
                }
                return 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String x() {
        String strV;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                strV = map != null ? com.huawei.openalliance.ad.utils.ax.V(map.get("clickDesc")) : null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return strV;
    }

    public int y() {
        int iIntValue;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                Integer numF = map != null ? com.huawei.openalliance.ad.utils.ax.F(map.get("clickExtraArea")) : null;
                iIntValue = (numF == null || numF.intValue() < 0 || numF.intValue() > 24) ? 3 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public String z() {
        String strV;
        synchronized (this.aw) {
            try {
                Map<String, String> map = this.au;
                strV = map != null ? com.huawei.openalliance.ad.utils.ax.V(map.get("swipeDesc")) : null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return strV;
    }
}
