package com.huawei.openalliance.ad.beans.parameter;

import com.huawei.hms.ads.App;
import com.huawei.hms.ads.RequestOptions;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.annotations.b;
import com.huawei.openalliance.ad.annotations.d;
import com.huawei.openalliance.ad.beans.metadata.ImpEX;
import com.huawei.openalliance.ad.beans.metadata.Location;
import com.huawei.openalliance.ad.beans.metadata.Video;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.ai;
import com.huawei.openalliance.ad.utils.ax;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class AdSlotParam {
    private static final String TAG = "AdSlotParam";
    private Integer adHeight;
    private List<String> adIds;
    private int adType;
    private Integer adWidth;
    private Integer adsLocSwitch;
    private String agcAaid;
    private Integer allowMobileTraffic;
    private App appInfo;
    private Integer bannerRefFlag;
    private String belongCountry;
    private Integer brand;
    private String contentBundle;

    @d
    private Map<String, String> contentBundleMap;
    private String contentUrl;
    private List<String> detailedCreativeTypeList;
    private int deviceType;
    private Integer endMode;
    private int gender;
    private Integer gpsSwitch;
    private int height;
    private Integer imageOrientation;
    private boolean isPreload;
    private boolean isRequestMultipleImages;
    private Integer isSmart;
    private Set<String> keyWordsSet;
    private Integer linkedMode;
    private Location location;
    private int maxCount;
    private Integer mediaGpsSwitch;
    private boolean needDownloadImage;
    private int orientation;
    private String requestAgent;
    private String requestId;
    private RequestOptions requestOptions;
    private String requestSequence;
    private Integer requestType;
    private Integer sdkType;
    private boolean sharePd;
    private Integer splashStartMode;
    private Integer splashType;
    private boolean supportTptAd;
    private boolean test;
    private String testDeviceId;
    private int totalDuration;
    private String uiEngineVer;
    private Map<String, Integer> unsupportedTags;
    private Video video;
    private int width;

    public static final class a {
        private Map<String, Integer> A;
        private Video D;
        private String S;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private android.location.Location f13117a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private RequestOptions f13118b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f13119c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f13120d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f13121e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Set<String> f13122f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private int f13123g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private Integer f13124h;
        private Integer j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        private String f13126k;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        private Integer f13128m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        private Integer f13129n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        private Integer f13130o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        private App f13131p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        private int f13132q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        private Integer f13133r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        private Integer f13134s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        private String f13135t;
        private List<String> u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        private Integer f13136v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        private String f13137w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        private Map<String, String> f13138x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        private String f13139y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        private Integer f13140z;
        private List<String> Code = new ArrayList(0);
        private int V = 1;
        private boolean I = false;
        private int Z = 4;
        private int B = 0;
        private int C = 0;
        private boolean F = false;
        private int L = 3;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private boolean f13125i = true;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        private boolean f13127l = true;
        private boolean E = false;

        @b
        public a B(int i10) {
            this.f13123g = i10;
            return this;
        }

        public a B(String str) {
            this.f13135t = str;
            return this;
        }

        public Integer B() {
            return this.f13128m;
        }

        public void B(Integer num) {
            this.f13133r = num;
        }

        @b
        public a C(int i10) {
            this.L = i10;
            return this;
        }

        public a C(Integer num) {
            this.f13134s = num;
            return this;
        }

        @b
        public a C(String str) {
            Map<String, String> map = (Map) aa.V(str, Map.class, new Class[0]);
            if (ai.Code(map)) {
                ex.I(AdSlotParam.TAG, "contentBundle info is empty or not json string");
                return this;
            }
            String strV = AdSlotParam.V(map);
            this.f13138x = map;
            this.f13137w = strV;
            return this;
        }

        public Integer C() {
            return this.f13129n;
        }

        public Location Code() {
            android.location.Location location = this.f13117a;
            if (location == null) {
                return null;
            }
            return new Location(Double.valueOf(location.getLongitude()), Double.valueOf(this.f13117a.getLatitude()));
        }

        @b
        public a Code(int i10) {
            this.V = i10;
            return this;
        }

        @b
        public a Code(android.location.Location location) {
            this.f13117a = location;
            return this;
        }

        public a Code(App app) {
            this.f13131p = app;
            return this;
        }

        @b
        public a Code(RequestOptions requestOptions) {
            this.f13118b = requestOptions;
            return this;
        }

        @b
        public a Code(Boolean bool) {
            this.F = bool.booleanValue();
            return this;
        }

        @b
        public a Code(Integer num) {
            this.f13124h = num;
            return this;
        }

        @b
        public a Code(String str) {
            this.S = str;
            return this;
        }

        @b
        public a Code(List<String> list) {
            this.Code = list;
            return this;
        }

        @b
        public a Code(Map<String, Integer> map) {
            this.A = map;
            return this;
        }

        @b
        public a Code(Set<String> set) {
            this.f13122f = set;
            return this;
        }

        @b
        public a Code(boolean z10) {
            this.I = z10;
            return this;
        }

        @b
        public void Code(Video video) {
            this.D = video;
        }

        @b
        public a D(int i10) {
            this.f13132q = i10;
            return this;
        }

        public String D() {
            return this.f13135t;
        }

        @b
        public a F(int i10) {
            this.j = Integer.valueOf(i10);
            return this;
        }

        public Integer F() {
            return this.f13133r;
        }

        @b
        public a I(int i10) {
            this.B = i10;
            return this;
        }

        @b
        public a I(Integer num) {
            this.f13129n = num;
            return this;
        }

        @b
        public a I(String str) {
            this.f13121e = str;
            return this;
        }

        @b
        public void I(boolean z10) {
            this.f13127l = z10;
        }

        public boolean I() {
            return this.f13127l;
        }

        public a L(int i10) {
            this.f13130o = Integer.valueOf(i10);
            return this;
        }

        public Integer L() {
            return this.f13136v;
        }

        @b
        public a S(int i10) {
            this.f13119c = i10;
            return this;
        }

        public a S(String str) {
            this.f13139y = str;
            return this;
        }

        @b
        public AdSlotParam S() {
            return new AdSlotParam(this);
        }

        public void S(Integer num) {
            this.f13136v = num;
        }

        public RequestOptions V() {
            return this.f13118b;
        }

        @b
        public a V(int i10) {
            this.Z = i10;
            return this;
        }

        @b
        public a V(Integer num) {
            this.f13128m = num;
            return this;
        }

        @b
        public a V(String str) {
            this.f13120d = str;
            return this;
        }

        @b
        public a V(List<Integer> list) {
            if (list != null) {
                if (list.size() > 100) {
                    list = list.subList(0, 100);
                }
                this.u = new ArrayList(list.size());
                Iterator<Integer> it = list.iterator();
                while (it.hasNext()) {
                    this.u.add(Integer.toString(it.next().intValue()));
                }
            }
            return this;
        }

        @b
        public a V(boolean z10) {
            this.f13125i = z10;
            return this;
        }

        @b
        public a Z(int i10) {
            this.C = i10;
            return this;
        }

        @b
        public a Z(Integer num) {
            this.f13140z = num;
            return this;
        }

        @b
        public a Z(String str) {
            this.f13126k = str;
            return this;
        }

        public a Z(boolean z10) {
            this.E = z10;
            return this;
        }

        public List<String> Z() {
            return this.u;
        }

        public String a() {
            return this.f13139y;
        }
    }

    @b
    public AdSlotParam() {
        this.isPreload = false;
        this.sharePd = true;
        this.adType = 3;
        this.needDownloadImage = false;
        this.isRequestMultipleImages = true;
        this.supportTptAd = false;
    }

    private AdSlotParam(a aVar) {
        this.isPreload = false;
        this.sharePd = true;
        this.adType = 3;
        this.needDownloadImage = false;
        this.isRequestMultipleImages = true;
        this.supportTptAd = false;
        this.adIds = aVar.Code;
        this.orientation = aVar.V;
        this.test = aVar.I;
        this.deviceType = aVar.Z;
        this.width = aVar.B;
        this.height = aVar.C;
        this.requestSequence = aVar.S;
        this.video = aVar.D;
        this.isPreload = aVar.F;
        this.adType = aVar.L;
        this.requestOptions = aVar.f13118b;
        this.location = aVar.Code();
        this.gender = aVar.f13119c;
        this.contentUrl = aVar.f13120d;
        this.requestAgent = aVar.f13121e;
        this.keyWordsSet = aVar.f13122f;
        this.maxCount = aVar.f13123g;
        this.isSmart = aVar.f13124h;
        this.needDownloadImage = aVar.f13125i;
        this.imageOrientation = aVar.j;
        this.testDeviceId = aVar.f13126k;
        this.isRequestMultipleImages = aVar.f13127l;
        this.adWidth = aVar.f13128m;
        this.adHeight = aVar.f13129n;
        this.allowMobileTraffic = aVar.f13130o;
        this.appInfo = aVar.f13131p;
        this.totalDuration = aVar.f13132q;
        this.brand = aVar.f13133r;
        this.bannerRefFlag = aVar.f13134s;
        this.requestId = aVar.f13135t;
        this.detailedCreativeTypeList = aVar.u;
        this.requestType = aVar.f13136v;
        this.contentBundle = aVar.f13137w;
        this.contentBundleMap = aVar.f13138x;
        this.agcAaid = aVar.f13139y;
        this.endMode = aVar.f13140z;
        this.unsupportedTags = aVar.A;
        this.supportTptAd = aVar.E;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String V(Map<String, String> map) {
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            arrayList.add(new ImpEX(entry.getKey(), ax.S(entry.getValue())));
        }
        HashMap map2 = new HashMap();
        map2.put("contentBundle", arrayList);
        return aa.V(map2);
    }

    public RequestOptions B() {
        return this.requestOptions;
    }

    public void B(int i10) {
        this.height = i10;
    }

    public void B(Integer num) {
        this.splashStartMode = num;
    }

    public void B(String str) {
        Map map = (Map) aa.V(str, Map.class, new Class[0]);
        if (ai.Code(map) || ai.Code(this.contentBundleMap)) {
            if (ai.Code(map)) {
                return;
            }
            ex.V(TAG, "set auto content Bundle");
            Map map2 = (Map) aa.V(str, Map.class, new Class[0]);
            if (ai.Code(map2)) {
                ex.I(TAG, "auto contentBundle info is empty or not json string");
                return;
            } else {
                this.contentBundle = V((Map<String, String>) map2);
                return;
            }
        }
        ex.V(TAG, "merge auto content Bundle");
        for (Map.Entry entry : map.entrySet()) {
            String str2 = (String) entry.getKey();
            String str3 = (String) entry.getValue();
            if (!this.contentBundleMap.containsKey(str2) && !ax.Code(str3)) {
                this.contentBundleMap.put(str2, (String) map.get(str2));
            }
        }
        if (this.contentBundleMap.containsKey("content") && this.contentBundleMap.containsKey("contentAuto")) {
            this.contentBundleMap.remove("contentAuto");
        }
        this.contentBundle = V(this.contentBundleMap);
    }

    public Integer C() {
        return this.allowMobileTraffic;
    }

    public void C(Integer num) {
        this.adsLocSwitch = num;
    }

    public List<String> Code() {
        return this.adIds;
    }

    public void Code(int i10) {
        this.adType = i10;
    }

    public void Code(App app) {
        this.appInfo = app;
    }

    public void Code(RequestOptions requestOptions) {
        this.requestOptions = requestOptions;
    }

    public void Code(Location location) {
        this.location = location;
    }

    public void Code(Integer num) {
        this.adWidth = num;
    }

    public void Code(String str) {
        this.belongCountry = str;
    }

    public void Code(boolean z10) {
        this.isPreload = z10;
    }

    public Integer D() {
        return this.adsLocSwitch;
    }

    public void D(Integer num) {
        this.brand = num;
    }

    public Integer F() {
        return this.splashStartMode;
    }

    public void F(Integer num) {
        this.mediaGpsSwitch = num;
    }

    public int I() {
        return this.deviceType;
    }

    public void I(int i10) {
        this.deviceType = i10;
    }

    public void I(Integer num) {
        this.allowMobileTraffic = num;
    }

    public void I(String str) {
        this.agcAaid = str;
    }

    public Integer L() {
        return this.gpsSwitch;
    }

    public void L(Integer num) {
        this.linkedMode = num;
    }

    public Integer S() {
        return this.splashType;
    }

    public void S(Integer num) {
        this.gpsSwitch = num;
    }

    public int V() {
        return this.orientation;
    }

    public void V(int i10) {
        this.orientation = i10;
    }

    public void V(Integer num) {
        this.adHeight = num;
    }

    public void V(String str) {
        this.requestId = str;
    }

    public void V(boolean z10) {
        this.sharePd = z10;
    }

    public Location Z() {
        return this.location;
    }

    public void Z(int i10) {
        this.width = i10;
    }

    public void Z(Integer num) {
        this.splashType = num;
    }

    public void Z(String str) {
        this.uiEngineVer = str;
    }

    public Integer a() {
        return this.mediaGpsSwitch;
    }

    public void a(Integer num) {
        this.sdkType = num;
    }

    public Integer b() {
        return this.brand;
    }

    public String c() {
        return this.requestId;
    }

    public List<String> d() {
        return this.detailedCreativeTypeList;
    }

    public String e() {
        return this.agcAaid;
    }

    public Integer f() {
        return this.endMode;
    }

    public AdSlotParam g() {
        AdSlotParam adSlotParam = new AdSlotParam();
        adSlotParam.adIds = this.adIds;
        adSlotParam.orientation = this.orientation;
        adSlotParam.test = this.test;
        adSlotParam.deviceType = this.deviceType;
        adSlotParam.width = this.width;
        adSlotParam.height = this.height;
        adSlotParam.requestSequence = this.requestSequence;
        adSlotParam.video = this.video;
        adSlotParam.isPreload = this.isPreload;
        adSlotParam.sharePd = this.sharePd;
        adSlotParam.requestOptions = this.requestOptions;
        adSlotParam.location = this.location;
        adSlotParam.gender = this.gender;
        adSlotParam.contentUrl = this.contentUrl;
        adSlotParam.requestAgent = this.requestAgent;
        adSlotParam.keyWordsSet = this.keyWordsSet;
        adSlotParam.maxCount = this.maxCount;
        adSlotParam.belongCountry = this.belongCountry;
        adSlotParam.isSmart = this.isSmart;
        adSlotParam.needDownloadImage = this.needDownloadImage;
        adSlotParam.imageOrientation = this.imageOrientation;
        adSlotParam.isRequestMultipleImages = this.isRequestMultipleImages;
        adSlotParam.adWidth = this.adWidth;
        adSlotParam.adHeight = this.adHeight;
        adSlotParam.allowMobileTraffic = this.allowMobileTraffic;
        adSlotParam.totalDuration = this.totalDuration;
        adSlotParam.splashStartMode = this.splashStartMode;
        adSlotParam.splashType = this.splashType;
        adSlotParam.adsLocSwitch = this.adsLocSwitch;
        adSlotParam.gpsSwitch = this.gpsSwitch;
        adSlotParam.mediaGpsSwitch = this.mediaGpsSwitch;
        adSlotParam.brand = this.brand;
        adSlotParam.bannerRefFlag = this.bannerRefFlag;
        adSlotParam.detailedCreativeTypeList = this.detailedCreativeTypeList;
        adSlotParam.requestType = this.requestType;
        adSlotParam.contentBundle = this.contentBundle;
        adSlotParam.contentBundleMap = this.contentBundleMap;
        adSlotParam.agcAaid = this.agcAaid;
        adSlotParam.endMode = this.endMode;
        adSlotParam.unsupportedTags = this.unsupportedTags;
        adSlotParam.supportTptAd = this.supportTptAd;
        return adSlotParam;
    }

    public Integer h() {
        return this.linkedMode;
    }
}
