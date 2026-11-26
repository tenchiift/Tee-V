package ag;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.openalliance.ad.constant.av;
import com.huawei.openalliance.ad.ppskit.beans.inner.CountryCodeBean;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ServerConfig;
import com.huawei.openalliance.ad.ppskit.utils.ad;
import com.huawei.openalliance.ad.ppskit.utils.cp;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import com.huawei.opendevice.open.BaseWebActivity;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.UUID;
import java.util.zip.GZIPOutputStream;
import org.iq80.snappy.SnappyFramed;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class h0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f594a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static String f595b = "";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static String f596c = "";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static BaseWebActivity.d f597d;

    public static final int A(int i10, String str) {
        if (str == null) {
            return i10;
        }
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return i10;
        }
    }

    public static final JSONObject C(String str) {
        try {
            return new JSONObject(str);
        } catch (JSONException unused) {
            cc.n nVar = g0.f588c;
            return null;
        }
    }

    public static JSONArray D(Iterable iterable) throws JSONException {
        String str;
        JSONArray jSONArray = new JSONArray();
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            qf.a aVar = (qf.a) it.next();
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("versionName", aVar.f31769b);
            jSONObject.put(av.aP, aVar.f31768a);
            jSONObject.put("environment", aVar.f31770c);
            jSONObject.put("sessionUuid", aVar.f31771d);
            jSONObject.put("processName", aVar.f31772e);
            jSONObject.put("status", aVar.f31773f.toString());
            ze.g gVar = aVar.f31774g;
            if (gVar == null) {
                str = null;
            } else if (gVar.equals(ze.g.f37597c)) {
                str = "FATAL";
            } else if (gVar.equals(ze.g.f37598d)) {
                str = "ERROR";
            } else if (gVar.equals(ze.g.f37599e)) {
                str = "WARNING";
            } else if (gVar.equals(ze.g.f37600f)) {
                str = "NOTICE";
            } else {
                str = gVar.equals(ze.g.f37601g) ? "INFO" : "DEBUG";
            }
            jSONObject.put("maxSeverity", str);
            jSONObject.put("isInBackground", aVar.f31775h);
            jSONArray.put(jSONObject);
        }
        return jSONArray;
    }

    public static final String E(String str) {
        if (str == null || xc.n.J(str)) {
            return null;
        }
        String string = xc.n.l0(str).toString();
        if (string.length() == 0) {
            return null;
        }
        return string.length() == str.length() ? str : string;
    }

    public static ha.z a(String str) {
        ha.z zVar = new ha.z();
        zVar.f23934a = androidx.appcompat.widget.y.e("privacy", str);
        return zVar;
    }

    public static String b(BaseWebActivity baseWebActivity, String str) {
        if (TextUtils.isEmpty(f594a)) {
            f594a = com.huawei.openalliance.ad.ppskit.t.a(baseWebActivity).a(baseWebActivity, ServerConfig.a(), str, ServerConfig.c(), "amsServer" + de.a((Context) baseWebActivity));
            lw.a("PrivacyUrlUtil", "app: %s base url for %s is: %s", ServerConfig.a(), "amsServer", dp.a(f594a));
        }
        return f594a;
    }

    public static String c(BaseWebActivity baseWebActivity, boolean z10) {
        String strA;
        String strO = cp.a(baseWebActivity).o();
        if (!TextUtils.isEmpty(strO)) {
            return strO;
        }
        if (z10) {
            strA = "CN";
        } else {
            strA = new CountryCodeBean(baseWebActivity).a();
            if ("UNKNOWN".equalsIgnoreCase(strA)) {
                strA = "EU";
            }
        }
        cp.a(baseWebActivity).k(strA);
        return strA;
    }

    public static String d(String str, ha.z zVar) {
        StringBuilder sbF = androidx.appcompat.app.t.f(str, aw.dr);
        sbF.append(zVar.f23935b);
        sbF.append("&branchid=0&version=");
        return a0.a.c(sbF, zVar.f23939f, "&contenttag=default");
    }

    public static void e(BaseWebActivity baseWebActivity, ha.z zVar, String str) {
        String strC = a9.b.c(Locale.getDefault().getLanguage().toLowerCase(Locale.getDefault()), aw.ky, Locale.getDefault().getCountry().toLowerCase(Locale.getDefault()));
        String strE = dh.e(baseWebActivity);
        zVar.f23939f = str;
        zVar.f23935b = strC;
        zVar.f23938e = strE;
    }

    public static void f(String str, BaseWebActivity baseWebActivity, ha.z zVar) {
        if (TextUtils.isEmpty(str)) {
            lw.d("BaseWebActivity", "onGrsFailed");
            dn.a(new ha.c(baseWebActivity));
        } else {
            lw.b("PrivacyUrlUtil", "statement url= %s", dp.a(str));
            baseWebActivity.a(str);
        }
        BaseWebActivity.d dVar = f597d;
        if (dVar != null) {
            dVar.a(zVar);
        }
    }

    public static final String g(Object[] objArr, int i10, int i11, dc.f fVar) {
        StringBuilder sb2 = new StringBuilder((i11 * 3) + 2);
        sb2.append("[");
        for (int i12 = 0; i12 < i11; i12++) {
            if (i12 > 0) {
                sb2.append(", ");
            }
            Object obj = objArr[i10 + i12];
            if (obj == fVar) {
                sb2.append("(this Collection)");
            } else {
                sb2.append(obj);
            }
        }
        sb2.append("]");
        return sb2.toString();
    }

    public static String h(BaseWebActivity baseWebActivity, String str) {
        String str2;
        if (ad.a(str, (String[]) null)) {
            str2 = "haid_h5_content_server_CN";
        } else if (ad.b(str, null)) {
            str2 = "haid_h5_content_server_HK";
        } else if (ad.c(str, null)) {
            str2 = "haid_h5_content_server_EU";
        } else if (ad.d(str, null)) {
            str2 = "haid_h5_content_server_RU";
        } else {
            lw.c("PrivacyUrlUtil", "getLocalH5ServerUrl error, countryCode not belong to any site.");
            str2 = "haid_h5_content_server";
        }
        return de.a(baseWebActivity, str2);
    }

    public static String i(String str, ha.z zVar) {
        StringBuilder sbF = androidx.appcompat.app.t.f(str, aw.dr);
        sbF.append(zVar.f23935b);
        sbF.append(aw.ds);
        sbF.append(zVar.f23939f);
        sbF.append(aw.dy);
        sbF.append(zVar.f23938e);
        return sbF.toString();
    }

    public static ec.b j(ec.b bVar) {
        bVar.A();
        bVar.f22482c = true;
        return bVar.f22481b > 0 ? bVar : ec.b.f22479d;
    }

    public static String k(BaseWebActivity baseWebActivity, String str) {
        if (TextUtils.isEmpty(f596c)) {
            f596c = com.huawei.openalliance.ad.ppskit.t.a(baseWebActivity).a(baseWebActivity, ServerConfig.a(), str, ServerConfig.c(), "h5Server" + de.a((Context) baseWebActivity));
            lw.a("PrivacyUrlUtil", "app: %s base url for %s is: %s", ServerConfig.a(), "h5Server", dp.a(f596c));
        }
        return f596c;
    }

    public static ec.b l() {
        return new ec.b(10);
    }

    public static final long m(long j, long j10) {
        try {
            return Long.valueOf(h3.k.d(sc.d.f32657a, new uc.i(j, j10))).longValue();
        } catch (IllegalArgumentException e10) {
            throw new NoSuchElementException(e10.getMessage());
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x006d  */
    /* JADX WARN: Code duplicated, block: B:28:0x006e  */
    /* JADX WARN: Code duplicated, block: B:31:0x0079 A[Catch: all -> 0x0036, TRY_LEAVE, TryCatch #0 {all -> 0x0036, blocks: (B:13:0x002f, B:25:0x005d, B:29:0x0071, B:31:0x0079, B:20:0x0048, B:24:0x0053), top: B:50:0x0021 }] */
    /* JADX WARN: Code duplicated, block: B:34:0x008e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x0090  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x008b, code lost:
    
        if (r1.emit(r10, r0) == r5) goto L33;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [bd.h, bd.t] */
    /* JADX WARN: Type inference failed for: r8v1, types: [bd.w] */
    /* JADX WARN: Type inference failed for: r8v10 */
    /* JADX WARN: Type inference failed for: r8v11 */
    /* JADX WARN: Type inference failed for: r8v12 */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v2, types: [bd.w] */
    /* JADX WARN: Type inference failed for: r8v3, types: [bd.w] */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r8v8 */
    /* JADX WARN: Type inference failed for: r8v9 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:32:0x008b -> B:14:0x0032). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static final java.lang.Object n(cd.e r7, bd.t r8, boolean r9, ic.c r10) throws java.lang.Throwable {
        /*
            boolean r0 = r10 instanceof cd.g
            if (r0 == 0) goto L13
            r0 = r10
            cd.g r0 = (cd.g) r0
            int r1 = r0.f5645f
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.f5645f = r1
            goto L18
        L13:
            cd.g r0 = new cd.g
            r0.<init>(r10)
        L18:
            java.lang.Object r10 = r0.f5644e
            int r1 = r0.f5645f
            r2 = 0
            r3 = 2
            r4 = 1
            hc.a r5 = hc.a.f23978a
            if (r1 == 0) goto L4c
            if (r1 == r4) goto L40
            if (r1 != r3) goto L38
            boolean r9 = r0.f5643d
            bd.i r7 = r0.f5642c
            bd.w r8 = r0.f5641b
            cd.e r1 = r0.f5640a
            cc.l.a(r10)     // Catch: java.lang.Throwable -> L36
        L32:
            r6 = r1
            r1 = r7
            r7 = r6
            goto L5d
        L36:
            r7 = move-exception
            goto L96
        L38:
            java.lang.IllegalStateException r7 = new java.lang.IllegalStateException
            java.lang.String r8 = "call to 'resume' before 'invoke' with coroutine"
            r7.<init>(r8)
            throw r7
        L40:
            boolean r9 = r0.f5643d
            bd.i r7 = r0.f5642c
            bd.w r8 = r0.f5641b
            cd.e r1 = r0.f5640a
            cc.l.a(r10)     // Catch: java.lang.Throwable -> L36
            goto L71
        L4c:
            cc.l.a(r10)
            boolean r10 = r7 instanceof cd.y0
            if (r10 != 0) goto Lb1
            bd.b r10 = r8.f4644d     // Catch: java.lang.Throwable -> L36
            r10.getClass()     // Catch: java.lang.Throwable -> L36
            bd.b$a r1 = new bd.b$a     // Catch: java.lang.Throwable -> L36
            r1.<init>()     // Catch: java.lang.Throwable -> L36
        L5d:
            r0.f5640a = r7     // Catch: java.lang.Throwable -> L36
            r0.f5641b = r8     // Catch: java.lang.Throwable -> L36
            r0.f5642c = r1     // Catch: java.lang.Throwable -> L36
            r0.f5643d = r9     // Catch: java.lang.Throwable -> L36
            r0.f5645f = r4     // Catch: java.lang.Throwable -> L36
            java.lang.Object r10 = r1.a(r0)     // Catch: java.lang.Throwable -> L36
            if (r10 != r5) goto L6e
            goto L8d
        L6e:
            r6 = r1
            r1 = r7
            r7 = r6
        L71:
            java.lang.Boolean r10 = (java.lang.Boolean) r10     // Catch: java.lang.Throwable -> L36
            boolean r10 = r10.booleanValue()     // Catch: java.lang.Throwable -> L36
            if (r10 == 0) goto L8e
            java.lang.Object r10 = r7.next()     // Catch: java.lang.Throwable -> L36
            r0.f5640a = r1     // Catch: java.lang.Throwable -> L36
            r0.f5641b = r8     // Catch: java.lang.Throwable -> L36
            r0.f5642c = r7     // Catch: java.lang.Throwable -> L36
            r0.f5643d = r9     // Catch: java.lang.Throwable -> L36
            r0.f5645f = r3     // Catch: java.lang.Throwable -> L36
            java.lang.Object r10 = r1.emit(r10, r0)     // Catch: java.lang.Throwable -> L36
            if (r10 != r5) goto L32
        L8d:
            return r5
        L8e:
            if (r9 == 0) goto L93
            r8.a(r2)
        L93:
            cc.r r7 = cc.r.f5602a
            return r7
        L96:
            throw r7     // Catch: java.lang.Throwable -> L97
        L97:
            r10 = move-exception
            if (r9 == 0) goto Lb0
            boolean r9 = r7 instanceof java.util.concurrent.CancellationException
            if (r9 == 0) goto La1
            r2 = r7
            java.util.concurrent.CancellationException r2 = (java.util.concurrent.CancellationException) r2
        La1:
            if (r2 != 0) goto Lad
            java.util.concurrent.CancellationException r2 = new java.util.concurrent.CancellationException
            java.lang.String r9 = "Channel was consumed, consumer had failed"
            r2.<init>(r9)
            r2.initCause(r7)
        Lad:
            r8.a(r2)
        Lb0:
            throw r10
        Lb1:
            cd.y0 r7 = (cd.y0) r7
            java.lang.Throwable r7 = r7.f5790a
            throw r7
        */
        throw new UnsupportedOperationException("Method not decompiled: ag.h0.n(cd.e, bd.t, boolean, ic.c):java.lang.Object");
    }

    public static final List o(List list, ng.e eVar, boolean z10) {
        ArrayList arrayList;
        String strA = z10 ? eVar.a("bl-vt") : eVar.a("bl-at");
        if (strA == null || xc.n.J(strA)) {
            return list;
        }
        int i10 = 0;
        if (z10) {
            cc.j jVarX = x(strA);
            Set set = (Set) jVarX.f5588a;
            Set set2 = (Set) jVarX.f5589b;
            arrayList = new ArrayList();
            for (Object obj : list) {
                int i11 = i10 + 1;
                if (i10 < 0) {
                    dc.l.N();
                    throw null;
                }
                qg.d dVar = (qg.d) obj;
                if (!set.contains(Integer.valueOf(i11))) {
                    cc.o<Integer, Integer, Float> oVar = dVar.f31820e;
                    String lowerCase = oVar != null ? (oVar.f5598a + "x" + oVar.f5599b).toLowerCase(Locale.ROOT) : null;
                    if (lowerCase == null || !set2.contains(lowerCase)) {
                        arrayList.add(obj);
                    }
                }
                i10 = i11;
            }
        } else {
            Set setW = w(strA);
            arrayList = new ArrayList();
            for (Object obj2 : list) {
                int i12 = i10 + 1;
                if (i10 < 0) {
                    dc.l.N();
                    throw null;
                }
                if (!setW.contains(Integer.valueOf(i12))) {
                    arrayList.add(obj2);
                }
                i10 = i12;
            }
        }
        if (!arrayList.isEmpty()) {
            list = arrayList;
        }
        return list;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:40:0x00a8  */
    public static ArrayList p(String str) throws JSONException {
        ze.g gVar;
        JSONArray jSONArray = new JSONArray(str);
        ArrayList arrayList = new ArrayList();
        int length = jSONArray.length();
        for (int i10 = 0; i10 < length; i10++) {
            JSONObject jSONObject = jSONArray.getJSONObject(i10);
            String string = jSONObject.getString("versionName");
            long j = jSONObject.getLong(av.aP);
            String strOptString = jSONObject.optString("environment", "");
            ze.g gVar2 = null;
            String str2 = strOptString.length() > 0 ? strOptString : null;
            String strOptString2 = jSONObject.optString("sessionUuid", "");
            if (strOptString2.length() <= 0) {
                strOptString2 = null;
            }
            if (strOptString2 == null) {
                strOptString2 = UUID.randomUUID().toString();
            }
            String strOptString3 = jSONObject.optString("processName", "");
            if (strOptString3.length() <= 0) {
                strOptString3 = null;
            }
            qf.a.EnumC0319a enumC0319aValueOf = qf.a.EnumC0319a.valueOf(jSONObject.getString("status"));
            String strOptString4 = jSONObject.optString("maxSeverity", "");
            if (strOptString4.length() <= 0) {
                strOptString4 = null;
            }
            if (strOptString4 != null) {
                int iHashCode = strOptString4.hashCode();
                ze.g gVar3 = ze.g.f37602h;
                switch (iHashCode) {
                    case -1986360616:
                        if (strOptString4.equals("NOTICE")) {
                            gVar = ze.g.f37600f;
                            gVar2 = gVar;
                        } else {
                            gVar2 = gVar3;
                        }
                        break;
                    case 2251950:
                        if (strOptString4.equals("INFO")) {
                            gVar = ze.g.f37601g;
                            gVar2 = gVar;
                        } else {
                            gVar2 = gVar3;
                        }
                        break;
                    case 64921139:
                        strOptString4.equals("DEBUG");
                        gVar2 = gVar3;
                        break;
                    case 66247144:
                        if (strOptString4.equals("ERROR")) {
                            gVar = ze.g.f37598d;
                            gVar2 = gVar;
                        } else {
                            gVar2 = gVar3;
                        }
                        break;
                    case 66665700:
                        if (strOptString4.equals("FATAL")) {
                            gVar = ze.g.f37597c;
                            gVar2 = gVar;
                        } else {
                            gVar2 = gVar3;
                        }
                        break;
                    case 1842428796:
                        if (strOptString4.equals("WARNING")) {
                            gVar = ze.g.f37599e;
                            gVar2 = gVar;
                        } else {
                            gVar2 = gVar3;
                        }
                        break;
                    default:
                        gVar2 = gVar3;
                        break;
                }
            }
            arrayList.add(new qf.a(j, string, str2, strOptString2, strOptString3, enumC0319aValueOf, gVar2, jSONObject.optBoolean("isInBackground")));
        }
        return arrayList;
    }

    public static final long r(Number number) {
        double d10 = 60;
        return (long) (number.doubleValue() * 1000 * d10 * d10 * ((double) 24));
    }

    public static final long s(Number number) {
        double d10 = 60;
        return (long) (number.doubleValue() * 1000 * d10 * d10);
    }

    public static final long t(Integer num) {
        return (long) (num.doubleValue() * 1000 * ((double) 60));
    }

    public static void u(File file, File file2) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            GZIPOutputStream gZIPOutputStream = new GZIPOutputStream(new FileOutputStream(file2));
            try {
                byte[] bArr = new byte[8192];
                for (int i10 = fileInputStream.read(bArr); i10 >= 0; i10 = fileInputStream.read(bArr)) {
                    gZIPOutputStream.write(bArr, 0, i10);
                }
                gZIPOutputStream.close();
                fileInputStream.close();
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(gZIPOutputStream, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            try {
                throw th4;
            } catch (Throwable th5) {
                jd.a.c(fileInputStream, th4);
                throw th5;
            }
        }
    }

    public static final JSONObject v(JSONObject jSONObject, String str) {
        Object objOpt;
        if (jSONObject == null || (objOpt = jSONObject.opt(str)) == null) {
            return null;
        }
        if (objOpt instanceof JSONObject) {
            return (JSONObject) objOpt;
        }
        cc.n nVar = g0.f588c;
        return null;
    }

    public static final Set w(String str) {
        if (str == null || xc.n.J(str)) {
            return dc.w.f21757a;
        }
        List listW = xc.n.W(str, new char[]{','}, 6);
        ArrayList arrayList = new ArrayList();
        Iterator it = listW.iterator();
        while (it.hasNext()) {
            Integer numN = xc.k.n(10, xc.n.l0((String) it.next()).toString());
            if (numN != null) {
                arrayList.add(numN);
            }
        }
        return dc.s.A0(arrayList);
    }

    public static final cc.j x(String str) {
        if (str == null || xc.n.J(str)) {
            dc.w wVar = dc.w.f21757a;
            return new cc.j(wVar, wVar);
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        Iterator it = xc.n.W(str, new char[]{','}, 6).iterator();
        while (it.hasNext()) {
            String string = xc.n.l0((String) it.next()).toString();
            if (xc.n.z(string, 'x')) {
                linkedHashSet2.add(string.toLowerCase(Locale.ROOT));
            } else {
                Integer numN = xc.k.n(10, string);
                if (numN != null) {
                    linkedHashSet.add(Integer.valueOf(numN.intValue()));
                }
            }
        }
        return new cc.j(linkedHashSet, linkedHashSet2);
    }

    public static final void y(Object[] objArr, int i10, int i11) {
        while (i10 < i11) {
            objArr[i10] = null;
            i10++;
        }
    }

    public static int z(int i10) {
        return (int) ((((long) SnappyFramed.STREAM_IDENTIFIER_FLAG) * ((long) 16777216)) + ((long) (i10 & 16777215)));
    }

    public void q(l9.n nVar, float f10, float f11) {
        throw null;
    }
}
