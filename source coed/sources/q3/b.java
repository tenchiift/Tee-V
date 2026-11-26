package q3;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.telephony.TelephonyManager;
import android.util.Log;
import android.util.SparseArray;
import androidx.appcompat.widget.y;
import com.applovin.sdk.AppLovinEventTypes;
import com.huawei.openalliance.ad.ppskit.constant.em;
import ea.d;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import r3.c;
import r3.e;
import r3.f;
import r3.g;
import r3.h;
import r3.i;
import r3.j;
import r3.l;
import r3.n;
import r3.o;
import r3.p;
import r3.q;
import r3.r;
import r3.s;
import r3.t;
import t3.k;

/* JADX INFO: loaded from: classes.dex */
public final class b implements k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f31140a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConnectivityManager f31141b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f31142c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final URL f31143d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a4.a f31144e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final a4.a f31145f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f31146g;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final URL f31147a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final i f31148b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f31149c;

        public a(URL url, i iVar, String str) {
            this.f31147a = url;
            this.f31148b = iVar;
            this.f31149c = str;
        }
    }

    /* JADX INFO: renamed from: q3.b$b, reason: collision with other inner class name */
    public static final class C0307b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f31150a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final URL f31151b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f31152c;

        public C0307b(int i10, URL url, long j) {
            this.f31150a = i10;
            this.f31151b = url;
            this.f31152c = j;
        }
    }

    public b(Context context, a4.a aVar, a4.a aVar2) {
        v9.d dVar = new v9.d();
        c cVar = c.f31936a;
        dVar.a(o.class, cVar);
        dVar.a(i.class, cVar);
        f fVar = f.f31949a;
        dVar.a(r.class, fVar);
        dVar.a(l.class, fVar);
        r3.d dVar2 = r3.d.f31938a;
        dVar.a(p.class, dVar2);
        dVar.a(j.class, dVar2);
        r3.b bVar = r3.b.f31924a;
        dVar.a(r3.a.class, bVar);
        dVar.a(h.class, bVar);
        e eVar = e.f31941a;
        dVar.a(q.class, eVar);
        dVar.a(r3.k.class, eVar);
        g gVar = g.f31957a;
        dVar.a(s.class, gVar);
        dVar.a(n.class, gVar);
        dVar.f35358d = true;
        this.f31140a = new d(dVar);
        this.f31142c = context;
        this.f31141b = (ConnectivityManager) context.getSystemService("connectivity");
        this.f31143d = c(q3.a.f31135c);
        this.f31144e = aVar2;
        this.f31145f = aVar;
        this.f31146g = 40000;
    }

    public static URL c(String str) {
        try {
            return new URL(str);
        } catch (MalformedURLException e10) {
            throw new IllegalArgumentException(y.e("Invalid url: ", str), e10);
        }
    }

    @Override // t3.k
    public final t3.b a(t3.a aVar) {
        String str;
        C0307b c0307bA;
        Integer numValueOf;
        String str2;
        r3.k.a aVar2;
        t3.f.a aVar3 = t3.f.a.f34103b;
        HashMap map = new HashMap();
        ArrayList arrayList = aVar.f34094a;
        int size = arrayList.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = arrayList.get(i11);
            i11++;
            s3.f fVar = (s3.f) obj;
            String strG = fVar.g();
            if (map.containsKey(strG)) {
                ((List) map.get(strG)).add(fVar);
            } else {
                ArrayList arrayList2 = new ArrayList();
                arrayList2.add(fVar);
                map.put(strG, arrayList2);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator it = map.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry entry = (Map.Entry) it.next();
            s3.f fVar2 = (s3.f) ((List) entry.getValue()).get(i10);
            t tVar = t.f32004a;
            long jA = this.f31145f.a();
            long jA2 = this.f31144e.a();
            j jVar = new j(new h(Integer.valueOf(fVar2.f("sdk-version")), fVar2.a("model"), fVar2.a("hardware"), fVar2.a("device"), fVar2.a(AppLovinEventTypes.USER_VIEWED_PRODUCT), fVar2.a("os-uild"), fVar2.a("manufacturer"), fVar2.a("fingerprint"), fVar2.a("locale"), fVar2.a("country"), fVar2.a("mcc_mnc"), fVar2.a("application_build")));
            try {
                str2 = null;
                numValueOf = Integer.valueOf(Integer.parseInt((String) entry.getKey()));
            } catch (NumberFormatException unused) {
                numValueOf = null;
                str2 = (String) entry.getKey();
            }
            ArrayList arrayList4 = new ArrayList();
            Iterator it2 = ((List) entry.getValue()).iterator();
            while (it2.hasNext()) {
                s3.f fVar3 = (s3.f) it2.next();
                s3.e eVarD = fVar3.d();
                p3.b bVar = eVarD.f32394a;
                byte[] bArr = eVarD.f32395b;
                Iterator it3 = it;
                Iterator it4 = it2;
                if (bVar.equals(new p3.b("proto"))) {
                    aVar2 = new r3.k.a();
                    aVar2.f31984d = bArr;
                } else {
                    if (bVar.equals(new p3.b("json"))) {
                        String str3 = new String(bArr, Charset.forName("UTF-8"));
                        r3.k.a aVar4 = new r3.k.a();
                        aVar4.f31985e = str3;
                        aVar2 = aVar4;
                    } else {
                        Log.w("TransportRuntime.".concat("CctTransportBackend"), "Received event of unsupported encoding " + bVar + ". Skipping...");
                    }
                    it2 = it4;
                    it = it3;
                }
                aVar2.f31981a = Long.valueOf(fVar3.e());
                aVar2.f31983c = Long.valueOf(fVar3.h());
                String str4 = fVar3.b().get("tz-offset");
                aVar2.f31986f = Long.valueOf(str4 == null ? 0L : Long.valueOf(str4).longValue());
                aVar2.f31987g = new n(s.b.f32002a.get(fVar3.f("net-type")), s.a.f32000a.get(fVar3.f("mobile-subtype")));
                if (fVar3.c() != null) {
                    aVar2.f31982b = fVar3.c();
                }
                String strD = aVar2.f31981a == null ? " eventTimeMs" : "";
                if (aVar2.f31983c == null) {
                    strD = strD.concat(" eventUptimeMs");
                }
                if (aVar2.f31986f == null) {
                    strD = a9.a.d(strD, " timezoneOffsetSeconds");
                }
                if (!strD.isEmpty()) {
                    throw new IllegalStateException("Missing required properties:".concat(strD));
                }
                arrayList4.add(new r3.k(aVar2.f31981a.longValue(), aVar2.f31982b, aVar2.f31983c.longValue(), aVar2.f31984d, aVar2.f31985e, aVar2.f31986f.longValue(), aVar2.f31987g));
                it2 = it4;
                it = it3;
            }
            arrayList3.add(new l(jA, jA2, jVar, numValueOf, str2, arrayList4));
            i10 = 0;
        }
        i iVar = new i(arrayList3);
        byte[] bArr2 = aVar.f34095b;
        t3.f.a aVar5 = t3.f.a.f34104c;
        URL urlC = this.f31143d;
        if (bArr2 != null) {
            try {
                q3.a aVarA = q3.a.a(bArr2);
                str = aVarA.f31139b;
                if (str == null) {
                    str = null;
                }
                String str5 = aVarA.f31138a;
                if (str5 != null) {
                    urlC = c(str5);
                }
            } catch (IllegalArgumentException unused2) {
                return new t3.b(aVar5, -1L);
            }
        } else {
            str = null;
        }
        try {
            a aVar6 = new a(urlC, iVar, str);
            h3.r rVar = new h3.r(this);
            int i12 = 5;
            do {
                c0307bA = rVar.a(aVar6);
                URL url = c0307bA.f31151b;
                if (url != null) {
                    h3.k.b("CctTransportBackend");
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append("Following redirect to: ");
                    sb2.append(url);
                    aVar6 = new a(url, aVar6.f31148b, aVar6.f31149c);
                } else {
                    aVar6 = null;
                }
                if (aVar6 == null) {
                    break;
                }
                i12--;
            } while (i12 >= 1);
            int i13 = c0307bA.f31150a;
            if (i13 == 200) {
                return new t3.b(t3.f.a.f34102a, c0307bA.f31152c);
            }
            if (i13 < 500 && i13 != 404) {
                return new t3.b(aVar5, -1L);
            }
            return new t3.b(aVar3, -1L);
        } catch (IOException e10) {
            Log.e("TransportRuntime.".concat("CctTransportBackend"), "Could not make request to the backend", e10);
            return new t3.b(aVar3, -1L);
        }
    }

    /* JADX WARN: Code duplicated, block: B:23:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:30:0x0108  */
    @Override // t3.k
    public final s3.a b(s3.a aVar) {
        int type;
        int subtype;
        HashMap map;
        NetworkInfo activeNetworkInfo = this.f31141b.getActiveNetworkInfo();
        s3.a.C0335a c0335aI = aVar.i();
        int i10 = Build.VERSION.SDK_INT;
        HashMap map2 = c0335aI.f32379f;
        if (map2 == null) {
            throw new IllegalStateException("Property \"autoMetadata\" has not been set");
        }
        map2.put("sdk-version", String.valueOf(i10));
        c0335aI.a("model", Build.MODEL);
        c0335aI.a("hardware", Build.HARDWARE);
        c0335aI.a("device", Build.DEVICE);
        c0335aI.a(AppLovinEventTypes.USER_VIEWED_PRODUCT, Build.PRODUCT);
        c0335aI.a("os-uild", Build.ID);
        c0335aI.a("manufacturer", Build.MANUFACTURER);
        c0335aI.a("fingerprint", Build.FINGERPRINT);
        Calendar.getInstance();
        long offset = TimeZone.getDefault().getOffset(Calendar.getInstance().getTimeInMillis()) / 1000;
        HashMap map3 = c0335aI.f32379f;
        if (map3 == null) {
            throw new IllegalStateException("Property \"autoMetadata\" has not been set");
        }
        map3.put("tz-offset", String.valueOf(offset));
        int i11 = -1;
        if (activeNetworkInfo == null) {
            SparseArray<s.b> sparseArray = s.b.f32002a;
            type = -1;
        } else {
            type = activeNetworkInfo.getType();
        }
        HashMap map4 = c0335aI.f32379f;
        if (map4 == null) {
            throw new IllegalStateException("Property \"autoMetadata\" has not been set");
        }
        map4.put("net-type", String.valueOf(type));
        if (activeNetworkInfo != null) {
            subtype = activeNetworkInfo.getSubtype();
            if (subtype == -1) {
                SparseArray<s.a> sparseArray2 = s.a.f32000a;
                subtype = 100;
            } else if (s.a.f32000a.get(subtype) == null) {
            }
            map = c0335aI.f32379f;
            if (map != null) {
                throw new IllegalStateException("Property \"autoMetadata\" has not been set");
            }
            map.put("mobile-subtype", String.valueOf(subtype));
            c0335aI.a("country", Locale.getDefault().getCountry());
            c0335aI.a("locale", Locale.getDefault().getLanguage());
            Context context = this.f31142c;
            c0335aI.a("mcc_mnc", ((TelephonyManager) context.getSystemService(em.f14837a)).getSimOperator());
            try {
                i11 = context.getPackageManager().getPackageInfo(context.getPackageName(), 0).versionCode;
            } catch (PackageManager.NameNotFoundException e10) {
                Log.e("TransportRuntime.".concat("CctTransportBackend"), "Unable to find version code for package", e10);
            }
            c0335aI.a("application_build", Integer.toString(i11));
            return c0335aI.b();
        }
        SparseArray<s.a> sparseArray3 = s.a.f32000a;
        subtype = 0;
        map = c0335aI.f32379f;
        if (map != null) {
            throw new IllegalStateException("Property \"autoMetadata\" has not been set");
        }
        map.put("mobile-subtype", String.valueOf(subtype));
        c0335aI.a("country", Locale.getDefault().getCountry());
        c0335aI.a("locale", Locale.getDefault().getLanguage());
        Context context2 = this.f31142c;
        c0335aI.a("mcc_mnc", ((TelephonyManager) context2.getSystemService(em.f14837a)).getSimOperator());
        i11 = context2.getPackageManager().getPackageInfo(context2.getPackageName(), 0).versionCode;
        c0335aI.a("application_build", Integer.toString(i11));
        return c0335aI.b();
    }
}
