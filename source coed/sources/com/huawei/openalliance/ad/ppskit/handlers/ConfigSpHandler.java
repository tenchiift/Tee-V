package com.huawei.openalliance.ad.ppskit.handlers;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.inner.TvAdFailedInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Location;
import com.huawei.openalliance.ad.ppskit.beans.metadata.SleepLightAllowPkgList;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.huawei.openalliance.ad.ppskit.constant.cu;
import com.huawei.openalliance.ad.ppskit.constant.cv;
import com.huawei.openalliance.ad.ppskit.jn;
import com.huawei.openalliance.ad.ppskit.jw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.t;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ConfigSpHandler extends h implements jw {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final String f15760t = "ConfigSp";
    private static final byte[] u = new byte[0];

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private static jw f15761v;

    public static class ServiceEnableAppList {
        List<String> apps = new ArrayList();
    }

    private ConfigSpHandler(Context context) {
        super(context);
        bl();
        bm();
        bn();
        bo();
        bp();
    }

    public static jw a(Context context) {
        return b(context);
    }

    private static jw b(Context context) {
        jw jwVar;
        synchronized (u) {
            try {
                if (f15761v == null) {
                    f15761v = new ConfigSpHandler(context);
                }
                jwVar = f15761v;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jwVar;
    }

    private void b(final String str, final String str2) {
        com.huawei.openalliance.ad.ppskit.utils.r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler.2
            @Override // java.lang.Runnable
            public void run() {
                jn jnVarA = jn.a(ConfigSpHandler.this.j);
                String strC = ay.c(t.a(ConfigSpHandler.this.j).a(ConfigSpHandler.this.j, ServerConfig.a(), str2, ServerConfig.c(), jnVarA.a(str, false)));
                if (TextUtils.isEmpty(strC)) {
                    lw.c(ConfigSpHandler.f15760t, "asyncServerUrl, grs return null or empty");
                    return;
                }
                String strB = jnVarA.b(str, false);
                String str3 = str + str2;
                synchronized (ConfigSpHandler.this.f15940f) {
                    ConfigSpHandler.this.f15939e.put(str3, strC + strB);
                }
                ConfigSpHandler.this.f15941g.edit().putString(str3, strC + strB).commit();
            }
        });
    }

    private void bl() {
        a(false);
    }

    private void bm() {
        synchronized (this.f15937c) {
            SharedPreferences sharedPreferencesB = b();
            boolean zA = a(sharedPreferencesB);
            lw.a(a(), "need reload openShowSceneList: %s", Boolean.valueOf(zA));
            if (this.f15946m == null || zA) {
                lw.a(a(), "reload openShowSceneList");
                this.f15946m = new ArrayList<>();
                try {
                    JSONArray jSONArray = new JSONArray(sharedPreferencesB.getString(cu.H, "[]"));
                    for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                        this.f15946m.add(Integer.valueOf(jSONArray.getInt(i10)));
                    }
                } catch (Throwable th2) {
                    lw.a(a(), "reload openShowSceneList err: %s", th2.getClass().getSimpleName());
                    lw.a(6, th2);
                }
            }
        }
    }

    private void bn() {
        synchronized (this.f15937c) {
            SharedPreferences sharedPreferencesB = b();
            boolean zA = a(sharedPreferencesB);
            lw.a(a(), "need reload showPlayModeList: %s", Boolean.valueOf(zA));
            if (this.f15947n == null || zA) {
                lw.a(a(), "reload showPlayModeList");
                this.f15947n = new ArrayList<>();
                try {
                    JSONArray jSONArray = new JSONArray(sharedPreferencesB.getString(cu.I, "[]"));
                    for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                        this.f15947n.add(Integer.valueOf(jSONArray.getInt(i10)));
                    }
                } catch (Throwable th2) {
                    lw.a(a(), "reload showPlayModeList err: %s", th2.getClass().getSimpleName());
                    lw.a(6, th2);
                }
            }
        }
    }

    private void bo() {
        synchronized (this.f15937c) {
            SharedPreferences sharedPreferencesB = b();
            boolean zA = a(sharedPreferencesB);
            lw.a(a(), "need reload adShowBrandList: %s", Boolean.valueOf(zA));
            if (this.f15948o == null || zA) {
                lw.a(a(), "reload adShowBrandList");
                this.f15948o = new ArrayList<>();
                try {
                    JSONArray jSONArray = new JSONArray(sharedPreferencesB.getString(cu.L, "[]"));
                    for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                        this.f15948o.add(jSONArray.getString(i10));
                    }
                } catch (Throwable th2) {
                    lw.a(a(), "reload adShowBrandList err: %s", th2.getClass().getSimpleName());
                    lw.a(6, th2);
                }
            }
        }
    }

    private void bp() {
        synchronized (this.f15937c) {
            SharedPreferences sharedPreferencesB = b();
            boolean zA = a(sharedPreferencesB);
            lw.a(a(), "need reload tvFailedList: %s", Boolean.valueOf(zA));
            if (this.f15949p == null || zA) {
                lw.a(a(), "reload tvFailedList");
                this.f15949p = new ArrayList<>();
                try {
                    this.f15950q = new JSONArray(sharedPreferencesB.getString(cu.N, "[]"));
                    for (int i10 = 0; i10 < this.f15950q.length(); i10++) {
                        this.f15949p.add((TvAdFailedInfo) bq.b(this.f15950q.getString(i10), TvAdFailedInfo.class, new Class[0]));
                    }
                } catch (Throwable th2) {
                    lw.a(a(), "reload adShowBrandList err: %s", th2.getClass().getSimpleName());
                    lw.a(6, th2);
                }
            }
        }
    }

    private int bq() {
        synchronized (this.f15937c) {
            try {
                Integer numF = !bv.a(e()) ? de.f(this.f15945l.get(cv.E)) : null;
                if (numF != null && numF.intValue() > 0) {
                    return numF.intValue();
                }
                return 10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void w(final String str) {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler.1
            @Override // java.lang.Runnable
            public void run() {
                m.a(ConfigSpHandler.this.j).d(str);
            }
        });
    }

    private String x(String str) {
        Map<String, String> mapE = e();
        if (bv.a(mapE)) {
            return null;
        }
        return mapE.get(str);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long A() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14603g, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String B() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14604h, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String C() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14605i, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int D() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.ai, 480);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String E() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aD, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String F() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aE, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String G() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aF, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String H() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aG, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean I() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = true;
            if (1 != b().getInt(cu.f14594ae, 1)) {
                z10 = false;
            }
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public Long J() {
        Long lValueOf;
        synchronized (this.f15937c) {
            lValueOf = Long.valueOf(b().getLong(cu.al, aw.fk));
        }
        return lValueOf;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String K() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aj, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long L() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.j, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String M() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.am, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean N() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = b().getBoolean(cu.an, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int O() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.ak, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean P() {
        return 1 == b().getInt(cu.f14620z, 0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public Integer Q() {
        Integer numValueOf;
        synchronized (this.f15937c) {
            numValueOf = Integer.valueOf(b().getInt(cu.T, 0));
        }
        return numValueOf;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long R() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.R, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int S() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.S, 2);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long T() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.U, 300L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int U() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.V, 300);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int V() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.X, 60);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int W() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.W, 12);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long X() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.Y, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int Y() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.Z, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String Z() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14590aa, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.h
    public String a() {
        return f15760t;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String a(String str, String str2) {
        String str3;
        String strD = a9.a.d(str, str2);
        synchronized (this.f15940f) {
            str3 = this.f15939e.get(strD);
        }
        if (!TextUtils.isEmpty(str3)) {
            b(str, str2);
            return str3;
        }
        jn jnVarA = jn.a(this.j);
        String strA = jnVarA.a(str, false);
        String strC = ay.c(t.a(this.j).a(this.j, ServerConfig.a(), str2, ServerConfig.c(), strA));
        if (lw.a()) {
            lw.a(f15760t, "app: %s service name: %s original url: %s server url from grs: %s", ServerConfig.a(), ServerConfig.c(), dp.a(strA), dp.a(strC));
        }
        if (TextUtils.isEmpty(strC)) {
            return null;
        }
        String strB = jnVarA.b(str, false);
        String strD2 = a9.a.d(strC, strB);
        synchronized (this.f15940f) {
            this.f15939e.put(strD, strC + strB);
        }
        return strD2;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void a(int i10) {
        synchronized (this.f15937c) {
            b().edit().putInt(cu.Z, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void a(TvAdFailedInfo tvAdFailedInfo) {
        if (tvAdFailedInfo == null) {
            return;
        }
        bp();
        if (this.f15949p == null) {
            this.f15949p = new ArrayList<>();
        }
        this.f15949p.add(tvAdFailedInfo);
        SharedPreferences.Editor editorEdit = b().edit();
        if (this.f15950q == null) {
            this.f15950q = new JSONArray();
        }
        this.f15950q.put(tvAdFailedInfo.toString());
        a(editorEdit, cu.N, this.f15950q.toString());
        editorEdit.commit();
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void a(Location location) {
        synchronized (this.f15938d) {
            c().edit().putString(cu.ap, com.huawei.openalliance.ad.ppskit.utils.j.a(bq.b(location), cw.c(this.j))).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void a(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putInt(cu.f14613r, num.intValue());
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void a(Long l10) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.al, l10);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    @SuppressLint({"ApplySharedPref"})
    public void a(String str, boolean z10) {
        synchronized (this.f15937c) {
            try {
                if (lw.a()) {
                    lw.a(f15760t, "updateServiceEnableApp packageName: %s enable: %s", str, Boolean.valueOf(z10));
                }
                SharedPreferences sharedPreferencesB = b();
                ServiceEnableAppList serviceEnableAppList = (ServiceEnableAppList) bq.b(sharedPreferencesB.getString(cu.f14610o, ""), ServiceEnableAppList.class, new Class[0]);
                if (serviceEnableAppList == null) {
                    serviceEnableAppList = new ServiceEnableAppList();
                }
                if (serviceEnableAppList.apps == null) {
                    serviceEnableAppList.apps = new ArrayList();
                }
                if (!z10) {
                    serviceEnableAppList.apps.remove(str);
                    w(str);
                } else if (!serviceEnableAppList.apps.contains(str)) {
                    serviceEnableAppList.apps.add(str);
                }
                lw.a(f15760t, "updateServiceEnableApp set size: %d content: %s", Integer.valueOf(serviceEnableAppList.apps.size()), serviceEnableAppList.apps);
                sharedPreferencesB.edit().putString(cu.f14610o, bq.b(serviceEnableAppList)).commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean a(long j) {
        if (j <= 0) {
            return true;
        }
        return o() * 60000 <= System.currentTimeMillis() - j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean a(String str) {
        List<String> list;
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (TextUtils.equals(str, com.huawei.openalliance.ad.ppskit.utils.n.c(this.j)) || TextUtils.equals(str, this.j.getPackageName())) {
            return true;
        }
        synchronized (this.f15937c) {
            try {
                String string = b().getString(cu.f14610o, "");
                lw.a(f15760t, "isAppEnabledPpsService - appList: %s", string);
                ServiceEnableAppList serviceEnableAppList = (ServiceEnableAppList) bq.b(string, ServiceEnableAppList.class, new Class[0]);
                if (serviceEnableAppList != null && (list = serviceEnableAppList.apps) != null) {
                    return list.contains(str);
                }
                return false;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int aA() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.D, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public Location aB() {
        Location location;
        synchronized (this.f15938d) {
            String string = c().getString(cu.ap, "");
            location = TextUtils.isEmpty(string) ? null : (Location) bq.b(com.huawei.openalliance.ad.ppskit.utils.j.b(string, cw.c(this.j)), Location.class, new Class[0]);
        }
        return location;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aC() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.M, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int aD() {
        int iIntValue;
        synchronized (this.f15937c) {
            try {
                Map<String, String> mapE = e();
                Integer numF = !bv.a(mapE) ? de.f(mapE.get("scheRefreshIntvl")) : null;
                iIntValue = (numF == null || numF.intValue() < 0) ? 24 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aE() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.as, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aF() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.at, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aG() {
        long j;
        synchronized (this.f15937c) {
            j = ((long) b().getInt(cu.O, 24)) * 3600000;
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aH() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString("sha256", "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aI() {
        long jLongValue;
        synchronized (this.f15937c) {
            try {
                Long lValueOf = 150L;
                Map<String, String> mapB = b(true);
                if (mapB != null && mapB.get(cv.f14626f) != null) {
                    lValueOf = Long.valueOf(de.a(mapB.get(cv.f14626f), 150L));
                }
                jLongValue = lValueOf.longValue() * 1048576;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jLongValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean aJ() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = b().getInt("support_sdk_server_gzip", 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aK() {
        long jLongValue;
        synchronized (this.f15937c) {
            try {
                Long lH = de.h(x(cv.f14636q));
                jLongValue = (lH == null || lH.longValue() <= 0) ? aw.bx : lH.longValue() * 86400000;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jLongValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int aL() {
        int i10;
        synchronized (this.f15937c) {
            i10 = !TextUtils.equals("0", x(cv.f14635p)) ? 1 : 0;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aM() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.av, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aN() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.ax, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aO() {
        String strX;
        synchronized (this.f15937c) {
            strX = x(cv.f14637r);
        }
        return strX;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean aP() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = !"0".equalsIgnoreCase(x(cv.f14631l));
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aQ() {
        long jIntValue;
        synchronized (this.f15937c) {
            try {
                Integer numF = de.f(x(cv.f14629i));
                jIntValue = (numF == null || numF.intValue() <= 0) ? aw.jF : ((long) numF.intValue()) * 1048576;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean aR() {
        boolean zEquals;
        synchronized (this.f15937c) {
            zEquals = "1".equals(b().getString(cu.aw, "0"));
        }
        return zEquals;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean aS() {
        boolean zEqualsIgnoreCase;
        synchronized (this.f15937c) {
            zEqualsIgnoreCase = "1".equalsIgnoreCase(x(cv.f14632m));
        }
        return zEqualsIgnoreCase;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int aT() {
        synchronized (this.f15937c) {
            try {
                Integer numF = !bv.a(e()) ? de.f(this.f15945l.get(cv.f14623c)) : null;
                if (numF != null && numF.intValue() >= 0 && numF.intValue() <= 100) {
                    return numF.intValue();
                }
                return 80;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aU() {
        String str;
        synchronized (this.f15937c) {
            try {
                Map<String, String> mapE = e();
                str = !bv.a(mapE) ? mapE.get(cu.aH) : "";
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aV() {
        long jLongValue;
        synchronized (this.f15937c) {
            try {
                Long lH = de.h(x(cu.aI));
                jLongValue = (lH == null || lH.longValue() <= 0) ? 86400000L : lH.longValue() * 3600000;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jLongValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aW() {
        long jLongValue;
        synchronized (this.f15937c) {
            try {
                Long lH = de.h(x(cu.aJ));
                jLongValue = (lH == null || lH.longValue() <= 0) ? 1800000L : lH.longValue() * 60000;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jLongValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aX() {
        String str;
        synchronized (this.f15937c) {
            try {
                str = aw.f14326kg;
                if (!bv.a(b(true))) {
                    str = this.f15945l.get(cv.A);
                }
                if (TextUtils.isEmpty(str)) {
                    str = aw.f14326kg;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean aY() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = false;
            if (!bv.a(e()) && de.b(this.f15945l.get(cv.f14630k), 1) == 0) {
                z10 = true;
            }
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long aZ() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.au, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int aa() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14591ab, 5);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int ab() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.A, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long ac() {
        long jLongValue;
        Long lH;
        synchronized (this.f15937c) {
            try {
                Long lValueOf = Long.valueOf(ct.f14581l);
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get("cacheRefreshIntvl") != null && (lH = de.h(this.f15945l.get("cacheRefreshIntvl"))) != null && lH.longValue() > 0) {
                    lValueOf = Long.valueOf(lH.longValue() * 1000);
                }
                jLongValue = lValueOf.longValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jLongValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public float ad() {
        float fFloatValue;
        synchronized (this.f15937c) {
            try {
                Float fValueOf = Float.valueOf(0.18f);
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14638s) != null) {
                    fValueOf = Float.valueOf(Float.parseFloat(this.f15945l.get(cv.f14638s)));
                }
                fFloatValue = fValueOf.floatValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return fFloatValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean ae() {
        boolean zBooleanValue;
        synchronized (this.f15937c) {
            try {
                Boolean boolValueOf = Boolean.TRUE;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14627g) != null) {
                    boolValueOf = Boolean.valueOf(Boolean.parseBoolean(this.f15945l.get(cv.f14627g)));
                }
                zBooleanValue = boolValueOf.booleanValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return zBooleanValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int af() {
        int iIntValue;
        synchronized (this.f15937c) {
            try {
                Integer numValueOf = 3000;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14628h) != null) {
                    numValueOf = Integer.valueOf(Integer.parseInt(this.f15945l.get(cv.f14628h)));
                }
                iIntValue = numValueOf.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long ag() {
        long jA;
        synchronized (this.f15937c) {
            try {
                Map<String, String> mapE = e();
                jA = (mapE == null || mapE.get(cv.f14634o) == null) ? 0L : de.a(this.f15945l.get(cv.f14634o), 0L) * 60000;
                if (jA <= 0) {
                    jA = 300000;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public List<String> ah() {
        List<String> list;
        synchronized (this.f15937c) {
            list = (List) bq.b(b().getString(cu.ar, ""), List.class, String.class);
        }
        return list;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int ai() {
        int iIntValue;
        synchronized (this.f15937c) {
            try {
                Integer numF = 30;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14624d) != null && ((numF = de.f(mapE.get(cv.f14624d))) == null || numF.intValue() <= 0)) {
                    numF = 30;
                }
                iIntValue = numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    public int aj() {
        int iIntValue;
        synchronized (this.f15937c) {
            try {
                Integer numF = 70;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14643y) != null && ((numF = de.f(mapE.get(cv.f14643y))) == null || numF.intValue() <= 0)) {
                    numF = 70;
                }
                iIntValue = numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long ak() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.aq, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String al() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.ay, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String am() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.aC, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long an() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.aB, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long ao() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.aA, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String ap() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.az, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aq() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(aw.f14279fa, aw.f14279fa);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String ar() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14592ac, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int as() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14593ad, 60);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int at() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.B, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int au() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.C, 12);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int av() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.E, 60);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String aw() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.J, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String ax() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.K, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String ay() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.G, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long az() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.F, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void b(int i10) {
        synchronized (this.f15937c) {
            b().edit().putInt(cu.D, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void b(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putLong(cu.Q, j);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void b(Integer num) {
        if (num != null) {
            synchronized (this.f15937c) {
                b().edit().putInt(cu.ai, num.intValue()).commit();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void b(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.f14604h, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int ba() {
        int iIntValue;
        Integer numF;
        synchronized (this.f15937c) {
            try {
                Map<String, String> mapE = e();
                iIntValue = (mapE == null || mapE.get(cv.j) == null || (numF = de.f(this.f15945l.get(cv.j))) == null || numF.intValue() < 0) ? 0 : numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int bb() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14589a, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public List<String> bc() {
        synchronized (this.f15937c) {
            try {
                String string = b().getString(cu.f14598b, "");
                if (de.a(string)) {
                    return null;
                }
                return (List) bq.b(string, List.class, String.class);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int bd() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14599c, 60);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int be() {
        synchronized (this.f15937c) {
            try {
                Integer numF = !bv.a(e()) ? de.f(this.f15945l.get(cv.f14621a)) : null;
                if (numF != null && numF.intValue() > 0) {
                    return numF.intValue();
                }
                return ct.f14579i;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int bf() {
        int iBq;
        int iIntValue;
        synchronized (this.f15937c) {
            try {
                Integer numF = !bv.a(e()) ? de.f(this.f15945l.get(cv.F)) : null;
                if (numF == null || numF.intValue() < 0) {
                    numF = 60;
                }
                if (numF.intValue() != 0 && numF.intValue() < (iBq = bq())) {
                    numF = Integer.valueOf(iBq);
                }
                iIntValue = numF.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iIntValue;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String bg() {
        String str;
        synchronized (this.f15937c) {
            try {
                str = !bv.a(e()) ? this.f15945l.get(cv.B) : null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public HashSet<String> bh() {
        HashSet<String> hashSet;
        synchronized (this.f15937c) {
            hashSet = (HashSet) b().getStringSet(cu.aK, new HashSet());
        }
        return hashSet;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long bi() {
        long jA;
        synchronized (this.f15937c) {
            try {
                jA = bv.a(e()) ? 200L : de.a(this.f15945l.get(cv.I), 200L);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return jA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int bj() {
        int iC;
        synchronized (this.f15937c) {
            try {
                iC = bv.a(e()) ? 10 : de.c(this.f15945l.get(cv.J), 10);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return iC;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean bk() {
        synchronized (this.f15937c) {
            try {
                if (bv.a(e())) {
                    return false;
                }
                return "1".equals(this.f15945l.get(cv.K));
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int c(int i10) {
        String str;
        synchronized (this.f15937c) {
            try {
                if (!bv.a(e())) {
                    String str2 = this.f15945l.get(cv.f14622b);
                    if (!de.a(str2)) {
                        String[] strArrSplit = str2.split(",");
                        if (!br.a(strArrSplit) && strArrSplit.length >= 2) {
                            Integer numF = 1;
                            if (3 == i10) {
                                str = strArrSplit[1];
                            } else {
                                if (2 == i10) {
                                    str = strArrSplit[0];
                                } else {
                                    lw.b(f15760t, "unknown trigger source");
                                }
                                if (numF != null && numF.intValue() > 0) {
                                    return numF.intValue();
                                }
                            }
                            numF = de.f(str);
                            if (numF != null) {
                                return numF.intValue();
                            }
                        }
                    }
                }
                return 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void c(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putLong(cu.f14595af, j);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void c(Integer num) {
        synchronized (this.f15937c) {
            try {
                SharedPreferences.Editor editorEdit = b().edit();
                if (num != null) {
                    editorEdit.putInt(cu.T, (num.intValue() == 0 || 1 == num.intValue()) ? num.intValue() : 0).commit();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void c(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.f14605i, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void c(boolean z10) {
        synchronized (this.f15937c) {
            b().edit().putBoolean(cu.an, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.h, com.huawei.openalliance.ad.ppskit.jw
    public long d() {
        return super.d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void d(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.f14596ag, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void d(Integer num) {
        int iIntValue;
        if (num == null) {
            return;
        }
        synchronized (this.f15937c) {
            try {
                SharedPreferences.Editor editorEdit = b().edit();
                if (num.intValue() != 1) {
                    iIntValue = num.intValue() == 2 ? num.intValue() : 2;
                }
                editorEdit.putInt(cu.S, iIntValue).commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void d(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.aj, str).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void e(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.f14597ah, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void e(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putLong(cu.U, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void e(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.am, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int f() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14600d, ct.f14572b);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void f(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.f14603g, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void f(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putInt(cu.V, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void f(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.f14590aa, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long g() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14601e, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void g(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.j, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void g(Integer num) {
        if (num == null || num.intValue() < 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putInt(cu.X, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void g(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putString(cu.ar, str);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void h(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.R, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void h(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putInt(cu.W, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void h(String str) {
        synchronized (this.f15937c) {
            try {
                List list = (List) bq.b(b().getString(cu.ar, ""), List.class, String.class);
                if (!br.a(list)) {
                    list.remove(str);
                }
                SharedPreferences.Editor editorEdit = b().edit();
                editorEdit.putString(cu.ar, bq.b(list));
                editorEdit.commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean h() {
        synchronized (this.f15937c) {
            try {
                boolean z10 = this.f15944k;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get("clctWifi") != null) {
                    if (TextUtils.equals("0", mapE.get("clctWifi"))) {
                        return false;
                    }
                    if (TextUtils.equals("1", mapE.get("clctWifi"))) {
                        return true;
                    }
                }
                return z10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void i(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.Y, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void i(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putInt(cu.f14591ab, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void i(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.ay, str);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean i() {
        synchronized (this.f15937c) {
            try {
                boolean z10 = this.f15944k;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get("clctDyncData") != null) {
                    if (TextUtils.equals("0", mapE.get("clctDyncData"))) {
                        return false;
                    }
                    if (TextUtils.equals("1", mapE.get("clctDyncData"))) {
                        return true;
                    }
                }
                return z10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void j(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            editorEdit.putLong(cu.aq, j);
            editorEdit.commit();
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0024 A[Catch: all -> 0x0022, TryCatch #0 {all -> 0x0022, blocks: (B:6:0x0006, B:8:0x000c, B:10:0x0013, B:12:0x001a, B:18:0x0028, B:19:0x0039, B:17:0x0024), top: B:23:0x0006 }] */
    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void j(Integer num) {
        int iIntValue;
        if (num == null) {
            return;
        }
        synchronized (this.f15937c) {
            try {
                if (num.intValue() != 0) {
                    iIntValue = (1 == num.intValue() || 3 == num.intValue() || 2 == num.intValue()) ? num.intValue() : 1;
                }
                b().edit().putInt(cu.A, iIntValue).commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void j(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.aC, str);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean j() {
        synchronized (this.f15937c) {
            try {
                boolean z10 = this.f15944k;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get("clctStatData") != null) {
                    if (TextUtils.equals("0", mapE.get("clctStatData"))) {
                        return false;
                    }
                    if (TextUtils.equals("1", mapE.get("clctStatData"))) {
                        return true;
                    }
                }
                return z10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void k(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.aB, Long.valueOf(j));
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void k(Integer num) {
        if (num == null || num.intValue() <= 0) {
            return;
        }
        synchronized (this.f15937c) {
            b().edit().putInt(cu.f14593ad, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void k(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.az, str);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean k() {
        synchronized (this.f15937c) {
            try {
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14640v) != null) {
                    if (TextUtils.equals("0", mapE.get(cv.f14640v))) {
                        return false;
                    }
                    TextUtils.equals("1", mapE.get(cv.f14640v));
                }
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void l(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.aA, Long.valueOf(j));
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void l(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, aw.f14279fa, str);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean l() {
        synchronized (this.f15937c) {
            try {
                boolean z10 = this.f15944k;
                Map<String, String> mapE = e();
                if (mapE != null && mapE.get(cv.f14642x) != null) {
                    if (TextUtils.equals("0", mapE.get(cv.f14642x))) {
                        return false;
                    }
                    if (TextUtils.equals("1", mapE.get(cv.f14642x))) {
                        return true;
                    }
                }
                return z10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean l(Integer num) {
        synchronized (this.f15937c) {
            try {
                bm();
                ArrayList<Integer> arrayList = this.f15946m;
                if (arrayList == null) {
                    return false;
                }
                return arrayList.contains(num);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void m(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.F, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void m(String str) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.f14592ac, str);
            editorEdit.apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean m() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = true;
            if (1 != b().getInt(cu.f14606k, 1)) {
                z10 = false;
            }
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean m(Integer num) {
        synchronized (this.f15937c) {
            try {
                bn();
                ArrayList<Integer> arrayList = this.f15947n;
                if (arrayList == null) {
                    return false;
                }
                return arrayList.contains(num);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int n() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14602f, 2);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void n(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.as, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean n(String str) {
        synchronized (this.f15943i) {
            try {
                SleepLightAllowPkgList sleepLightAllowPkgList = this.f15951r;
                if (sleepLightAllowPkgList == null) {
                    return false;
                }
                return sleepLightAllowPkgList.b(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long o() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14611p, aw.bJ);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void o(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.at, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean o(String str) {
        synchronized (this.f15937c) {
            try {
                bo();
                ArrayList<String> arrayList = this.f15948o;
                if (arrayList == null) {
                    return false;
                }
                return arrayList.contains(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int p() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14613r, 800);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void p(long j) {
        synchronized (this.f15937c) {
            SharedPreferences.Editor editorEdit = b().edit();
            a(editorEdit, cu.f14601e, Long.valueOf(j));
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void p(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.G, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int q() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.f14615t, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void q(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.ax, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void q(String str) {
        synchronized (this.f15937c) {
            b().edit().putString(cu.M, str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public int r() {
        int i10;
        synchronized (this.f15937c) {
            i10 = b().getInt(cu.u, 90) * 1440;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void r(long j) {
        synchronized (this.f15937c) {
            b().edit().putLong(cu.au, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void r(String str) {
        synchronized (this.f15937c) {
            b().edit().putString("sha256", str).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String s() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14618x, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void s(String str) {
        synchronized (this.f15937c) {
            try {
                b().edit().putString(cu.aw, new JSONObject(str).getString(cu.aw)).commit();
            } catch (Throwable th2) {
                lw.c(f15760t, "save analysisSwitch err: %s", th2.getClass().getSimpleName());
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public String t() {
        String string;
        synchronized (this.f15937c) {
            string = b().getString(cu.f14616v, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean t(String str) {
        synchronized (this.f15937c) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    Map<String, String> mapB = b(true);
                    if (!bv.a(mapB)) {
                        List<String> listA = de.a(mapB.get(cv.D), ",");
                        List<String> listA2 = de.a(mapB.get(cv.C), ",");
                        listA.contains(str);
                        return listA2.contains(str);
                    }
                }
                return false;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public List<TvAdFailedInfo> u() {
        bp();
        ArrayList arrayList = new ArrayList(this.f15949p);
        this.f15949p.clear();
        this.f15950q = null;
        a(b().edit(), cu.N, "");
        return arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public void u(String str) {
        synchronized (this.f15937c) {
            try {
                SharedPreferences.Editor editorEdit = b().edit();
                Map map = (Map) bq.b(str, Map.class, new Class[0]);
                if (!bv.a(map)) {
                    String str2 = (String) map.get(cu.aK);
                    if (!de.a(str2)) {
                        String[] strArrSplit = str2.trim().split(",");
                        HashSet hashSet = new HashSet();
                        hashSet.addAll(Arrays.asList(strArrSplit));
                        editorEdit.putStringSet(cu.aK, hashSet).commit();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public float v(String str) {
        float fMin;
        synchronized (this.f15937c) {
            try {
                fMin = Math.min(Math.max(!bv.a(e()) ? de.a(this.f15945l.get(str), 1.0f) : 1.0f, 0.0f), 1.0f);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return fMin;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public boolean v() {
        boolean z10;
        synchronized (this.f15937c) {
            z10 = b().getBoolean(cu.f14619y, true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long w() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.Q, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long x() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14595af, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long y() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14596ag, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.jw
    public long z() {
        long j;
        synchronized (this.f15937c) {
            j = b().getLong(cu.f14597ah, 0L);
        }
        return j;
    }
}
