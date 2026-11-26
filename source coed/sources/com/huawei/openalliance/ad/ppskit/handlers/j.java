package com.huawei.openalliance.ad.ppskit.handlers;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ExSplashCacheBlockList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ExsplashUndismissList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageAppWhiteList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageWebBlackList;
import com.huawei.openalliance.ad.ppskit.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.ey;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.og;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cp;
import com.huawei.openalliance.ad.ppskit.utils.cz;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.io.File;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class j {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f15958q = "HiAd_sp_";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final String f15959r = "HiAdSharedPreferences";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final byte[] f15961b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final byte[] f15962c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final byte[] f15963d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected final byte[] f15964e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected final String f15966g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected final String f15967h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected Context f15968i;
    protected LandpageAppWhiteList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected ExsplashUndismissList f15969k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected ExSplashCacheBlockList f15970l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected LandpageWebBlackList f15971m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected boolean f15972n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected String f15973o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected String f15974p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private final String f15975s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private final String f15976t;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final byte[] f15960a = new byte[0];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected final byte[] f15965f = new byte[0];
    private Map<String, Map<String, String>> u = new HashMap();

    public j(Context context) {
        byte[] bArr = new byte[0];
        this.f15961b = bArr;
        byte[] bArr2 = new byte[0];
        this.f15962c = bArr2;
        byte[] bArr3 = new byte[0];
        this.f15963d = bArr3;
        byte[] bArr4 = new byte[0];
        this.f15964e = bArr4;
        this.f15972n = true;
        this.f15968i = com.huawei.openalliance.ad.ppskit.utils.ah.f(context.getApplicationContext());
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f15968i.getFilesDir());
        String str = File.separator;
        this.f15966g = androidx.transition.j.g(sb2, str, com.huawei.openalliance.ad.constant.w.f13358i, str, "sp.config");
        this.f15975s = this.f15968i.getFilesDir() + str + com.huawei.openalliance.ad.constant.w.f13358i + str + "exsplash.config";
        this.f15976t = this.f15968i.getFilesDir() + str + com.huawei.openalliance.ad.constant.w.f13358i + str + "exsplashCacheBlock.config";
        this.f15967h = this.f15968i.getFilesDir() + str + com.huawei.openalliance.ad.constant.w.f13358i + str + "black.config";
        this.f15972n = s.a(this.f15968i).c();
        synchronized (bArr) {
            this.j = new LandpageAppWhiteList();
        }
        synchronized (bArr4) {
            this.f15971m = new LandpageWebBlackList();
        }
        synchronized (bArr2) {
            this.f15969k = new ExsplashUndismissList();
        }
        synchronized (bArr3) {
            this.f15970l = new ExSplashCacheBlockList();
        }
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.1
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(j.this.f15966g);
                if (serializableA == null || !(serializableA instanceof LandpageAppWhiteList)) {
                    return;
                }
                synchronized (j.this.f15961b) {
                    j.this.j = (LandpageAppWhiteList) serializableA;
                }
            }
        });
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.2
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(j.this.f15967h);
                if (serializableA == null || !(serializableA instanceof LandpageWebBlackList)) {
                    return;
                }
                synchronized (j.this.f15964e) {
                    j.this.f15971m = (LandpageWebBlackList) serializableA;
                }
            }
        });
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.3
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(j.this.f15975s);
                if (serializableA == null || !(serializableA instanceof ExsplashUndismissList)) {
                    return;
                }
                synchronized (j.this.f15962c) {
                    j.this.f15969k = (ExsplashUndismissList) serializableA;
                }
            }
        });
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.4
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(j.this.f15976t);
                if (serializableA == null || !(serializableA instanceof ExSplashCacheBlockList)) {
                    return;
                }
                synchronized (j.this.f15963d) {
                    j.this.f15970l = (ExSplashCacheBlockList) serializableA;
                }
            }
        });
    }

    private Map<String, String> a(String str, boolean z10) {
        if (TextUtils.isEmpty(str)) {
            return new HashMap();
        }
        synchronized (this.f15960a) {
            try {
                if (!bv.a(this.u) && !bv.a(this.u.get(str)) && !z10) {
                    return this.u.get(str);
                }
                Map<String, String> map = (Map) bq.b(a(str).getString(ey.I, ""), Map.class, new Class[0]);
                if (!bv.a(map)) {
                    this.u.put(str, map);
                }
                return map;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void a(SharedPreferences.Editor editor, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("trustAppList", jSONObject);
            if (!ay.b(this.f15968i)) {
                a(editor, ey.aS, jSONObject2.toString());
                return;
            }
            SharedPreferences.Editor editorEdit = a(this.f15968i.getPackageName()).edit();
            a(editorEdit, ey.aS, jSONObject2.toString());
            editorEdit.commit();
        } catch (JSONException unused) {
            lw.d(a(), "putTrustAppList JSONException");
        }
    }

    private void a(SharedPreferences.Editor editor, String str, Integer num, int i10) {
        if (num != null) {
            editor.putInt(str, num.intValue());
        } else {
            editor.putInt(str, i10);
        }
    }

    private void a(SharedPreferences.Editor editor, String str, String str2) {
        if (str2 != null) {
            editor.putString(str, str2);
        }
    }

    private void a(String str, Object obj) {
        if (obj == null) {
            lw.a(a(), "allowed video codec is null");
            return;
        }
        String string = obj.toString();
        String strE = e(str);
        if (de.a(strE)) {
            lw.a(a(), "support video codec is null");
            return;
        }
        ArrayList arrayList = new ArrayList();
        if (!TextUtils.isEmpty(string)) {
            String[] strArrSplit = string.split("\\|");
            if (strArrSplit.length != 0) {
                for (String str2 : strArrSplit) {
                    if (strE.contains(str2)) {
                        lw.a(a(), "support video codec: %s", str2);
                        arrayList.add(str2);
                    }
                }
            }
        }
        cp.a(this.f15968i).a(arrayList);
    }

    private void b(SharedPreferences.Editor editor, String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        if (TextUtils.isEmpty(str2)) {
            editor.remove(ey.I);
            this.u.remove(str);
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(str2);
            a(editor, ey.I, jSONObject.toString());
            Map<String, String> map = (Map) bq.b(jSONObject.toString(), Map.class, new Class[0]);
            if (!bv.a(map)) {
                this.u.put(str, map);
            }
            a(str, jSONObject.get(aw.fT));
        } catch (JSONException unused) {
            lw.d(a(), "putConfigMap JSONException");
        }
    }

    private String e(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.f14899ag, "");
        }
        return !de.a(string) ? string : f(str);
    }

    private String f(String str) {
        lw.a(a(), "put support video codec");
        int codecCount = MediaCodecList.getCodecCount();
        HashSet hashSet = new HashSet();
        for (int i10 = 0; i10 < codecCount; i10++) {
            MediaCodecInfo codecInfoAt = MediaCodecList.getCodecInfoAt(i10);
            if (codecInfoAt.isEncoder()) {
                hashSet.addAll(Arrays.asList(codecInfoAt.getSupportedTypes()));
            }
        }
        String strA = de.a(new ArrayList(hashSet), ",");
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putString(ey.f14899ag, strA);
            editorEdit.commit();
        }
        return strA;
    }

    public int a(String str, String str2, int i10) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, false);
                if (mapA == null) {
                    return i10;
                }
                return de.c(mapA.get(str2), i10);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public long a(String str, String str2, long j) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, false);
                if (mapA == null) {
                    return j;
                }
                return de.a(mapA.get(str2), j);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public SharedPreferences a(String str) {
        return this.f15968i.getSharedPreferences(f15958q + str, 4);
    }

    public abstract String a();

    public String a(String str, String str2, String str3) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, false);
                if (mapA != null) {
                    String str4 = mapA.get(str2);
                    if (!de.a(str4)) {
                        str3 = str4;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str3;
    }

    public void a(SharedPreferences.Editor editor, String str, Integer num) {
        if (num != null) {
            editor.putInt(str, num.intValue());
        }
    }

    @SuppressLint({"ApplySharedPref"})
    public void a(String str, AppConfigRsp appConfigRsp, boolean z10) {
        synchronized (this.f15960a) {
            try {
                SharedPreferences.Editor editorEdit = a(str).edit();
                Integer numR = appConfigRsp.R();
                if (numR != null && numR.intValue() > 0) {
                    a(editorEdit, ey.f14907c, numR);
                }
                a(editorEdit, ey.f14908d, appConfigRsp.r());
                a(editorEdit, ey.f14909e, appConfigRsp.s());
                a(editorEdit, ey.f14910f, appConfigRsp.u());
                editorEdit.putString(ey.f14914k, appConfigRsp.b(d(str)));
                editorEdit.putString(ey.f14912h, appConfigRsp.v());
                editorEdit.putInt(ey.f14913i, appConfigRsp.c(b(str)));
                editorEdit.putInt(ey.j, appConfigRsp.d(c(str)));
                editorEdit.putLong(ey.f14918o, appConfigRsp.c());
                editorEdit.putLong(ey.f14900ah, System.currentTimeMillis());
                a(editorEdit, ey.ai, appConfigRsp.q());
                a(editorEdit, ey.f14911g, appConfigRsp.m());
                a(editorEdit, "landpage_app_prompt", appConfigRsp.p());
                editorEdit.putLong(ey.am, appConfigRsp.y());
                editorEdit.putInt(ey.an, appConfigRsp.b());
                editorEdit.putInt(ey.au, appConfigRsp.f());
                a(editorEdit, z10 ? ey.at : ey.as, appConfigRsp.g());
                editorEdit.putInt("splash_skip_area", appConfigRsp.h());
                if (com.huawei.openalliance.ad.ppskit.utils.ah.z(this.f15968i)) {
                    a(editorEdit, ey.ap, appConfigRsp.e());
                } else {
                    a(editorEdit, ey.ap, appConfigRsp.e(), 2000);
                }
                editorEdit.putLong(ey.ar, appConfigRsp.d());
                editorEdit.putInt(ey.an, appConfigRsp.b());
                editorEdit.putLong(ey.S, appConfigRsp.E().longValue());
                editorEdit.putLong(ey.T, appConfigRsp.G().longValue());
                editorEdit.putInt(ey.U, appConfigRsp.F());
                a(editorEdit, ey.aD, appConfigRsp.H());
                a(editorEdit, ey.aH, appConfigRsp.L());
                editorEdit.putString(ey.L, appConfigRsp.X());
                b(editorEdit, str, appConfigRsp.W());
                ConfigSpHandler.a(this.f15968i).u(appConfigRsp.W());
                editorEdit.putString(ey.O, appConfigRsp.Y());
                a(editorEdit, ey.P, appConfigRsp.Z());
                a(editorEdit, "support_sdk_server_gzip", appConfigRsp.aa());
                a(editorEdit, ey.f14893aa, appConfigRsp.ac());
                a(editorEdit, ey.f14895ac, appConfigRsp.ad());
                a(editorEdit, ey.f14896ad, appConfigRsp.ae());
                a(editorEdit, ey.f14897ae, appConfigRsp.af());
                a(editorEdit, ey.f14898af, appConfigRsp.ag());
                a(editorEdit, ey.f14894ab, appConfigRsp.ah());
                a(editorEdit, appConfigRsp.a());
                a(editorEdit, ey.aT, appConfigRsp.ai());
                a(editorEdit, "sha256", appConfigRsp.ak());
                a(editorEdit, ey.aW, appConfigRsp.al());
                a(editorEdit, ey.aV, appConfigRsp.am());
                a(editorEdit, ey.f14903bb, appConfigRsp.aq());
                List<String> listB = appConfigRsp.B();
                if (br.a(listB)) {
                    editorEdit.putStringSet("scheme_info", null);
                } else {
                    editorEdit.putStringSet("scheme_info", new HashSet(listB));
                }
                synchronized (this.f15961b) {
                    try {
                        Serializable serializableA = cz.a(this.f15966g);
                        if (serializableA != null && (serializableA instanceof LandpageAppWhiteList)) {
                            this.j = (LandpageAppWhiteList) serializableA;
                        }
                        this.j.a(appConfigRsp.n());
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                synchronized (this.f15964e) {
                    this.f15971m.a(appConfigRsp.z());
                }
                synchronized (this.f15962c) {
                    this.f15969k.a(appConfigRsp.N());
                }
                synchronized (this.f15963d) {
                    this.f15970l.a(appConfigRsp.P());
                }
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.5
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (j.this.f15961b) {
                            j jVar = j.this;
                            cz.a(jVar.j, jVar.f15966g);
                        }
                    }
                });
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.6
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (j.this.f15964e) {
                            j jVar = j.this;
                            cz.a(jVar.f15971m, jVar.f15967h);
                        }
                    }
                });
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.7
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (j.this.f15962c) {
                            j jVar = j.this;
                            cz.a(jVar.f15969k, jVar.f15975s);
                        }
                    }
                });
                com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.j.8
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (j.this.f15963d) {
                            j jVar = j.this;
                            cz.a(jVar.f15970l, jVar.f15976t);
                        }
                    }
                });
                List<String> listW = appConfigRsp.w();
                if (!br.a(listW)) {
                    editorEdit.putStringSet(ey.ao, new HashSet(listW));
                }
                editorEdit.commit();
                og.a(this.f15968i).a(str);
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    public boolean a(String str, String str2, boolean z10) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, false);
                if (mapA != null) {
                    String str3 = mapA.get(str2);
                    if (!de.a(str3)) {
                        z10 = "1".equals(str3);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    public int b(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14913i, aw.cn);
        }
        return i10;
    }

    public int b(String str, String str2, int i10) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, true);
                if (mapA == null) {
                    return i10;
                }
                return de.c(mapA.get(str2), i10);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public long b(String str, String str2, long j) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, true);
                if (mapA == null) {
                    return j;
                }
                return de.a(mapA.get(str2), j);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public SharedPreferences b() {
        try {
            return this.f15968i.getSharedPreferences(f15959r, 4);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("getPreferences er: ", a(), th2);
            return null;
        }
    }

    public String b(String str, String str2, String str3) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, true);
                if (mapA != null) {
                    String str4 = mapA.get(str2);
                    if (!de.a(str4)) {
                        str3 = str4;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str3;
    }

    public boolean b(String str, String str2, boolean z10) {
        synchronized (this.f15960a) {
            try {
                Map<String, String> mapA = a(str, true);
                if (mapA != null) {
                    String str3 = mapA.get(str2);
                    if (!de.a(str3)) {
                        z10 = "1".equals(str3);
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    public int c(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.j, 52428800);
        }
        return i10;
    }

    public String d(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.f14914k, null);
        }
        return string;
    }
}
