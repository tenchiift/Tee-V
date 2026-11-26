package com.huawei.openalliance.ad.inter;

import android.content.Context;
import android.location.Location;
import android.text.TextUtils;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.cj;
import com.huawei.hms.ads.cz;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.jd;
import com.huawei.openalliance.ad.beans.inner.PlacementAdReqParam;
import com.huawei.openalliance.ad.beans.metadata.Video;
import com.huawei.openalliance.ad.beans.parameter.AdSlotParam;
import com.huawei.openalliance.ad.constant.ag;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.ipc.CallResult;
import com.huawei.openalliance.ad.ipc.RemoteCallResultCallback;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.ad;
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
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class o {
    private com.huawei.openalliance.ad.inter.listeners.p B;
    private int C;
    private boolean D;
    private int F;
    private Context I;
    private boolean L;
    private String S;
    private b V;
    private final String[] Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private RequestOptions f13500a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Location f13501b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f13502c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f13503d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private long f13504e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f13505f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f13506g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f13507h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f13508i;
    private Set<String> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Integer f13509k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f13510l;

    public static final class a {
        private int B;
        private boolean C;
        private Context Code;
        private Location D;
        private RequestOptions F;
        private int I = 4;
        private Integer L;
        private boolean S;
        private String[] V;
        private String Z;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f13511a;

        public a(Context context) {
            this.Code = context.getApplicationContext();
        }

        public int B() {
            return this.B;
        }

        public boolean C() {
            return this.C;
        }

        public a Code(int i10) {
            this.I = i10;
            return this;
        }

        public a Code(Location location) {
            this.D = location;
            return this;
        }

        public a Code(RequestOptions requestOptions) {
            this.F = requestOptions;
            return this;
        }

        public a Code(Integer num) {
            this.L = num;
            return this;
        }

        public a Code(String str) {
            this.Z = str;
            return this;
        }

        public a Code(boolean z10) {
            this.C = z10;
            return this;
        }

        public a Code(String[] strArr) {
            if (strArr != null) {
                this.V = (String[]) Arrays.copyOf(strArr, strArr.length);
                return this;
            }
            this.V = null;
            return this;
        }

        public o Code() {
            return new o(this);
        }

        public Context F() {
            return this.Code;
        }

        public int I() {
            return this.I;
        }

        public boolean S() {
            return this.S;
        }

        public a V(boolean z10) {
            this.S = z10;
            return this;
        }

        public String[] V() {
            String[] strArr = this.V;
            return strArr != null ? (String[]) Arrays.copyOf(strArr, strArr.length) : new String[0];
        }

        public String Z() {
            return this.Z;
        }
    }

    public enum b {
        IDLE,
        LOADING
    }

    private o(a aVar) {
        this.V = b.IDLE;
        if (!w.Code(aVar.Code)) {
            this.Z = new String[0];
            return;
        }
        this.I = aVar.F();
        String[] strArrV = aVar.V();
        if (ad.Code(strArrV)) {
            this.Z = new String[0];
        } else {
            String[] strArr = new String[strArrV.length];
            this.Z = strArr;
            System.arraycopy(strArrV, 0, strArr, 0, strArrV.length);
        }
        this.C = aVar.I();
        this.S = aVar.Z();
        this.F = aVar.B();
        this.D = aVar.C();
        this.L = aVar.S();
        this.f13501b = aVar.D;
        this.f13500a = aVar.F;
        this.f13509k = aVar.L;
        this.f13510l = aVar.f13511a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(AdSlotParam.a aVar, PlacementAdReqParam placementAdReqParam) {
        jd.Code(this.I, ez.f15654g, aVar.S(), aa.V(placementAdReqParam), new RemoteCallResultCallback<String>() { // from class: com.huawei.openalliance.ad.inter.o.2
            @Override // com.huawei.openalliance.ad.ipc.RemoteCallResultCallback
            public void onRemoteCallResult(String str, CallResult<String> callResult) {
                o oVar;
                int code;
                o.this.f13505f = System.currentTimeMillis();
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
                                    if (o.this.f13502c == null) {
                                        o.this.f13502c = adContentData.K();
                                    }
                                    arrayList.add(new com.huawei.openalliance.ad.inter.data.o(adContentData));
                                }
                                map2.put(str2, arrayList);
                            }
                        }
                        if (!ai.Code(map2)) {
                            o.this.Code(map2);
                        }
                        o.this.V = b.IDLE;
                    }
                    oVar = o.this;
                } else {
                    oVar = o.this;
                    code = callResult.getCode();
                }
                oVar.I(code);
                o.this.V = b.IDLE;
            }
        }, String.class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(final Map<String, List<com.huawei.openalliance.ad.inter.data.h>> map) {
        StringBuilder sb2 = new StringBuilder("onAdsLoaded, size:");
        sb2.append(map == null ? 0 : map.size());
        ex.V("PlacementAdLoader", sb2.toString());
        if (this.B != null) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.o.3
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.inter.listeners.p pVar = o.this.B;
                    o.this.f13504e = System.currentTimeMillis();
                    if (pVar != null) {
                        pVar.Code(map);
                    }
                    cz.Code(o.this.I, 200, o.this.f13502c, 60, map, o.this.f13503d, o.this.f13504e, o.this.f13505f);
                }
            });
        }
    }

    private void Code(boolean z10, int i10, int i11) {
        this.f13503d = w.Code();
        ex.V("PlacementAdLoader", "loadAds");
        if (!w.Code(this.I)) {
            ex.I("PlacementAdLoader", "api level too low");
            I(1001);
            return;
        }
        if (!Z(this.S)) {
            ex.I("PlacementAdLoader", "extra info is invalid");
            I(ag.Y);
            return;
        }
        b bVar = b.LOADING;
        if (bVar == this.V) {
            ex.V("PlacementAdLoader", "waiting for request finish");
            I(801);
            return;
        }
        String[] strArr = this.Z;
        if (strArr == null || strArr.length == 0) {
            ex.I("PlacementAdLoader", "empty ad ids");
            I(802);
            return;
        }
        if (i10 <= 0) {
            ex.I("PlacementAdLoader", "invalid totalDuration.");
            I(ag.Y);
            return;
        }
        if (i11 < 0) {
            ex.I("PlacementAdLoader", "invalid maxCount");
            I(ag.Y);
            return;
        }
        this.V = bVar;
        af.Code(this.I, this.f13500a);
        Video video = new Video(this.F);
        final AdSlotParam.a aVar = new AdSlotParam.a();
        aVar.Code(Arrays.asList(this.Z)).V(this.C).Code(Boolean.valueOf(z10)).Code(1).I(com.huawei.openalliance.ad.utils.d.Z(this.I)).Z(com.huawei.openalliance.ad.utils.d.B(this.I)).Code(this.D).Code(cj.Code(this.f13500a)).Code(this.f13501b).B(i11).D(i10).C(this.f13510l).Code(video);
        Integer num = this.f13509k;
        if (num != null) {
            aVar.S(num);
        }
        final PlacementAdReqParam placementAdReqParam = new PlacementAdReqParam();
        placementAdReqParam.Code(this.S);
        placementAdReqParam.Code(this.L);
        placementAdReqParam.Code(this.f13503d);
        com.huawei.openalliance.ad.utils.g.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.o.1
            @Override // java.lang.Runnable
            public void run() {
                o.this.Code(aVar, placementAdReqParam);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I(final int i10) {
        ex.V("PlacementAdLoader", "onAdFailed, errorCode:" + i10);
        if (this.B != null) {
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.inter.o.4
                @Override // java.lang.Runnable
                public void run() {
                    com.huawei.openalliance.ad.inter.listeners.p pVar = o.this.B;
                    o.this.f13504e = System.currentTimeMillis();
                    if (pVar != null) {
                        pVar.I(i10);
                    }
                    cz.Code(o.this.I, i10, o.this.f13502c, 60, null, o.this.f13503d, o.this.f13504e, o.this.f13505f);
                }
            });
        }
    }

    private boolean Z(String str) {
        if (TextUtils.isEmpty(str)) {
            return true;
        }
        try {
            new JSONObject(str);
            return true;
        } catch (JSONException unused) {
            ex.I("PlacementAdLoader", "extra info is not json string");
            return false;
        }
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.p pVar) {
        this.B = pVar;
        Code(false, 300, 1);
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.p pVar, int i10) {
        Code(pVar, i10, 0);
    }

    public void Code(com.huawei.openalliance.ad.inter.listeners.p pVar, int i10, int i11) {
        this.B = pVar;
        Code(false, i10, i11);
    }

    public void Code(String str) {
        this.f13510l = str;
    }

    public void Code(Set<String> set) {
        this.j = set;
    }

    public void I(String str) {
        this.f13508i = str;
    }

    public void V(int i10) {
        this.f13506g = i10;
    }

    public void V(String str) {
        this.f13507h = str;
    }
}
