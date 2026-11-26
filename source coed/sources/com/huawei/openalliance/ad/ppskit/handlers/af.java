package com.huawei.openalliance.ad.ppskit.handlers;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.beans.metadata.App;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ExSplashCacheBlockList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ExsplashUndismissList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.FlowControl;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageAppWhiteList;
import com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageWebBlackList;
import com.huawei.openalliance.ad.ppskit.beans.server.AppConfigRsp;
import com.huawei.openalliance.ad.ppskit.constant.as;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.bc;
import com.huawei.openalliance.ad.ppskit.constant.bd;
import com.huawei.openalliance.ad.ppskit.constant.ct;
import com.huawei.openalliance.ad.ppskit.constant.dj;
import com.huawei.openalliance.ad.ppskit.constant.ey;
import com.huawei.openalliance.ad.ppskit.constant.fp;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cz;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.df;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class af extends j implements kl {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f15815q = "SpHandler";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static kl f15816r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final byte[] f15817s = new byte[0];

    private af(Context context) {
        super(context);
    }

    public static kl a(Context context) {
        return b(context);
    }

    private void a(SharedPreferences.Editor editor) {
        editor.remove(ey.K).commit();
    }

    private void a(String str, SharedPreferences.Editor editor) {
        editor.putInt(ey.K, com.huawei.openalliance.ad.ppskit.utils.n.m(this.f15968i, str)).commit();
    }

    private static kl b(Context context) {
        kl klVar;
        synchronized (f15817s) {
            try {
                if (f15816r == null) {
                    f15816r = new af(context);
                }
                klVar = f15816r;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return klVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean A(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getInt(ey.f14911g, 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean A(String str, String str2) {
        return c(str, str2, 30);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean B(String str) {
        synchronized (this.f15961b) {
            try {
                LandpageAppWhiteList landpageAppWhiteList = this.j;
                if (landpageAppWhiteList == null) {
                    return true;
                }
                return landpageAppWhiteList.b(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean C(String str) {
        synchronized (this.f15964e) {
            try {
                LandpageWebBlackList landpageWebBlackList = this.f15971m;
                if (landpageWebBlackList == null) {
                    return false;
                }
                return landpageWebBlackList.b(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean D(String str) {
        synchronized (this.f15962c) {
            try {
                ExsplashUndismissList exsplashUndismissList = this.f15969k;
                if (exsplashUndismissList == null) {
                    return true;
                }
                return exsplashUndismissList.b(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean E(String str) {
        synchronized (this.f15963d) {
            try {
                ExSplashCacheBlockList exSplashCacheBlockList = this.f15970l;
                if (exSplashCacheBlockList == null) {
                    return false;
                }
                return exSplashCacheBlockList.b(str);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean F(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getInt("landpage_app_prompt", 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long G(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.am, ct.f14581l);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Set<String> H(String str) {
        Set<String> stringSet;
        synchronized (this.f15960a) {
            stringSet = a(str).getStringSet("scheme_info", bd.f14382a);
        }
        return stringSet;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int I(String str) {
        Integer numA = df.a(m(str), 8);
        if (numA != null) {
            return numA.intValue();
        }
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Set<String> J(String str) {
        Set<String> stringSet;
        synchronized (this.f15960a) {
            stringSet = a(str).getStringSet(ey.ao, bc.f14378a);
        }
        return stringSet;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean K(String str) {
        Integer numA = df.a(m(str), 1);
        return numA != null && numA.intValue() == 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int L(String str) {
        int iAb;
        synchronized (this.f15960a) {
            try {
                if (a(str).contains(ey.aK) && (iAb = ab(str)) > 0) {
                    return iAb;
                }
                int iN = N(str);
                return a(str).getInt(ey.ap, (1 == iN || 4 == iN || 5 == iN) ? O(str) : 2000);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long M(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.ar, 300L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int N(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.as, 2);
        }
        return i10;
    }

    public int O(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aq, 5000);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int P(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt("splash_skip_area", 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int Q(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.au, 3000);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String R(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aw, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String S(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.ax, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String T(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.ay, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean U(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.az, true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int V(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.K, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long W(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.aC, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean X(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = true;
            if (1 != a(str).getInt(ey.aD, 1)) {
                z10 = false;
            }
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String Y(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aE, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int Z(String str) {
        synchronized (this.f15960a) {
            try {
                int i10 = a(str).getInt(ey.aH, 50);
                if (i10 > 0) {
                    return i10;
                }
                return 50;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int a(Context context, String str) {
        boolean zM = ay.m(context);
        int i10 = zM ? 98 : 64;
        int i11 = zM ? 119 : 85;
        int iA = a(str, as.Y, i10);
        return (iA <= 0 || iA > i11) ? i10 : iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.j
    public String a() {
        return f15815q;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(int i10, String str) {
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putInt(ey.ak, i10);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(long j, String str) {
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putLong(ey.aj, j);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.an, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14915l, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.handlers.j, com.huawei.openalliance.ad.ppskit.kl
    @SuppressLint({"ApplySharedPref"})
    public void a(String str, AppConfigRsp appConfigRsp, boolean z10) {
        super.a(str, appConfigRsp, z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(String str, Integer num) {
        if (num == null) {
            return;
        }
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            a(editorEdit, ey.aH, num);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    @SuppressLint({"ApplySharedPref"})
    public void a(String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        synchronized (this.f15960a) {
            this.f15973o = str2;
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putString(ey.f14892a, str2);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(String str, String str2, FlowControl flowControl) {
        String str3;
        String str4;
        if (de.a(str2) || flowControl == null) {
            str3 = f15815q;
            str4 = "fc para null";
        } else {
            String strB = bq.b(flowControl);
            if (!de.a(strB)) {
                lw.b(f15815q, "fc para:%s", strB);
                synchronized (this.f15960a) {
                    a(str).edit().putString(str2, strB).commit();
                }
                return;
            }
            str3 = f15815q;
            str4 = "fc to json failed";
        }
        lw.b(str3, str4);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void a(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.az, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aA(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aJ, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aB(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.J, -1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aC(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.L, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aD(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.M, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aE(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.N, -1);
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0059  */
    @Override // com.huawei.openalliance.ad.ppskit.kl
    public List<App> aF(String str) {
        ArrayList arrayList;
        synchronized (this.f15960a) {
            try {
                String string = a(str).getString(ey.O, "");
                if (TextUtils.isEmpty(string)) {
                    arrayList = null;
                } else {
                    HashSet hashSet = new HashSet();
                    String[] strArrSplit = string.split(",");
                    int length = strArrSplit.length;
                    if (length > 0) {
                        for (int i10 = 0; i10 < length; i10++) {
                            if (!TextUtils.isEmpty(strArrSplit[i10])) {
                                App app = new App(this.f15968i, strArrSplit[i10]);
                                if (!TextUtils.isEmpty(app.a())) {
                                    hashSet.add(app);
                                }
                            }
                        }
                    }
                    if (hashSet.size() > 0) {
                        arrayList = new ArrayList();
                        arrayList.addAll(hashSet);
                    } else {
                        arrayList = null;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aG(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getInt(ey.P, 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aH(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.A, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aI(String str) {
        return !TextUtils.equals(a(str, as.C, "1"), "0");
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aJ(String str) {
        int iA = a(str, as.D, 1440);
        if (iA <= 0) {
            return 1440;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aK(String str) {
        String strA = a(str, as.E, "");
        if (TextUtils.equals(strA, "1")) {
            return true;
        }
        if (TextUtils.equals(strA, "0")) {
            return false;
        }
        if (TextUtils.equals(strA, "2")) {
            return s.b(this.f15968i);
        }
        return TextUtils.equals(strA, "3") ? !s.b(this.f15968i) : s.a(this.f15968i).c();
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aL(String str) {
        int iA = a(str, as.F, 5);
        if (iA <= 0) {
            return 5;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aM(String str) {
        int iA = a(str, as.G, -1);
        if (iA >= 0 && iA <= 4) {
            return iA;
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aN(String str) {
        String strA = a(str, as.H, (String) null);
        if (strA != null) {
            return de.e(strA);
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aO(String str) {
        int iA = a(str, as.I, 3);
        if (iA < 0 || iA > 24) {
            return 3;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aP(String str) {
        String strA = a(str, as.f14193ad, (String) null);
        if (strA != null) {
            return de.e(strA);
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aQ(String str) {
        int iA = a(str, as.f14194ae, 100);
        if (iA <= 0) {
            return 100;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aR(String str) {
        String strA = a(str, as.f14192ac, (String) null);
        if (strA != null) {
            return de.e(strA);
        }
        return null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aS(String str) {
        int iA = a(str, as.f14191ab, 15);
        if (iA <= 0) {
            return 15;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aT(String str) {
        int iA = a(str, as.f14190aa, 5);
        if (iA <= 0) {
            return 5;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aU(String str) {
        int iA = a(str, as.Z, 56);
        if (iA <= 0) {
            return 56;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aV(String str) {
        int iA = a(str, as.X, 16);
        if (iA <= 0) {
            return 16;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aW(String str) {
        int iA = a(str, as.W, 36);
        if (iA <= 0) {
            return 36;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aX(String str) {
        synchronized (this.f15960a) {
            try {
                boolean zC = s.a(this.f15968i).c();
                boolean zB = ay.b(this.f15968i);
                boolean zB2 = s.b(this.f15968i);
                if (zC && !zB2 && !zB) {
                    return a(str).getBoolean(ey.B, false) ? "1" : "0";
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aY(String str) {
        int iA = a(str, as.V, 30);
        if (iA <= 0) {
            return 30;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aZ(String str) {
        int iA = a(str, "scheRefreshIntvl", 24);
        if (iA < 0) {
            return 24;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String aa(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aI, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ab(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aK, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ac(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aL, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ad(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.at, 2);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean ae(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.aM, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Integer af(String str) {
        Integer numValueOf;
        synchronized (this.f15960a) {
            numValueOf = Integer.valueOf(a(str).getInt(ey.aN, 100));
        }
        return numValueOf;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ag(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aO, 480);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String ah(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aP, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ai(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aQ, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int aj(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aR, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean ak(String str) {
        synchronized (this.f15960a) {
            try {
                return a(str).getInt(ey.U, 0) == 1;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long al(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.S, 1800000L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long am(String str) {
        long jMax;
        synchronized (this.f15960a) {
            jMax = Math.max(a(str).getLong(ey.T, 1800000L), 300000L);
        }
        return jMax;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Integer an(String str) {
        Integer numValueOf;
        synchronized (this.f15960a) {
            numValueOf = Integer.valueOf(a(str).getInt("consent_result_status", -1));
        }
        return numValueOf;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String ao(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString("consented_dsp", null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long ap(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.Z, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aq(String str) {
        return a(str, as.f14211s, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean ar(String str) {
        return a(str, as.f14212t, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int as(String str) {
        int iA = a(str, as.u, 60);
        if (iA <= 0) {
            return 60;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int at(String str) {
        return Math.max(0, Math.min(a(str, as.f14213v, 20), 50));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean au(String str) {
        return a(str, "clctWifi", this.f15972n);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean av(String str) {
        return a(str, "clctStatData", this.f15972n);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean aw(String str) {
        return a(str, "clctDyncData", this.f15972n);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long ax(String str) {
        long jA = a(str, "cacheRefreshIntvl", 600L);
        return (jA > 0 ? jA : 600L) * 1000;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long ay(String str) {
        long jA = a(str, as.B, 840L);
        if (jA <= 0) {
            jA = 600;
        }
        return jA * 60000;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean az(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.W, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void b(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.f14917n, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void b(String str, long j) {
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putLong(ey.f14900ah, j);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void b(String str, Integer num) {
        if (num == null || num.intValue() < 0) {
            return;
        }
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.aN, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void b(String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        synchronized (this.f15960a) {
            this.f15974p = str2;
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putString(ey.f14901b, str2);
            editorEdit.commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void b(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.aM, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bA(String str) {
        return !TextUtils.equals(b(str, as.f14205m, "1"), "0");
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bB(String str) {
        return b(str, as.f14204l, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bC(String str) {
        return b(str, as.f14203k, true);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bD(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aS, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bE(String str) {
        return b(str, as.j, "");
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bF(String str) {
        synchronized (this.f15960a) {
            try {
                if (!this.f15972n) {
                    return 0;
                }
                return a(str).getInt(ey.aT, 0);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bG(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.Y, true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bH(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.f14928z, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bI(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString("sha256", "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bJ(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.f14922s, false);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bK(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getInt("support_sdk_server_gzip", 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bL(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getInt(ey.R, 0) == 1;
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bM(String str) {
        int iA = a(str, as.O, 20);
        if (iA <= 0) {
            return 20;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bN(String str) {
        int iA = a(str, as.N, 0);
        if (iA <= 0) {
            return 0;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bO(String str) {
        String strA = a(str, as.M, aw.f14317jg);
        return de.a(strA) ? aw.f14317jg : strA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bP(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean(ey.f14919p, true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bQ(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aV, 30);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bR(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aW, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bS(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aU, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bT(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14905bd, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bU(String str) {
        return a(str, as.L, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bV(String str) {
        return a(str, as.K, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bW(String str) {
        long jA = a(str, as.J, 20L);
        return (jA >= 0 ? jA : 20L) * 1000;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bX(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14920q, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bY(String str) {
        return !TextUtils.equals("1", String.valueOf(b(str, as.f14202i, 0)));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bZ(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.aX, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ba(String str) {
        int iA = a(str, as.T, 0);
        if (iA < 0) {
            return 0;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bb(String str) {
        int iA = a(str, as.S, 10);
        if (iA < 0) {
            return 10;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bc(String str) {
        int iA = a(str, as.R, 0);
        if (iA < 0) {
            return 0;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bd(String str) {
        int iA = a(str, as.Q, 30);
        if (iA < 0) {
            return 30;
        }
        return iA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long be(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.C, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bf(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14893aa, 90);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bg(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14894ab, 90);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bh(String str) {
        int i10;
        synchronized (this.f15960a) {
            int i11 = a(str).getInt(ey.f14895ac, 3);
            i10 = i11 >= 0 ? i11 : 3;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bi(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14896ad, this.f15972n ? 1 : 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bj(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14897ae, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bk(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14898af, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bl(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.D, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bm(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.E, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bn(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.F, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bo(String str) {
        long j;
        synchronized (this.f15965f) {
            j = a(str).getLong(ey.G, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String bp(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.H, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bq(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14924v, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int br(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14925w, -1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bs(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14926x, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bt(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean("full_screen_notify", true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bu(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = a(str).getBoolean("has_install_permission", true);
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int bv(String str) {
        synchronized (this.f15960a) {
            try {
                int i10 = a(str).getInt(ey.f14923t, 0);
                if (i10 == 1 || i10 == 2) {
                    return i10;
                }
                return 0;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long bw(String str) {
        long jA = a(str, as.P, 500L);
        if (jA < 0) {
            return 500L;
        }
        if (jA > 1000) {
            return 1000L;
        }
        return jA;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bx(String str) {
        return !TextUtils.equals(b(str, as.f14208p, "0"), "1");
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int by(String str) {
        return b(str, as.f14207o, 0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean bz(String str) {
        return b(str, as.f14206n, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long c(String str, int i10) {
        int iC;
        if (4 == i10) {
            iC = b(str);
        } else {
            if (2 != i10) {
                return 52428800L;
            }
            iC = c(str);
        }
        return iC;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void c(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.aC, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void c(String str, Integer num) {
        if (num != null) {
            synchronized (this.f15960a) {
                a(str).edit().putInt(ey.aO, num.intValue()).commit();
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void c(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aF, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void c(String str, String str2, boolean z10) {
        synchronized (this.f15961b) {
            this.j.a(str2, z10);
            com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.af.3
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (af.this.f15961b) {
                        af afVar = af.this;
                        cz.a(afVar.j, afVar.f15966g);
                    }
                }
            });
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void c(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.W, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean c() {
        synchronized (this.f15960a) {
            try {
                SharedPreferences sharedPreferencesB = b();
                if (sharedPreferencesB == null) {
                    return false;
                }
                return sharedPreferencesB.getBoolean(ey.f14906be, true);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean c(String str, String str2, int i10) {
        if (TextUtils.isEmpty(str2)) {
            return false;
        }
        long j = a(str).getLong(ey.f14902ba + str2, 0L);
        if (j <= 0) {
            return false;
        }
        StringBuilder sb2 = new StringBuilder(as.f14200g);
        sb2.append(str2);
        return ay.d() < j + ((long) (b(str, sb2.toString(), i10) * 60000));
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int ca(String str) {
        int iB = b(str, as.f14201h, 0);
        if (iB == 0 || iB == 1) {
            return iB;
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long cb(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.aY, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long cc(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.aZ, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int cd(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14903bb, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean ce(String str) {
        return b(str, as.f14198e, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean cf(String str) {
        return b(str, as.f14199f, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int cg(String str) {
        return b(str, as.f14197d, 0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean ch(String str) {
        return b(str, as.f14196c, false);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public List<String> ci(String str) {
        String strB = b(str, as.f14195b, fp.f14997e);
        if (de.a(strB)) {
            return fp.f14999g;
        }
        String[] strArrSplit = strB.split(",");
        if (br.a(strArrSplit)) {
            return fp.f14999g;
        }
        ArrayList arrayList = new ArrayList();
        for (String str2 : strArrSplit) {
            if (fp.f14998f.contains(str2)) {
                arrayList.add(str2);
            }
        }
        return br.a(arrayList) ? fp.f14999g : arrayList;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int cj(String str) {
        int iB = b(str, as.f14189a, 3);
        if (iB <= 0) {
            return 3;
        }
        return iB;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d() {
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.af.1
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(af.this.f15966g);
                if (serializableA == null || !(serializableA instanceof LandpageAppWhiteList)) {
                    return;
                }
                synchronized (af.this.f15961b) {
                    af.this.j = (LandpageAppWhiteList) serializableA;
                }
            }
        });
        com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.af.2
            @Override // java.lang.Runnable
            public void run() {
                Serializable serializableA = cz.a(af.this.f15967h);
                if (serializableA == null || !(serializableA instanceof LandpageWebBlackList)) {
                    return;
                }
                synchronized (af.this.f15964e) {
                    af.this.f15971m = (LandpageWebBlackList) serializableA;
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.aq, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d(String str, long j) {
        synchronized (this.f15960a) {
            SharedPreferences.Editor editorEdit = a(str).edit();
            editorEdit.putLong(ey.Z, j);
            editorEdit.commit();
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0024 A[Catch: all -> 0x0022, TryCatch #0 {all -> 0x0022, blocks: (B:5:0x0005, B:7:0x0013, B:9:0x001a, B:15:0x0028, B:16:0x0031, B:14:0x0024), top: B:21:0x0005 }] */
    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d(String str, Integer num) {
        int iIntValue;
        if (num != null) {
            synchronized (this.f15960a) {
                try {
                    SharedPreferences.Editor editorEdit = a(str).edit();
                    if (num.intValue() != 0) {
                        iIntValue = (num.intValue() == 1 || num.intValue() == 4) ? num.intValue() : 1;
                    }
                    editorEdit.putInt(ey.aQ, iIntValue).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    @SuppressLint({"ApplySharedPref"})
    public void d(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.f14916m, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d(String str, String str2, boolean z10) {
        synchronized (this.f15960a) {
            try {
                final SharedPreferences sharedPreferencesA = a(str2);
                SharedPreferences.Editor editorEdit = sharedPreferencesA.edit();
                editorEdit.putBoolean(ey.aA + str, z10).commit();
                if (z10) {
                    a(str2, editorEdit);
                } else {
                    a(editorEdit);
                }
                if (sharedPreferencesA.contains(ey.aB)) {
                    com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.af.4
                        @Override // java.lang.Runnable
                        public void run() {
                            sharedPreferencesA.edit().remove(ey.aB).commit();
                        }
                    });
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void d(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.B, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Boolean e(String str, String str2) {
        Boolean boolC;
        synchronized (this.f15961b) {
            boolC = this.j.c(str2);
        }
        return boolC;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public List<String> e() {
        synchronized (this.f15961b) {
            try {
                LandpageAppWhiteList landpageAppWhiteList = this.j;
                if (landpageAppWhiteList == null) {
                    return null;
                }
                return landpageAppWhiteList.a();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void e(String str, int i10) {
        if (i10 < 0) {
            return;
        }
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.aK, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void e(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.C, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void e(String str, Integer num) {
        int iIntValue;
        if (num != null) {
            synchronized (this.f15960a) {
                try {
                    SharedPreferences.Editor editorEdit = a(str).edit();
                    if (num.intValue() != 0) {
                        iIntValue = num.intValue() == 1 ? num.intValue() : 1;
                    }
                    editorEdit.putInt(ey.aR, iIntValue).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void e(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean("full_screen_notify", z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean e(String str) {
        return !TextUtils.equals(b(str, as.f14210r, "1"), "0");
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int f(String str) {
        return b(str, as.f14209q, 5000);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public Map<String, Boolean> f() {
        synchronized (this.f15961b) {
            try {
                LandpageAppWhiteList landpageAppWhiteList = this.j;
                if (landpageAppWhiteList == null) {
                    return null;
                }
                return landpageAppWhiteList.b();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void f(String str, int i10) {
        if (i10 < 0) {
            return;
        }
        synchronized (this.f15960a) {
            try {
                SharedPreferences.Editor editorEdit = a(str).edit();
                (i10 > 30000 ? editorEdit.putInt(ey.aL, 30000) : editorEdit.putInt(ey.aL, i10)).commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void f(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.D, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void f(String str, Integer num) {
        if (num == null) {
            return;
        }
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.M, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void f(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aw, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void f(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean("has_install_permission", z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String g(String str) {
        synchronized (this.f15960a) {
            try {
                String str2 = this.f15973o;
                if (str2 != null) {
                    return str2;
                }
                String string = a(str).getString(ey.f14892a, "");
                this.f15973o = string;
                return string;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public List<String> g() {
        synchronized (this.f15964e) {
            try {
                LandpageWebBlackList landpageWebBlackList = this.f15971m;
                if (landpageWebBlackList == null) {
                    return null;
                }
                return landpageWebBlackList.a();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void g(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt("consent_result_status", i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void g(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.E, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void g(String str, Integer num) {
        if (num == null) {
            return;
        }
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.N, num.intValue()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void g(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.ax, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void g(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.Y, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String h(String str) {
        synchronized (this.f15960a) {
            try {
                String str2 = this.f15974p;
                if (str2 != null) {
                    return str2;
                }
                String string = a(str).getString(ey.f14901b, "");
                this.f15974p = string;
                return string;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void h(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.F, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void h(String str, Integer num) {
        synchronized (this.f15960a) {
            if (num != null) {
                try {
                    a(str).edit().putInt(ey.R, num.intValue()).commit();
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void h(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.ay, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void h(String str, boolean z10) {
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.f14919p, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean h(String str, int i10) {
        String strA = a(str, as.f14217z, "");
        if (de.a(strA)) {
            return true;
        }
        Integer numA = df.a(strA, i10);
        if (i10 == 0) {
            return dj.f14745h.equals(numA);
        }
        boolean zB = ay.b(this.f15968i);
        if (dj.f14748l.equals(numA)) {
            return true;
        }
        if (zB && dj.j.equals(numA)) {
            return true;
        }
        return !zB && dj.f14747k.equals(numA);
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String i(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.aF, null);
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void i(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.J, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void i(String str, long j) {
        synchronized (this.f15965f) {
            a(str).edit().putLong(ey.G, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean i(final String str, final String str2) {
        boolean z10;
        synchronized (this.f15960a) {
            try {
                final SharedPreferences sharedPreferencesA = a(str2);
                String str3 = ey.aA + str;
                z10 = false;
                if (sharedPreferencesA.contains(str3)) {
                    z10 = sharedPreferencesA.getBoolean(str3, false);
                } else if (sharedPreferencesA.contains(ey.aB)) {
                    final boolean z11 = sharedPreferencesA.getBoolean(ey.aB, false);
                    com.huawei.openalliance.ad.ppskit.utils.r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.handlers.af.5
                        @Override // java.lang.Runnable
                        public void run() {
                            af.this.d(str, str2, z11);
                            sharedPreferencesA.edit().remove(ey.aB).commit();
                        }
                    });
                    z10 = z11;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int j(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.an, 1);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void j(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.f14925w, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void j(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14924v, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void j(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aE, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int k(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14910f, 2880) * 60000;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void k(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.f14923t, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void k(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14926x, j).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void k(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aI, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int l(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14908d, 2880) * 60000;
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void l(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.aX, i10).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void l(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14905bd, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void l(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aP, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String m(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.f14912h, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void m(String str, int i10) {
        synchronized (this.f15960a) {
            a(str).edit().putInt(ey.f14903bb, i10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void m(String str, long j) {
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14920q, j).apply();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void m(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString("consented_dsp", str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int n(String str) {
        Integer numA = df.a(m(str), 5);
        if (numA != null) {
            return numA.intValue();
        }
        return 1;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void n(String str, long j) {
        a(str).edit().putLong(ey.aY, j).commit();
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void n(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aJ, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int o(String str) {
        Integer numA = df.a(m(str), 6);
        if (numA != null) {
            return numA.intValue();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void o(String str, long j) {
        a(str).edit().putLong(ey.aZ, j).commit();
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void o(String str, String str2) {
        synchronized (this.f15960a) {
            try {
                String str3 = "0";
                if (!TextUtils.isEmpty(str2)) {
                    Map map = (Map) bq.b(str2, Map.class, new Class[0]);
                    if (!bv.a(map)) {
                        str3 = (String) map.get(ey.A);
                    }
                }
                a(str).edit().putBoolean(ey.A, TextUtils.equals(str3, "1")).commit();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int p(String str) {
        Integer numA = df.a(m(str), 7);
        if (numA != null) {
            return numA.intValue();
        }
        return 0;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void p(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.H, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int q(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14907c, 10);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void q(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.f14928z, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int r(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14909e, 30);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void r(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString("sha256", str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long s(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14915l, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void s(String str, String str2) {
        boolean z10 = Boolean.parseBoolean(str2);
        synchronized (this.f15960a) {
            a(str).edit().putBoolean(ey.f14922s, z10).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public String t(String str) {
        String string;
        synchronized (this.f15960a) {
            string = a(str).getString(ey.f14916m, "");
        }
        return string;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void t(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aW, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int u(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.f14917n, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void u(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().putString(ey.aU, str2).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long v(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14918o, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public FlowControl v(String str, String str2) {
        if (de.a(str2)) {
            lw.b(f15815q, "slot is empty");
            return null;
        }
        synchronized (this.f15960a) {
            try {
                String string = a(str).getString(str2, null);
                if (de.a(string)) {
                    return null;
                }
                return (FlowControl) bq.b(string, FlowControl.class, new Class[0]);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public long w(String str) {
        long j;
        synchronized (this.f15960a) {
            j = a(str).getLong(ey.f14900ah, 0L);
        }
        return j;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void w(String str, String str2) {
        synchronized (this.f15960a) {
            String str3 = str2 + ey.f14904bc;
            a(str).edit().putInt(str3, a(str).getInt(str3, 0) + 1).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int x(String str) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(ey.ai, ct.f14572b);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int x(String str, String str2) {
        int i10;
        synchronized (this.f15960a) {
            i10 = a(str).getInt(str2 + ey.f14904bc, 0);
        }
        return i10;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public int y(String str) {
        Integer numA = df.a(m(str), 4);
        if (numA != null) {
            return numA.intValue();
        }
        return 5;
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void y(String str, String str2) {
        synchronized (this.f15960a) {
            a(str).edit().remove(str2 + ey.f14904bc).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public void z(String str, String str2) {
        if (TextUtils.isEmpty(str2)) {
            return;
        }
        synchronized (this.f15960a) {
            a(str).edit().putLong(ey.f14902ba + str2, ay.d()).commit();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.kl
    public boolean z(String str) {
        boolean z10;
        synchronized (this.f15960a) {
            z10 = Math.abs(ay.d() - a(str).getLong(ey.aj, 0L)) > ((long) a(str).getInt(ey.ak, 7)) * 86400000;
        }
        return z10;
    }
}
