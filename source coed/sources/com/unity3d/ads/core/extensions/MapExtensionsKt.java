package com.unity3d.ads.core.extensions;

import java.nio.charset.Charset;
import java.util.Iterator;
import java.util.Map;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class MapExtensionsKt {
    public static final int sizeInKb(Map<String, String> map) {
        Iterator<T> it = map.entrySet().iterator();
        int length = 0;
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            String str = (String) entry.getKey();
            String str2 = (String) entry.getValue();
            Charset charset = a.f36811b;
            length += str.getBytes(charset).length + str2.getBytes(charset).length;
        }
        return length / 1024;
    }
}
