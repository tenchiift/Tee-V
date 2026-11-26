package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.annotations.OuterVisible;
import com.huawei.openalliance.ad.ppskit.annotations.SecretField;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class cp {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18525a = "hiad_sp_properties_cache";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18526b = "hiad_sp_sec_properties_cache";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18527c = "hiad_sp_nor_properties_cache";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18528d = "hiad_sp_tag_cache";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18529e = "cache_data";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18530f = "PropertiesCache";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final byte[] f18531g = new byte[0];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final byte[] f18532h = new byte[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final byte[] f18533i = new byte[0];
    private static final byte[] j = new byte[0];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final byte[] f18534k = new byte[0];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static cp f18535l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private a f18536m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private d f18537n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private c f18538o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private e f18539p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private Context f18540q;

    public static final class a extends b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        Integer f18544a;

        @OuterVisible
        List<String> aVideoCodec;

        @OuterVisible
        String acceler;

        @OuterVisible
        String agCountryCode;

        @OuterVisible
        String agVersion;

        @OuterVisible
        String arEngineVersion;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f18545b;

        @OuterVisible
        String baro;

        @OuterVisible
        Boolean baseLocationSwitch;

        @OuterVisible
        String battery;

        @OuterVisible
        String charging;

        @OuterVisible
        String countryCode;

        @OuterVisible
        String cpuCoreCnt;

        @OuterVisible
        String cpuModel;

        @OuterVisible
        String cpuSpeed;

        @OuterVisible
        String deviceMark;

        @OuterVisible
        String emuiVersionName;

        @OuterVisible
        String freeSto;

        @OuterVisible
        String gaid;

        @OuterVisible
        Boolean gaidLimit;

        @OuterVisible
        Integer grpIdCode;

        @OuterVisible
        String gyro;

        @OuterVisible
        Boolean hasAccAndRotate;

        @OuterVisible
        String hmsVersion;

        @OuterVisible
        String hosVersionName;

        @OuterVisible
        String hsfVersion;

        @OuterVisible
        String insAppTypes;

        @OuterVisible
        Boolean isDebug;

        @OuterVisible
        Boolean isEmulator;

        @OuterVisible
        String isHonorPhone;

        @OuterVisible
        String isHuaweiPhone;

        @OuterVisible
        Boolean isLimitTracking;

        @OuterVisible
        Boolean isProxy;

        @OuterVisible
        Boolean isTv;

        @OuterVisible
        String magicuiVersionName;

        @OuterVisible
        String magnet;

        @OuterVisible
        String memorySize;

        @OuterVisible
        String oaid;

        @OuterVisible
        String pdtName;

        @OuterVisible
        String routerCountry;

        @OuterVisible
        String storageSize;

        @OuterVisible
        String sysIntegrity;

        @OuterVisible
        String totalMem;

        @OuterVisible
        String totalSto;

        @OuterVisible
        Integer type;

        @OuterVisible
        Boolean usb;

        @OuterVisible
        String useragent;

        @OuterVisible
        String uuid;

        @OuterVisible
        String vendCountry;

        @OuterVisible
        String vendor;

        @OuterVisible
        String wifiName;

        @OuterVisible
        String xrKitAppVersion;

        @OuterVisible
        public a() {
            super();
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.cp.b
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] and merged with bridge method [inline-methods] */
        public a clone() {
            a aVar = new a();
            aVar.useragent = this.useragent;
            aVar.isHuaweiPhone = this.isHuaweiPhone;
            aVar.isHonorPhone = this.isHonorPhone;
            aVar.hsfVersion = this.hsfVersion;
            aVar.emuiVersionName = this.emuiVersionName;
            aVar.magicuiVersionName = this.magicuiVersionName;
            aVar.hosVersionName = this.hosVersionName;
            aVar.hmsVersion = this.hmsVersion;
            aVar.countryCode = this.countryCode;
            aVar.agVersion = this.agVersion;
            aVar.agCountryCode = this.agCountryCode;
            aVar.sysIntegrity = this.sysIntegrity;
            aVar.oaid = this.oaid;
            aVar.isLimitTracking = this.isLimitTracking;
            aVar.deviceMark = this.deviceMark;
            aVar.wifiName = this.wifiName;
            aVar.pdtName = this.pdtName;
            aVar.cpuModel = this.cpuModel;
            aVar.cpuCoreCnt = this.cpuCoreCnt;
            aVar.cpuSpeed = this.cpuSpeed;
            aVar.totalMem = this.totalMem;
            aVar.totalSto = this.totalSto;
            aVar.freeSto = this.freeSto;
            aVar.vendor = this.vendor;
            aVar.vendCountry = this.vendCountry;
            aVar.routerCountry = this.routerCountry;
            aVar.gyro = this.gyro;
            aVar.acceler = this.acceler;
            aVar.magnet = this.magnet;
            aVar.baro = this.baro;
            aVar.battery = this.battery;
            aVar.charging = this.charging;
            aVar.baseLocationSwitch = this.baseLocationSwitch;
            aVar.arEngineVersion = this.arEngineVersion;
            aVar.xrKitAppVersion = this.xrKitAppVersion;
            aVar.f18544a = this.f18544a;
            aVar.f18545b = this.f18545b;
            aVar.isTv = this.isTv;
            aVar.type = this.type;
            aVar.gaid = this.gaid;
            aVar.gaidLimit = this.gaidLimit;
            aVar.hasAccAndRotate = this.hasAccAndRotate;
            aVar.aVideoCodec = this.aVideoCodec;
            aVar.isProxy = this.isProxy;
            aVar.isDebug = this.isDebug;
            aVar.usb = this.usb;
            aVar.isEmulator = this.isEmulator;
            aVar.grpIdCode = this.grpIdCode;
            aVar.insAppTypes = this.insAppTypes;
            aVar.storageSize = this.storageSize;
            aVar.memorySize = this.memorySize;
            return aVar;
        }
    }

    public static class b implements Cloneable {
        private b() {
        }

        @Override // 
        /* JADX INFO: renamed from: b */
        public b clone() {
            return new b();
        }
    }

    public static final class c extends b {

        @OuterVisible
        String brand;

        @OuterVisible
        String freeSdcard;

        @OuterVisible
        Boolean isChildMode;

        @OuterVisible
        String isHonor6UpPhone;

        @OuterVisible
        String isHuaweiPhoneNew;

        @OuterVisible
        Boolean isWelinkUser;

        @OuterVisible
        String maker;

        @OuterVisible
        String model;

        @OuterVisible
        Integer sdkType;

        @OuterVisible
        String wifiLevel;

        @OuterVisible
        public c() {
            super();
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.cp.b
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public c clone() {
            c cVar = new c();
            cVar.isHuaweiPhoneNew = this.isHuaweiPhoneNew;
            cVar.isHonor6UpPhone = this.isHonor6UpPhone;
            cVar.sdkType = this.sdkType;
            cVar.brand = this.brand;
            cVar.maker = this.maker;
            cVar.model = this.model;
            cVar.wifiLevel = this.wifiLevel;
            cVar.freeSdcard = this.freeSdcard;
            cVar.isWelinkUser = this.isWelinkUser;
            cVar.isChildMode = this.isChildMode;
            return cVar;
        }
    }

    public static final class d extends b {

        @SecretField
        String androidTag;

        @SecretField
        String deviceTag;

        @SecretField
        String groupId;

        @SecretField
        String hiadUTag;

        @OuterVisible
        public d() {
            super();
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.cp.b
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public d clone() {
            d dVar = new d();
            dVar.deviceTag = this.deviceTag;
            dVar.androidTag = this.androidTag;
            dVar.groupId = this.groupId;
            dVar.hiadUTag = this.hiadUTag;
            return dVar;
        }
    }

    public static final class e extends b {

        @OuterVisible
        String tag;

        @OuterVisible
        public e() {
            super();
        }

        @Override // com.huawei.openalliance.ad.ppskit.utils.cp.b
        /* JADX INFO: renamed from: b */
        public b clone() {
            e eVar = new e();
            eVar.tag = this.tag;
            return eVar;
        }
    }

    private cp(Context context) {
        this.f18540q = ah.f(context.getApplicationContext());
    }

    public static cp a(Context context) {
        cp cpVar;
        synchronized (j) {
            try {
                if (f18535l == null) {
                    f18535l = new cp(context);
                }
                cpVar = f18535l;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return cpVar;
    }

    private void a(a aVar) {
        a(aVar, an().edit());
    }

    private void a(b bVar, final SharedPreferences.Editor editor) {
        if (bVar == null) {
            return;
        }
        final b bVarClone = bVar.clone();
        r.d(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.cp.1
            @Override // java.lang.Runnable
            public void run() {
                editor.putString(cp.f18529e, bq.b(cp.this.f18540q, bVarClone));
                editor.commit();
            }
        });
    }

    private void a(c cVar) {
        a(cVar, ap().edit());
    }

    private void a(d dVar) {
        a(dVar, ao().edit());
    }

    private void a(e eVar) {
        a(eVar, aq().edit());
    }

    private SharedPreferences an() {
        return this.f18540q.getSharedPreferences(f18525a, 4);
    }

    private SharedPreferences ao() {
        return this.f18540q.getSharedPreferences(f18526b, 4);
    }

    private SharedPreferences ap() {
        return this.f18540q.getSharedPreferences(f18527c, 4);
    }

    private SharedPreferences aq() {
        return this.f18540q.getSharedPreferences(f18528d, 4);
    }

    private void ar() {
        if (this.f18539p == null) {
            String string = aq().getString(f18529e, null);
            e eVar = TextUtils.isEmpty(string) ? null : (e) bq.b(this.f18540q, string, e.class, new Class[0]);
            if (eVar == null) {
                eVar = new e();
            }
            this.f18539p = eVar;
        }
    }

    private void as() {
        if (this.f18536m == null) {
            a aVar = null;
            String string = an().getString(f18529e, null);
            if (string != null && string.length() > 0) {
                aVar = (a) bq.b(this.f18540q, string, a.class, new Class[0]);
            }
            if (aVar == null) {
                aVar = new a();
            }
            this.f18536m = aVar;
        }
    }

    private void at() {
        if (this.f18537n == null) {
            d dVar = null;
            String string = ao().getString(f18529e, null);
            if (string != null && string.length() > 0) {
                dVar = (d) bq.b(this.f18540q, string, d.class, new Class[0]);
            }
            if (dVar == null) {
                dVar = new d();
            }
            this.f18537n = dVar;
        }
    }

    private void au() {
        if (this.f18538o == null) {
            c cVar = null;
            String string = ap().getString(f18529e, null);
            if (string != null && string.length() > 0) {
                cVar = (c) bq.b(this.f18540q, string, c.class, new Class[0]);
            }
            if (cVar == null) {
                cVar = new c();
            }
            this.f18538o = cVar;
        }
    }

    public String A() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.gyro;
        }
        return str;
    }

    public void A(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.battery = str;
            a(aVar);
        }
    }

    public String B() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.acceler;
        }
        return str;
    }

    public void B(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.charging = str;
            a(aVar);
        }
    }

    public String C() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.magnet;
        }
        return str;
    }

    public void C(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.arEngineVersion = str;
            a(aVar);
        }
    }

    public String D() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.baro;
        }
        return str;
    }

    public void D(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.xrKitAppVersion = str;
            a(aVar);
        }
    }

    public String E() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.battery;
        }
        return str;
    }

    public void E(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.f18545b = str;
            a(aVar);
        }
    }

    public String F() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.charging;
        }
        return str;
    }

    public void F(String str) {
        synchronized (f18533i) {
            try {
                at();
                d dVar = this.f18537n;
                if (dVar != null) {
                    dVar.androidTag = str;
                    a(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void G(String str) {
        synchronized (f18533i) {
            try {
                at();
                d dVar = this.f18537n;
                if (dVar != null) {
                    dVar.hiadUTag = str;
                    a(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public boolean G() {
        synchronized (f18532h) {
            try {
                as();
                Boolean bool = this.f18536m.baseLocationSwitch;
                if (bool == null) {
                    return false;
                }
                return bool.booleanValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String H() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.arEngineVersion;
        }
        return str;
    }

    public void H(String str) {
        synchronized (f18533i) {
            try {
                at();
                d dVar = this.f18537n;
                if (dVar != null) {
                    dVar.groupId = str;
                    a(dVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String I() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.xrKitAppVersion;
        }
        return str;
    }

    public void I(String str) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.gaid = str;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer J() {
        Integer num;
        synchronized (f18532h) {
            as();
            num = this.f18536m.f18544a;
        }
        return num;
    }

    public void J(String str) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.memorySize = str;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String K() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.f18545b;
        }
        return str;
    }

    public void K(String str) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.storageSize = str;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean L() {
        synchronized (f18532h) {
            try {
                as();
                Boolean bool = this.f18536m.isTv;
                if (bool != null) {
                    return bool;
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void L(String str) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.brand = str;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean M() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.isWelinkUser;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void M(String str) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.wifiLevel = str;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean N() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.isChildMode;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void N(String str) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.freeSdcard = str;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Integer O() {
        synchronized (f18532h) {
            try {
                as();
                Integer num = this.f18536m.type;
                if (num != null) {
                    return num;
                }
                return null;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void O(String str) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.model = str;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String P() {
        String str;
        synchronized (f18533i) {
            try {
                at();
                d dVar = this.f18537n;
                str = dVar == null ? "" : dVar.androidTag;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public void P(String str) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.maker = str;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String Q() {
        String str;
        synchronized (f18533i) {
            at();
            d dVar = this.f18537n;
            str = dVar == null ? null : dVar.hiadUTag;
        }
        return str;
    }

    public String R() {
        String str;
        synchronized (f18533i) {
            try {
                at();
                d dVar = this.f18537n;
                str = dVar == null ? "" : dVar.groupId;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public String S() {
        String str;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                str = aVar == null ? "" : aVar.gaid;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public Boolean T() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.gaidLimit;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean U() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.hasAccAndRotate;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public List<String> V() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.aVideoCodec;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean W() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.isProxy;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean X() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.isDebug;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean Y() {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null) {
                    return null;
                }
                return aVar.usb;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Boolean Z() {
        Boolean bool;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null || (bool = aVar.isEmulator) == null) {
                    return null;
                }
                return bool;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a() {
        synchronized (f18532h) {
            as();
        }
        synchronized (f18533i) {
            at();
            au();
        }
        synchronized (f18531g) {
            ar();
        }
    }

    public void a(int i10) {
        synchronized (f18532h) {
            as();
            this.f18536m.type = Integer.valueOf(i10);
            a(this.f18536m);
        }
    }

    public void a(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.gaidLimit = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(Integer num) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.f18544a = num;
            a(aVar);
        }
    }

    public void a(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.useragent = str;
            a(aVar);
        }
    }

    public void a(String str, Boolean bool) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.oaid = str;
            aVar.isLimitTracking = bool;
            a(aVar);
        }
    }

    public void a(List<String> list) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.aVideoCodec = list;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(Map<String, String> map) {
        synchronized (f18531g) {
            try {
                ar();
                e eVar = this.f18539p;
                if (eVar != null) {
                    eVar.tag = bq.b(map);
                    a(this.f18539p);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(boolean z10) {
        synchronized (f18532h) {
            as();
            this.f18536m.isHuaweiPhone = String.valueOf(z10);
            a(this.f18536m);
        }
    }

    public int aa() {
        Integer num;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar == null || (num = aVar.grpIdCode) == null) {
                    return 8;
                }
                return num.intValue();
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ab() {
        String str;
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null || (str = cVar.isHuaweiPhoneNew) == null) {
                    return null;
                }
                return str;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ac() {
        String str;
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null || (str = cVar.isHonor6UpPhone) == null) {
                    return null;
                }
                return str;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ad() {
        String str;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                str = aVar == null ? "" : aVar.insAppTypes;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public String ae() {
        String str;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                str = aVar == null ? "" : aVar.memorySize;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public String af() {
        String str;
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                str = aVar == null ? "" : aVar.storageSize;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return str;
    }

    public Integer ag() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.sdkType;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ah() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.brand;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ai() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.wifiLevel;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String aj() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.freeSdcard;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String ak() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.model;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String al() {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar == null) {
                    return null;
                }
                return cVar.maker;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public Map<String, String> am() {
        Map<String, String> map;
        synchronized (f18531g) {
            try {
                ar();
                e eVar = this.f18539p;
                map = null;
                if (eVar != null) {
                    Map<String, String> map2 = (Map) bq.b(eVar.tag, Map.class, new Class[0]);
                    if (!bv.a(map2)) {
                        map = map2;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return map;
    }

    public String b() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.useragent;
        }
        return str;
    }

    public void b(int i10) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.grpIdCode = Integer.valueOf(i10);
                    a(this.f18536m);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.hasAccAndRotate = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(Integer num) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.sdkType = num;
                    a(cVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.hsfVersion = str;
            a(aVar);
        }
    }

    public void b(List<String> list) {
        synchronized (f18532h) {
            try {
                as();
                if (this.f18536m != null && list != null && !list.isEmpty()) {
                    this.f18536m.insAppTypes = de.a(list, ",");
                    a(this.f18536m);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void b(boolean z10) {
        synchronized (f18532h) {
            as();
            this.f18536m.isHonorPhone = String.valueOf(z10);
            a(this.f18536m);
        }
    }

    public String c() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.isHuaweiPhone;
        }
        return str;
    }

    public void c(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.isProxy = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void c(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.hmsVersion = str;
            a(aVar);
        }
    }

    public void c(boolean z10) {
        synchronized (f18532h) {
            as();
            this.f18536m.baseLocationSwitch = Boolean.valueOf(z10);
            a(this.f18536m);
        }
    }

    public String d() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.isHonorPhone;
        }
        return str;
    }

    public void d(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.isDebug = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void d(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.agVersion = str;
            a(aVar);
        }
    }

    public void d(boolean z10) {
        synchronized (f18532h) {
            as();
            this.f18536m.isTv = Boolean.valueOf(z10);
            a(this.f18536m);
        }
    }

    public String e() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.hsfVersion;
        }
        return str;
    }

    public void e(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.usb = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void e(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.agCountryCode = str;
            a(aVar);
        }
    }

    public void e(boolean z10) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.isWelinkUser = Boolean.valueOf(z10);
                    a(this.f18538o);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String f() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.hmsVersion;
        }
        return str;
    }

    public void f(Boolean bool) {
        synchronized (f18532h) {
            try {
                as();
                a aVar = this.f18536m;
                if (aVar != null) {
                    aVar.isEmulator = bool;
                    a(aVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void f(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.emuiVersionName = str;
            a(aVar);
        }
    }

    public void f(boolean z10) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.isChildMode = Boolean.valueOf(z10);
                    a(this.f18538o);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String g() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.agVersion;
        }
        return str;
    }

    public void g(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.magicuiVersionName = str;
            a(aVar);
        }
    }

    public void g(boolean z10) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.isHuaweiPhoneNew = String.valueOf(z10);
                    a(this.f18538o);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String h() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.agCountryCode;
        }
        return str;
    }

    public void h(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.hosVersionName = str;
            a(aVar);
        }
    }

    public void h(boolean z10) {
        synchronized (f18534k) {
            try {
                au();
                c cVar = this.f18538o;
                if (cVar != null) {
                    cVar.isHonor6UpPhone = String.valueOf(z10);
                    a(this.f18538o);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public String i() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.emuiVersionName;
        }
        return str;
    }

    public void i(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.deviceMark = str;
            a(aVar);
        }
    }

    public String j() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.magicuiVersionName;
        }
        return str;
    }

    public void j(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.uuid = str;
            a(aVar);
        }
    }

    public String k() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.hosVersionName;
        }
        return str;
    }

    public void k(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.countryCode = str;
            a(aVar);
        }
    }

    public Pair<String, Boolean> l() {
        synchronized (f18532h) {
            try {
                as();
                if (TextUtils.isEmpty(this.f18536m.oaid) || this.f18536m.isLimitTracking == null) {
                    return null;
                }
                a aVar = this.f18536m;
                return new Pair<>(aVar.oaid, aVar.isLimitTracking);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void l(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.sysIntegrity = str;
            a(aVar);
        }
    }

    public String m() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.deviceMark;
        }
        return str;
    }

    public void m(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.wifiName = str;
            a(aVar);
        }
    }

    public String n() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.uuid;
        }
        return str;
    }

    public void n(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.pdtName = str;
            a(aVar);
        }
    }

    public String o() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.countryCode;
        }
        return str;
    }

    public void o(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.cpuModel = str;
            a(aVar);
        }
    }

    public String p() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.sysIntegrity;
        }
        return str;
    }

    public void p(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.cpuCoreCnt = str;
            a(aVar);
        }
    }

    public String q() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.wifiName;
        }
        return str;
    }

    public void q(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.cpuSpeed = str;
            a(aVar);
        }
    }

    public String r() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.pdtName;
        }
        return str;
    }

    public void r(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.totalMem = str;
            a(aVar);
        }
    }

    public String s() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.cpuModel;
        }
        return str;
    }

    public void s(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.totalSto = str;
            a(aVar);
        }
    }

    public String t() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.cpuCoreCnt;
        }
        return str;
    }

    public void t(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.freeSto = str;
            a(aVar);
        }
    }

    public String u() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.cpuSpeed;
        }
        return str;
    }

    public void u(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.vendor = str;
            a(aVar);
        }
    }

    public String v() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.totalMem;
        }
        return str;
    }

    public void v(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.vendCountry = str;
            a(aVar);
        }
    }

    public String w() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.freeSto;
        }
        return str;
    }

    public void w(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.gyro = str;
            a(aVar);
        }
    }

    public String x() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.totalSto;
        }
        return str;
    }

    public void x(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.acceler = str;
            a(aVar);
        }
    }

    public String y() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.vendor;
        }
        return str;
    }

    public void y(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.magnet = str;
            a(aVar);
        }
    }

    public String z() {
        String str;
        synchronized (f18532h) {
            as();
            str = this.f18536m.vendCountry;
        }
        return str;
    }

    public void z(String str) {
        synchronized (f18532h) {
            as();
            a aVar = this.f18536m;
            aVar.baro = str;
            a(aVar);
        }
    }
}
