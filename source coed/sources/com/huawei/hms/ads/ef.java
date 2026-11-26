package com.huawei.hms.ads;

import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class ef {
    private static final byte[] I = new byte[0];
    private static ef V;
    private final Map<String, Class<? extends ad>> B;
    private final Map<String, ad> Z = new HashMap();

    private ef() {
        HashMap map = new HashMap();
        this.B = map;
        map.put(aj.Z, ei.class);
        map.put(aj.f12664k, en.class);
    }

    public static ef Code() {
        ef efVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new ef();
                }
                efVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return efVar;
    }

    public ad Code(String str) throws IllegalAccessException, InstantiationException {
        StringBuilder sb2;
        String string;
        if (!TextUtils.isEmpty(str)) {
            ad adVarNewInstance = this.Z.get(str);
            if (adVarNewInstance == null) {
                ex.Code("JsbInterstitialManger", "create command %s", str);
                Class<? extends ad> cls = this.B.get(str);
                if (cls == null) {
                    sb2 = new StringBuilder("no class found for cmd: ");
                } else {
                    try {
                        adVarNewInstance = cls.newInstance();
                    } catch (InstantiationException unused) {
                        ex.I("JsbInterstitialManger", "get cmd %s Instantiation Exception", str);
                    } catch (Throwable th2) {
                        ex.I("JsbInterstitialManger", "get cmd %s: %s", str, th2.getClass().getSimpleName());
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
        ex.I("JsbInterstitialManger", string);
        return null;
    }
}
