package com.huawei.openalliance.ad.inter;

import android.content.Context;
import android.location.Location;
import com.huawei.hms.ads.App;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jd;
import com.huawei.hms.ads.nativead.NativeAdConfiguration;
import com.huawei.openalliance.ad.beans.inner.NativeAdReqParam;
import com.huawei.openalliance.ad.beans.metadata.DelayInfo;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.inter.listeners.j;
import com.huawei.openalliance.ad.inter.listeners.n;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.af;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.w;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class m implements i {
    private static final String V = "m";
    private DelayInfo A;
    private a B;
    private final String[] C;
    boolean Code;
    private String D;
    private j F;
    private List<String> I;
    private boolean L;
    private n S;
    private com.huawei.openalliance.ad.inter.listeners.e Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f13476a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f13477b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f13478c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f13479d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f13480e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private RequestOptions f13481f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Location f13482g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Integer f13483h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f13484i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f13485k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Set<String> f13486l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f13487m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private Integer f13488n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Integer f13489o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Integer f13490p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private NativeAdConfiguration f13491q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f13492r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private long f13493s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private long f13494t;
    private long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private String f13495v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private App f13496w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private List<Integer> f13497x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private Integer f13498y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private String f13499z;

    public enum a {
        IDLE,
        LOADING
    }

    public m(Context context, String[] strArr, int i10) {
        this(context, strArr, false);
        this.f13480e = i10;
    }

    public m(Context context, String[] strArr, int i10, List<String> list) {
        this(context, strArr, false);
        this.f13480e = i10;
        this.I = list;
    }

    public m(Context context, String[] strArr, boolean z10) {
        this.B = a.IDLE;
        this.f13478c = false;
        this.f13480e = 3;
        this.A = new DelayInfo();
        if (!w.Code(context)) {
            this.C = new String[0];
            return;
        }
        this.f13479d = context.getApplicationContext();
        if (strArr == null || strArr.length <= 0) {
            this.C = new String[0];
        } else {
            String[] strArr2 = new String[strArr.length];
            this.C = strArr2;
            System.arraycopy(strArr, 0, strArr2, 0, strArr.length);
        }
        this.L = z10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(AdSlotParam.a aVar, NativeAdReqParam nativeAdReqParam) {
        jd.Code(this.f13479d.getApplicationContext(), ez.f15652e, aVar.S(), aa.V(nativeAdReqParam), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.m.2
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                m.this.u = System.currentTimeMillis();
                m.this.A.j().c(m.this.u);
                boolean zBooleanValue = false;
                if (callResult.getCode() == 200) {
                    Map map = (Map) aa.V(callResult.getData(), Map.class, List.class, AdContentData.class);
                    if (map == null || map.size() <= 0) {
                        m.this.V(204, true);
                    } else {
                        HashMap map2 = new HashMap(map.size());
                        for (Map.Entry entry : map.entrySet()) {
                            String str2 = (String) entry.getKey();
                            List<AdContentData> list = (List) entry.getValue();
                            if (list != null) {
                                ArrayList arrayList = new ArrayList(list.size());
                                for (AdContentData adContentData : list) {
                                    if (m.this.f13495v == null) {
                                        m.this.f13495v = adContentData.K();
                                    }
                                    com.huawei.openalliance.ad.inter.data.m mVar = new com.huawei.openalliance.ad.inter.data.m(adContentData);
                                    mVar.Code(m.this.f13491q);
                                    arrayList.add(mVar);
                                    if (!zBooleanValue) {
                                        zBooleanValue = adContentData.ae();
                                    }
                                }
                                map2.put(str2, arrayList);
                            }
                        }
                        m.this.Code(map2, zBooleanValue);
                    }
                } else if (callResult.getCode() == 602) {
                    List<String> list2 = (List) aa.V(callResult.getMsg(), List.class, new Class[0]);
                    if (m.this.Z != null && list2 != null) {
                        ex.Code(m.V, "InValidContentIdsGot: %s", list2.toString());
                        m.this.Z.Code(list2);
                    }
                } else {
                    zBooleanValue = Boolean.valueOf(callResult.getMsg()).booleanValue();
                    if (-10 != callResult.getCode()) {
                        m.this.V(callResult.getCode(), zBooleanValue);
                    }
                }
                if (zBooleanValue) {
                    m.this.B = a.IDLE;
                }
            }
        }, String.class);
    }

    public void B(Integer num) {
        this.f13498y = num;
        this.A.I(num);
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(int i10) {
        this.f13484i = i10;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(int i10, String str, boolean z10) {
        this.f13493s = System.currentTimeMillis();
        this.A.j().Code(this.f13493s);
        String str2 = V;
        ex.V(str2, "loadAds");
        if (!w.Code(this.f13479d)) {
            V(1001, true);
            return;
        }
        a aVar = a.LOADING;
        if (aVar == this.B) {
            ex.V(str2, "waiting for request finish");
            V(701, true);
            return;
        }
        String[] strArr = this.C;
        if (strArr == null || strArr.length == 0) {
            ex.I(str2, "empty ad ids");
            V(702, true);
            return;
        }
        if (this.f13496w != null && !w.I(this.f13479d)) {
            ex.I(str2, "hms ver not support set appInfo.");
            V(ag.T, true);
            return;
        }
        af.Code(this.f13479d, this.f13481f);
        this.B = aVar;
        final AdSlotParam.a aVar2 = new AdSlotParam.a();
        aVar2.Code(Arrays.asList(this.C)).V(i10).Code(str).Code(1).I(com.huawei.openalliance.ad.utils.d.Z(this.f13479d)).Z(com.huawei.openalliance.ad.utils.d.B(this.f13479d)).Code(z10).Code(this.f13481f).Code(this.f13482g).C(this.f13480e).S(this.f13484i).V(this.j).B(this.f13487m).Code(this.f13486l).I(this.f13485k).Code(this.f13488n).Code(this.f13496w).C(this.f13483h).Z(this.f13492r).V(this.f13497x).C(this.f13499z).Z(this.f13478c);
        Integer num = this.f13489o;
        if (num != null && this.f13490p != null) {
            aVar2.V(num);
            aVar2.I(this.f13490p);
        }
        Integer num2 = this.f13498y;
        if (num2 != null) {
            aVar2.S(num2);
        }
        if (this.f13491q != null) {
            aVar2.V(!false);
            aVar2.I(this.f13491q.isRequestMultiImages());
        }
        final NativeAdReqParam nativeAdReqParam = new NativeAdReqParam();
        nativeAdReqParam.Code(this.D);
        nativeAdReqParam.V(this.f13476a);
        nativeAdReqParam.Code(this.L);
        nativeAdReqParam.I(this.f13477b);
        nativeAdReqParam.Code(this.I);
        nativeAdReqParam.Code(this.f13493s);
        final long jCurrentTimeMillis = System.currentTimeMillis();
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.m.1
            @Override // java.lang.Runnable
            public void run() {
                m.this.A.Z(System.currentTimeMillis() - jCurrentTimeMillis);
                m.this.Code(aVar2, nativeAdReqParam);
            }
        });
    }

    public void Code(int i10, boolean z10) {
        Code(i10, (String) null, z10);
    }

    public void Code(Location location) {
        this.f13482g = location;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(RequestOptions requestOptions) {
        this.f13481f = requestOptions;
        App app = requestOptions.getApp();
        if (app != null) {
            this.f13496w = app;
        }
    }

    public void Code(NativeAdConfiguration nativeAdConfiguration) {
        this.f13491q = nativeAdConfiguration;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(com.huawei.openalliance.ad.inter.listeners.e eVar) {
        this.Z = eVar;
    }

    public void Code(j jVar) {
        this.F = jVar;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(n nVar) {
        this.S = nVar;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(Integer num) {
        this.f13488n = num;
    }

    public void Code(String str) {
        this.D = str;
    }

    public void Code(List<Integer> list) {
        this.f13497x = list;
    }

    public void Code(final Map<String, List<com.huawei.openalliance.ad.inter.data.g>> map, final boolean z10) {
        String str = V;
        StringBuilder sb2 = new StringBuilder("onAdsLoaded, size:");
        sb2.append(map != null ? Integer.valueOf(map.size()) : null);
        sb2.append(", listener:");
        sb2.append(this.S);
        sb2.append(" innerlistener: ");
        sb2.append(this.F);
        ex.V(str, sb2.toString());
        final long jCurrentTimeMillis = System.currentTimeMillis();
        this.A.j().D(jCurrentTimeMillis);
        if (!this.Code) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.m.3
                @Override // java.lang.Runnable
                public void run() {
                    n nVar = m.this.S;
                    m.this.f13494t = System.currentTimeMillis();
                    m.this.A.j().V(m.this.f13494t);
                    long j = m.this.f13494t - jCurrentTimeMillis;
                    m.this.A.D(j);
                    ex.V(m.V, "onAdsLoaded main thread switch: %s ms", Long.valueOf(j));
                    if (nVar != null) {
                        nVar.Code(map);
                    }
                    j jVar = m.this.F;
                    if (jVar != null) {
                        jVar.Code(map, z10);
                    }
                    cz.Code(m.this.f13479d, 200, m.this.f13495v, m.this.f13480e, map, m.this.f13494t - m.this.f13493s, m.this.A);
                }
            });
            return;
        }
        this.A.L(jCurrentTimeMillis);
        ex.V(str, "onAdsLoaded thread");
        n nVar = this.S;
        if (nVar != null) {
            nVar.Code(map);
        }
        j jVar = this.F;
        if (jVar != null) {
            jVar.Code(map, z10);
        }
        cz.Code(this.f13479d, 200, this.f13495v, this.f13480e, map, this.f13493s, jCurrentTimeMillis, this.u);
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Code(Set<String> set) {
        this.f13486l = set;
    }

    public void Code(boolean z10) {
        this.f13476a = z10;
    }

    public void I(int i10) {
        this.f13480e = i10;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void I(Integer num) {
        this.f13490p = num;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void I(String str) {
        this.f13485k = str;
    }

    public void I(boolean z10) {
        this.Code = z10;
    }

    public void V(int i10) {
        this.f13487m = i10;
    }

    public void V(final int i10, final boolean z10) {
        String str = V;
        ex.V(str, "onAdFailed, errorCode:" + i10);
        final long jCurrentTimeMillis = System.currentTimeMillis();
        this.A.j().D(jCurrentTimeMillis);
        if (!this.Code) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.m.4
                @Override // java.lang.Runnable
                public void run() {
                    n nVar = m.this.S;
                    m.this.f13494t = System.currentTimeMillis();
                    m.this.A.j().V(m.this.f13494t);
                    long j = m.this.f13494t - jCurrentTimeMillis;
                    m.this.A.D(j);
                    ex.V(m.V, "onAdFailed main thread switch: %s ms", Long.valueOf(j));
                    if (nVar != null) {
                        nVar.Code(i10);
                    }
                    j jVar = m.this.F;
                    if (jVar != null) {
                        jVar.Code(i10, z10);
                    }
                    cz.Code(m.this.f13479d, i10, m.this.f13495v, m.this.f13480e, null, m.this.f13494t - m.this.f13493s, m.this.A);
                }
            });
            return;
        }
        ex.V(str, "onAdFailed thread");
        n nVar = this.S;
        if (nVar != null) {
            nVar.Code(i10);
        }
        j jVar = this.F;
        if (jVar != null) {
            jVar.Code(i10, z10);
        }
        cz.Code(this.f13479d, i10, this.f13495v, this.f13480e, null, this.f13493s, jCurrentTimeMillis, this.u);
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void V(Integer num) {
        this.f13489o = num;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void V(String str) {
        this.j = str;
    }

    public void V(boolean z10) {
        this.f13477b = z10;
    }

    public void Z(Integer num) {
        this.f13483h = num;
    }

    @Override // com.huawei.openalliance.ad.inter.i
    public void Z(String str) {
        this.f13499z = str;
    }

    public void Z(boolean z10) {
        ex.V(V, "setSupportTptAd: %s", Boolean.valueOf(z10));
        this.f13478c = z10;
    }
}
