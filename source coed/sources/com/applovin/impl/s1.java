package com.applovin.impl;

import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.huawei.hms.ads.jsb.constant.Constant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class s1 extends g2 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private JSONObject f8083i;

    public s1(com.applovin.impl.sdk.l lVar) {
        super(lVar, f2.b.ERROR);
    }

    private List a(String str) {
        List<Integer> integerList = JsonUtils.getIntegerList(this.f8083i, StringUtils.getHost(str), null);
        return integerList == null ? JsonUtils.getIntegerList(this.f8083i, "default", null) : integerList;
    }

    public void a(String str, String str2, int i10, String str3) {
        List listA = a(str2);
        boolean z10 = listA != null;
        if (z10 && listA.contains(Integer.valueOf(i10))) {
            return;
        }
        if (z10 || i10 >= 400) {
            HashMap map = new HashMap(4);
            map.put("source", str);
            map.put("url", StringUtils.emptyIfNull(str2));
            map.put(Constant.CALLBACK_KEY_CODE, String.valueOf(i10));
            map.put("error_message", h2.a(str3));
            d(f2.f6579f1, map);
        }
    }

    public void a(String str, String str2, com.applovin.impl.sdk.ad.b bVar) {
        HashMap map = new HashMap();
        map.put("source", str);
        map.put("error_message", str2);
        if (bVar != null) {
            map.putAll(h2.a((AppLovinAdImpl) bVar));
            map.putAll(h2.a(bVar));
            boolean zD0 = bVar.D0();
            map.put("is_video_stream", String.valueOf(zD0));
            if (zD0 && (bVar instanceof com.applovin.impl.sdk.ad.a)) {
                CollectionUtils.putStringIfValid("video_url", ((com.applovin.impl.sdk.ad.a) bVar).j1(), map);
            } else {
                CollectionUtils.putStringIfValid("video_url", bVar.K(), map);
            }
        }
        d(f2.f6570c1, map);
    }

    public void a(String str, String str2, Throwable th2, Map map) {
        a(a9.b.c(str, ":", str2), th2, map);
    }

    public void a(String str, Throwable th2) {
        a(str, th2, new HashMap());
    }

    public void a(String str, Throwable th2, Map map) {
        map.put("source", str);
        map.put("top_main_method", th2.toString());
        ArrayList arrayList = new ArrayList();
        arrayList.add(map);
        for (Throwable th3 : th2.getSuppressed()) {
            HashMap map2 = new HashMap();
            CollectionUtils.putStringIfValid("source", str, map2);
            CollectionUtils.putStringIfValid("top_main_method", th2.toString(), map2);
            CollectionUtils.putStringIfValid("suppressed_throwable", th3.toString(), map2);
            arrayList.add(map2);
        }
        a(f2.W0, arrayList, 0L);
    }

    public void b() {
        this.f8083i = JsonUtils.deserialize((String) this.f6703a.a(z4.K));
    }

    public void b(final String str, final String str2, final Throwable th2) {
        this.f6703a.s0().a((k5) new u6(this.f6703a, "reportCaughtException", new Runnable() { // from class: com.applovin.impl.db
            @Override // java.lang.Runnable
            public final void run() {
                this.f6484a.a(str, str2, th2);
            }
        }), f6.b.OTHER);
    }

    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public void a(String str, String str2, Throwable th2) {
        a(str, str2, th2, new HashMap());
    }
}
