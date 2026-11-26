package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.util.Base64;
import com.huawei.ads.adsrec.EngineUtil;
import com.huawei.ads.adsrec.IDsRelationCallback;
import com.huawei.ads.adsrec.IUtilCallback;
import com.huawei.ads.adsrec.bean.RelationScore;
import com.huawei.openalliance.ad.ppskit.beans.metadata.Ad30;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.jw;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.ku;
import com.huawei.openalliance.ad.ppskit.lw;
import java.lang.ref.SoftReference;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class cr {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18547a = "RecommendEngineUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final byte[] f18548b = new byte[0];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static SoftReference<byte[]> f18549c;

    public static class a implements IDsRelationCallback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f18550a;

        public a(Context context) {
            this.f18550a = context;
        }

        public float getRelationCoL(String str) {
            jw jwVarA;
            String str2;
            if (!ay.b(this.f18550a)) {
                return 1.0f;
            }
            if (com.huawei.openalliance.ad.ppskit.constant.aw.kL.equals(str)) {
                jwVarA = ConfigSpHandler.a(this.f18550a);
                str2 = com.huawei.openalliance.ad.ppskit.constant.cv.G;
            } else {
                if (!"ds".equals(str)) {
                    return 1.0f;
                }
                jwVarA = ConfigSpHandler.a(this.f18550a);
                str2 = com.huawei.openalliance.ad.ppskit.constant.cv.H;
            }
            return jwVarA.v(str2);
        }

        public List<RelationScore> getRelationScore(String str) {
            return ku.a(this.f18550a).a(this.f18550a, str);
        }
    }

    public static class b implements IUtilCallback {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f18551a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final String f18552b;

        public b(Context context, String str) {
            this.f18551a = context;
            this.f18552b = str;
        }

        public String[] getAllowCachedTradeModeList() {
            List<String> listCi = com.huawei.openalliance.ad.ppskit.handlers.af.a(this.f18551a).ci(this.f18552b);
            return br.a(listCi) ? new String[0] : (String[]) listCi.toArray(new String[listCi.size()]);
        }

        public byte[] getDeviceAiParamKey() {
            byte[] bArrB;
            if (!ay.b(this.f18551a)) {
                return new byte[0];
            }
            synchronized (cr.f18548b) {
                try {
                    bArrB = cr.f18549c != null ? (byte[]) cr.f18549c.get() : null;
                    if (bArrB == null) {
                        bArrB = cr.b(this.f18551a);
                        SoftReference unused = cr.f18549c = new SoftReference(bArrB);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            return bArrB;
        }
    }

    public static void a() {
        f18549c = null;
    }

    public static void a(Context context, AdContentRsp adContentRsp) {
        String str;
        if (adContentRsp == null) {
            return;
        }
        List<Ad30> listD = adContentRsp.d();
        if (br.a(listD)) {
            return;
        }
        for (Ad30 ad30 : listD) {
            if (ad30 != null) {
                String strA = ad30.a();
                if (de.a(strA)) {
                    str = "empty slot id";
                } else {
                    String strG = ad30.g();
                    if (de.a(strG)) {
                        str = "empty config map";
                    } else {
                        Map<String, String> map = (Map) bq.b(strG, Map.class, new Class[0]);
                        if (!bv.a(map)) {
                            com.huawei.openalliance.ad.ppskit.handlers.ae.a(context).a(strA, map);
                        }
                    }
                }
                lw.a(f18547a, str);
            }
        }
    }

    public static void a(Context context, String str) {
        EngineUtil.setUtilCallback(new b(context, str));
        EngineUtil.setDsRelationCallback(new a(context));
    }

    public static boolean a(Context context, String str, int i10, int i11, List<String> list) {
        if (ah.z(context) || i11 == 2) {
            return false;
        }
        if (3 != i10 && 9 != i10) {
            return false;
        }
        kl klVarA = com.huawei.openalliance.ad.ppskit.handlers.af.a(context);
        long jAx = klVarA.ax(str);
        if (ku.a(context).a(jAx)) {
            lw.b(f18547a, "child mode, do not req from rec");
            return false;
        }
        if (a(context, list)) {
            lw.a(f18547a, "rec disabled");
            return false;
        }
        if (ah.p(context, jAx) ? klVarA.ch(str) : true) {
            return com.huawei.openalliance.ad.ppskit.handlers.b.a(context, str);
        }
        lw.a(f18547a, "hw user disabled");
        return false;
    }

    private static boolean a(Context context, List<String> list) {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (com.huawei.openalliance.ad.ppskit.handlers.ae.a(context).a(it.next())) {
                return false;
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static byte[] b(Context context) {
        try {
            String strH = cw.a.a(context).h();
            if (!de.a(strH)) {
                return Base64.decode(strH, 2);
            }
            lw.a(f18547a, "dpch is blank");
            return new byte[0];
        } catch (Throwable unused) {
            return new byte[0];
        }
    }
}
