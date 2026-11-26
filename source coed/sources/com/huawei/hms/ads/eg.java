package com.huawei.hms.ads;

import android.text.TextUtils;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class eg {
    private static final byte[] I = new byte[0];
    private static eg V;
    private final Map<String, Class<? extends ad>> B;
    private final Map<String, ad> Z = new HashMap();

    private eg() {
        HashMap map = new HashMap();
        this.B = map;
        map.put(aj.V, ej.class);
        map.put(aj.F, ee.class);
    }

    public static eg Code() {
        eg egVar;
        synchronized (I) {
            try {
                if (V == null) {
                    V = new eg();
                }
                egVar = V;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return egVar;
    }

    public ad Code(String str) throws IllegalAccessException, InstantiationException {
        StringBuilder sb2;
        String string;
        if (!TextUtils.isEmpty(str)) {
            ad adVarNewInstance = this.Z.get(str);
            if (adVarNewInstance == null) {
                ex.Code("JsbNativeManger", "create command %s", str);
                Class<? extends ad> cls = this.B.get(str);
                if (cls == null) {
                    sb2 = new StringBuilder("no class found for cmd: ");
                } else {
                    try {
                        adVarNewInstance = cls.newInstance();
                    } catch (InstantiationException unused) {
                        ex.I("JsbNativeManger", "get cmd %s Instantiation Exception", str);
                    } catch (Throwable th2) {
                        ex.I("JsbNativeManger", "get cmd %s: %s", str, th2.getClass().getSimpleName());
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
        ex.I("JsbNativeManger", string);
        return null;
    }
}
