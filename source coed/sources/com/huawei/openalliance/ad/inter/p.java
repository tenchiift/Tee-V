package com.huawei.openalliance.ad.inter;

import android.content.Context;
import android.location.Location;
import com.huawei.hms.ads.App;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jd;
import com.huawei.openalliance.ad.beans.inner.BaseAdReqParam;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.data.r;
import com.huawei.openalliance.ad.inter.listeners.q;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.af;
import com.huawei.openalliance.ad.utils.ai;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class p {
    private q B;
    private RequestOptions C;
    private String D;
    private int F;
    private final String[] I;
    private String L;
    private Location S;
    private Context V;
    private a Z = a.IDLE;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Set<String> f13512a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f13513b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f13514c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f13515d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f13516e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private App f13517f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Integer f13518g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f13519h;

    public enum a {
        IDLE,
        LOADING
    }

    public p(Context context, String[] strArr) {
        if (!w.Code(context)) {
            this.I = new String[0];
            return;
        }
        this.V = context.getApplicationContext();
        if (strArr == null || strArr.length <= 0) {
            this.I = new String[0];
            return;
        }
        String[] strArr2 = new String[strArr.length];
        this.I = strArr2;
        System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final Map<String, List<com.huawei.openalliance.ad.inter.data.i>> map) {
        StringBuilder sb2 = new StringBuilder("onAdsLoaded, size:");
        sb2.append(map != null ? Integer.valueOf(map.size()) : null);
        sb2.append(", listener:");
        sb2.append(this.B);
        ex.V("RewardAdLoader", sb2.toString());
        if (this.B == null) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.p.2
            @Override // java.lang.Runnable
            public void run() {
                q qVar = p.this.B;
                p.this.f13515d = System.currentTimeMillis();
                if (qVar != null) {
                    qVar.Code(map);
                }
                cz.Code(p.this.V, 200, p.this.f13513b, 7, map, p.this.f13514c, p.this.f13515d, p.this.f13516e);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void V(final int i10) {
        ex.V("RewardAdLoader", "onAdFailed, errorCode:" + i10);
        if (this.B == null) {
            return;
        }
        bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.p.3
            @Override // java.lang.Runnable
            public void run() {
                q qVar = p.this.B;
                p.this.f13515d = System.currentTimeMillis();
                if (qVar != null) {
                    qVar.Code(i10);
                }
                cz.Code(p.this.V, i10, p.this.f13513b, 7, null, p.this.f13514c, p.this.f13515d, p.this.f13516e);
            }
        });
    }

    public void Code(int i10) {
        this.F = i10;
    }

    public void Code(int i10, boolean z10) {
        this.f13514c = w.Code();
        ex.V("RewardAdLoader", "loadAds");
        if (!w.Code(this.V)) {
            V(1001);
            return;
        }
        a aVar = a.LOADING;
        if (aVar == this.Z) {
            ex.V("RewardAdLoader", "waiting for request finish");
            V(901);
            return;
        }
        String[] strArr = this.I;
        if (strArr == null || strArr.length == 0) {
            ex.I("RewardAdLoader", "empty ad ids");
            V(902);
            return;
        }
        if (this.f13517f != null && !w.I(this.V)) {
            ex.I("RewardAdLoader", "hms ver not support set appInfo.");
            V(ag.T);
            return;
        }
        af.Code(this.V, this.C);
        this.Z = aVar;
        AdSlotParam.a aVar2 = new AdSlotParam.a();
        aVar2.Code(Arrays.asList(this.I)).V(i10).Code(1).I(com.huawei.openalliance.ad.utils.d.Z(this.V)).Z(com.huawei.openalliance.ad.utils.d.B(this.V)).Code(this.S).Code(this.C).Code(z10).S(this.F).V(this.D).Code(this.f13512a).Code(this.f13517f).I(this.L).C(this.f13519h);
        Integer num = this.f13518g;
        if (num != null) {
            aVar2.S(num);
        }
        BaseAdReqParam baseAdReqParam = new BaseAdReqParam();
        baseAdReqParam.Code(this.f13514c);
        jd.Code(this.V, ez.J, aVar2.S(), aa.V(baseAdReqParam), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.p.1
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                p pVar;
                int code;
                p.this.f13516e = System.currentTimeMillis();
                if (callResult.getCode() == 200) {
                    Map map = (Map) aa.V(callResult.getData(), Map.class, List.class, AdContentData.class);
                    code = 204;
                    if (map != null && map.size() > 0) {
                        HashMap map2 = new HashMap(map.size());
                        for (Map.Entry entry : map.entrySet()) {
                            String str2 = (String) entry.getKey();
                            List<AdContentData> list = (List) entry.getValue();
                            if (list != null) {
                                ArrayList arrayList = new ArrayList(list.size());
                                for (AdContentData adContentData : list) {
                                    if (p.this.f13513b == null) {
                                        p.this.f13513b = adContentData.K();
                                    }
                                    arrayList.add(new r(adContentData));
                                }
                                map2.put(str2, arrayList);
                            }
                        }
                        if (!ai.Code(map2)) {
                            p.this.Code(map2);
                        }
                        p.this.Z = a.IDLE;
                    }
                    pVar = p.this;
                } else {
                    pVar = p.this;
                    code = callResult.getCode();
                }
                pVar.V(code);
                p.this.Z = a.IDLE;
            }
        }, String.class);
    }

    public void Code(Location location) {
        this.S = location;
    }

    public void Code(RequestOptions requestOptions) {
        this.C = requestOptions;
        App app = requestOptions.getApp();
        if (app != null) {
            this.f13517f = app;
        }
    }

    public void Code(q qVar) {
        this.B = qVar;
    }

    public void Code(Integer num) {
        this.f13518g = num;
    }

    public void Code(String str) {
        this.f13519h = str;
    }

    public void Code(Set<String> set) {
        this.f13512a = set;
    }

    public void I(String str) {
        this.L = str;
    }

    public void V(String str) {
        this.D = str;
    }
}
