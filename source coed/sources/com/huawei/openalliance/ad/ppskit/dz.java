package com.huawei.openalliance.ad.ppskit;

import android.content.Context;
import android.util.Pair;
import com.huawei.android.hms.ppskit.d;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.NativeAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.inner.PlacementAdReqParam;
import com.huawei.openalliance.ad.ppskit.beans.server.AdContentRsp;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class dz extends br {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f15544f = "CmdReqAdViaApi";

    public static class a implements sy.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f15545a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Context f15546b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private d f15547c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f15548d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f15549e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f15550f;

        public a(Context context, String str, d dVar, String str2, boolean z10, boolean z11) {
            this.f15546b = context;
            this.f15545a = str;
            this.f15547c = dVar;
            this.f15549e = str2;
            this.f15550f = z10;
            this.f15548d = z11;
        }

        @Override // com.huawei.openalliance.ad.ppskit.sy.a
        public void a(int i10, int i11) {
            bk.a(this.f15547c, this.f15549e, i11, bq.b(new Pair(Integer.valueOf(i10), "")));
        }

        @Override // com.huawei.openalliance.ad.ppskit.sy.a
        public void a(int i10, int i11, boolean z10) {
            bk.a(this.f15547c, this.f15549e, i11, bq.b(new Pair(Integer.valueOf(i10), Boolean.valueOf(z10))));
        }

        @Override // com.huawei.openalliance.ad.ppskit.sy.a
        public void a(int i10, Map<String, List<AdContentData>> map) {
            bk.a(this.f15547c, this.f15549e, 200, bq.b(new Pair(Integer.valueOf(i10), map)));
        }

        @Override // com.huawei.openalliance.ad.ppskit.sy.a
        public void a(Map<String, List<AdContentData>> map, Map<String, List<AdContentData>> map2) {
            Map<String, List<AdContentData>> map3 = br.f14051c;
            map3.clear();
            if (map != null) {
                map3.putAll(map);
            }
            Map<String, List<AdContentData>> map4 = br.f14052d;
            map4.clear();
            if (map2 != null) {
                map4.putAll(map2);
            }
            bk.a(this.f15547c, this.f15549e, 200, bq.b(this.f15548d ? new Pair(60, map2) : new Pair(60, map)));
            if (this.f15550f || br.f14053e) {
                Context context = this.f15546b;
                br.a(context, this.f15545a, iz.a(context).g(), map, map2);
                br.f14053e = false;
            }
        }
    }

    public dz() {
        super(ez.f15653f);
    }

    private Map<Integer, AdContentRsp> a(Map<Integer, AdContentRsp> map, Set<Integer> set, d dVar, sy.a aVar) {
        Iterator<Map.Entry<Integer, AdContentRsp>> it = map.entrySet().iterator();
        while (it.hasNext()) {
            Integer key = it.next().getKey();
            key.intValue();
            if (!set.contains(key)) {
                it.remove();
            }
        }
        for (Integer num : set) {
            int iIntValue = num.intValue();
            if (!map.containsKey(num)) {
                aVar.a(iIntValue, 499);
            }
            if (iIntValue == 60 && map.get(num) != null) {
                a(dVar, map.get(num));
            }
        }
        return map;
    }

    private Set<Integer> a(JSONArray jSONArray) {
        HashSet hashSet = new HashSet();
        if (jSONArray != null) {
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                hashSet.add(Integer.valueOf(jSONArray.optInt(i10, -1)));
            }
        }
        return hashSet;
    }

    @Override // com.huawei.openalliance.ad.ppskit.bp
    public void b(Context context, String str, String str2, String str3, d dVar) {
        JSONObject jSONObject = new JSONObject(str3);
        Set<Integer> setA = a(jSONObject.optJSONArray(com.huawei.openalliance.ad.ppskit.constant.di.f14719f));
        String strOptString = jSONObject.optString("content");
        String strOptString2 = jSONObject.optString("data");
        long jCurrentTimeMillis = System.currentTimeMillis();
        lw.b(f15544f, "reqAdViaApiAd %d", Long.valueOf(jCurrentTimeMillis));
        NativeAdReqParam nativeAdReqParam = (NativeAdReqParam) bq.b(strOptString, NativeAdReqParam.class, new Class[0]);
        PlacementAdReqParam placementAdReqParam = (PlacementAdReqParam) bq.b(strOptString, PlacementAdReqParam.class, new Class[0]);
        sx sxVar = new sx(context);
        br.c();
        Pair<String, Map<Integer, AdContentRsp>> pairA = sxVar.a(str, str2, strOptString2, jCurrentTimeMillis, setA);
        a aVar = new a(context, str, dVar, this.f14037a, placementAdReqParam != null && placementAdReqParam.c(), false);
        sy syVar = new sy(context, str, aVar);
        if (nativeAdReqParam != null) {
            syVar.a(nativeAdReqParam.d());
            syVar.b(nativeAdReqParam.c());
            syVar.c(nativeAdReqParam.e());
        }
        syVar.a(a((Map<Integer, AdContentRsp>) pairA.second, setA, dVar, aVar), jCurrentTimeMillis);
    }
}
