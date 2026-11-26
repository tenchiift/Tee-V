package com.huawei.hms.ads;

import android.app.Activity;
import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class ai {
    private static final String Code = "JsbCmdManager";
    private static final byte[] I = new byte[0];
    private static ai V;
    private final List<String> B;
    private final Map<String, Class<? extends ad>> C;
    private final Map<String, ad> Z = new HashMap();

    public static class a<T> implements Runnable {
        private ad B;
        private final Context Code;
        private final String I;
        private final String V;
        private final RemoteCallResultCallback<String> Z;

        public a(Context context, ad adVar, String str, String str2, RemoteCallResultCallback<String> remoteCallResultCallback) {
            this.Code = context;
            this.V = str;
            this.I = str2;
            this.Z = remoteCallResultCallback;
            this.B = adVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            ai.V(this.Code, this.B, this.V, this.I, this.Z);
        }
    }

    private ai() {
        ArrayList arrayList = new ArrayList();
        this.B = arrayList;
        HashMap map = new HashMap();
        this.C = map;
        map.put(aj.V, com.huawei.openalliance.ad.utils.aq.Code(com.huawei.openalliance.ad.constant.w.bv));
        map.put(aj.F, com.huawei.openalliance.ad.utils.aq.Code(com.huawei.openalliance.ad.constant.w.bv));
        map.put(aj.I, com.huawei.openalliance.ad.utils.aq.Code("com.huawei.openalliance.ad.jsb.JsbRewardProxy"));
        map.put(aj.Z, com.huawei.openalliance.ad.utils.aq.Code("com.huawei.openalliance.ad.jsb.JsbInterstitialProxy"));
        map.put(aj.B, com.huawei.openalliance.ad.utils.aq.Code(com.huawei.openalliance.ad.constant.w.bA));
        map.put(aj.C, ae.class);
        map.put(aj.f12657c, bb.class);
        map.put(aj.f12658d, bc.class);
        map.put(aj.S, bg.class);
        map.put(aj.L, be.class);
        map.put(aj.D, bf.class);
        map.put(aj.f12655a, ba.class);
        map.put(aj.f12656b, at.class);
        map.put(aj.f12659e, az.class);
        map.put(aj.f12663i, ay.class);
        map.put(aj.f12661g, av.class);
        map.put(aj.f12662h, aw.class);
        map.put(aj.j, com.huawei.openalliance.ad.utils.aq.Code("com.huawei.openalliance.ad.jsb.JsbRewardProxy"));
        map.put(aj.f12664k, com.huawei.openalliance.ad.utils.aq.Code("com.huawei.openalliance.ad.jsb.JsbInterstitialProxy"));
        map.put(aj.f12666m, bq.class);
        map.put(aj.f12665l, bp.class);
        map.put(aj.f12668o, bk.class);
        map.put(aj.f12667n, bj.class);
        map.put(aj.f12669p, bo.class);
        map.put(aj.f12670q, bm.class);
        map.put(aj.f12671r, bn.class);
        map.put(aj.f12672s, bl.class);
        map.put(aj.Code, an.class);
        map.put(aj.f12673t, am.class);
        map.put(aj.f12676x, bd.class);
        map.put(aj.f12677y, bh.class);
        map.put(aj.f12660f, au.class);
        if (com.huawei.openalliance.ad.utils.aq.Code("com.huawei.hms.ads.consent.inter.Consent") != null) {
            map.put(aj.u, ap.class);
            map.put(aj.f12674v, ar.class);
            map.put(aj.f12675w, aq.class);
        }
        map.put(aj.f12678z, ao.class);
        map.put(aj.A, ak.class);
        map.put(aj.E, al.class);
        arrayList.add(aj.C);
        arrayList.add(aj.j);
        arrayList.add(aj.f12664k);
        arrayList.add(aj.F);
    }

    public static ai Code() {
        ai aiVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new ai();
                }
                aiVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aiVar;
    }

    public static String V(String str) {
        return new JSONObject(str).optString(com.huawei.openalliance.ad.constant.av.X);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void V(Context context, ad adVar, String str, String str2, RemoteCallResultCallback<String> remoteCallResultCallback) {
        if (adVar != null) {
            ex.V(Code, "call method: " + str);
            if (ex.Code()) {
                ex.Code(Code, "param: %s", com.huawei.openalliance.ad.utils.bf.Code(str2));
            }
            return;
        }
        String strB = a0.a.b("api for ", str, " is not found");
        ex.V(Code, "call " + strB);
        ag.Code(remoteCallResultCallback, str, -1, strB, true);
    }

    public ad Code(String str) throws IllegalAccessException, InstantiationException {
        StringBuilder sb2;
        String string;
        if (!TextUtils.isEmpty(str)) {
            ad adVarNewInstance = this.Z.get(str);
            if (adVarNewInstance == null) {
                ex.Code(Code, "create command %s", str);
                Class<? extends ad> cls = this.C.get(str);
                if (cls == null) {
                    sb2 = new StringBuilder("no class found for cmd: ");
                } else {
                    try {
                        adVarNewInstance = cls.newInstance();
                    } catch (InstantiationException unused) {
                        ex.I(Code, "get cmd %s Instantiation Exception", str);
                    } catch (Throwable th2) {
                        ex.I(Code, "get cmd %s: %s", str, th2.getClass().getSimpleName());
                    }
                    if (adVarNewInstance == null) {
                        sb2 = new StringBuilder("no instance created for cmd: ");
                    } else {
                        this.Z.put(str, adVarNewInstance);
                    }
                }
                sb2.append(str);
                string = sb2.toString();
            }
            return adVarNewInstance;
        }
        string = "get cmd, method is empty";
        ex.I(Code, string);
        return null;
    }

    public boolean Code(String str, Context context) {
        return (context instanceof Activity) && this.B.contains(str);
    }

    public void V() {
        this.Z.clear();
    }
}
