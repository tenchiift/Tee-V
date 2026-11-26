package cd;

import android.content.Context;
import android.util.Log;
import android.util.Pair;
import android.view.View;
import com.huawei.openalliance.ad.constant.av;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.CancellationException;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import zc.i2;
import zc.j1;
import zc.r1;
import zc.z1;

/* JADX INFO: loaded from: classes3.dex */
public final class f {
    public static void a(Object obj, String str) {
        if (obj == null) {
            throw new IllegalArgumentException(str);
        }
    }

    public static final void b(tf.d dVar, List list) {
        dVar.a(ag.h0.D(list).toString(), "session_states");
    }

    public static final bg.g c(k0 k0Var) {
        return new bg.g(k0Var, null);
    }

    public static final void d(View view) {
        wc.i iVarI = ag.w.i(new t0.n0(view, null));
        while (iVarI.hasNext()) {
            View view2 = (View) iVarI.next();
            y0.b bVar = (y0.b) view2.getTag(R.id.pooling_container_listener_holder_tag);
            if (bVar == null) {
                bVar = new y0.b();
                view2.setTag(R.id.pooling_container_listener_holder_tag, bVar);
            }
            ArrayList<y0.a> arrayList = bVar.f36980a;
            for (int iH = dc.l.H(arrayList); -1 < iH; iH--) {
                arrayList.get(iH).a();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Serializable e(d dVar, e eVar, ic.c cVar) throws Throwable {
        m mVar;
        kotlin.jvm.internal.a0 a0Var;
        j1 j1Var;
        CancellationException cancellationExceptionQ;
        if (cVar instanceof m) {
            mVar = (m) cVar;
            int i10 = mVar.f5695c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                mVar.f5695c = i10 - Integer.MIN_VALUE;
            } else {
                mVar = new m(cVar);
            }
        } else {
            mVar = new m(cVar);
        }
        Object obj = mVar.f5694b;
        int i11 = mVar.f5695c;
        if (i11 == 0) {
            cc.l.a(obj);
            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            try {
                n nVar = new n(eVar, a0Var2);
                mVar.f5693a = a0Var2;
                mVar.f5695c = 1;
                Object objCollect = dVar.collect(nVar, mVar);
                hc.a aVar = hc.a.f23978a;
                if (objCollect == aVar) {
                    return aVar;
                }
                return null;
            } catch (Throwable th2) {
                th = th2;
                a0Var = a0Var2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a0Var = mVar.f5693a;
            try {
                cc.l.a(obj);
                return null;
            } catch (Throwable th3) {
                th = th3;
            }
        }
        Throwable th4 = (Throwable) a0Var.f27018a;
        if ((th4 != null && th4.equals(th)) || ((j1Var = (j1) mVar.getContext().get(j1.a.f37523a)) != null && j1Var.isCancelled() && (cancellationExceptionQ = j1Var.q()) != null && cancellationExceptionQ.equals(th))) {
            throw th;
        }
        if (th4 == null) {
            return th;
        }
        if (th instanceof CancellationException) {
            a1.h.b(th4, th);
            throw th4;
        }
        a1.h.b(th, th4);
        throw th;
    }

    public static void f(String str, boolean z10) {
        if (!z10) {
            throw new IllegalArgumentException(str);
        }
    }

    public static void g(int i10) {
        if (i10 < 0) {
            throw new IllegalArgumentException();
        }
    }

    public static void h(Object obj, String str) {
        if (obj == null) {
            throw new NullPointerException(str);
        }
    }

    public static final void i(vd.l lVar, vd.z zVar) throws IOException {
        try {
            IOException iOException = null;
            for (vd.z zVar2 : lVar.f(zVar)) {
                try {
                    if (lVar.g(zVar2).f35429b) {
                        i(lVar, zVar2);
                    }
                    lVar.d(zVar2);
                } catch (IOException e10) {
                    if (iOException == null) {
                        iOException = e10;
                    }
                }
            }
            if (iOException != null) {
                throw iOException;
            }
        } catch (FileNotFoundException unused) {
        }
    }

    public static boolean j(String str, String str2) {
        char c10;
        int length = str.length();
        if (str == str2) {
            return true;
        }
        if (length == str2.length()) {
            for (int i10 = 0; i10 < length; i10++) {
                char cCharAt = str.charAt(i10);
                char cCharAt2 = str2.charAt(i10);
                if (cCharAt == cCharAt2 || ((c10 = (char) ((cCharAt | ' ') - 97)) < 26 && c10 == ((char) ((cCharAt2 | ' ') - 97)))) {
                }
            }
            return true;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x006a  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r2v0, types: [T, ed.z] */
    public static final Object k(d dVar, gc.d dVar2) {
        v vVar;
        kotlin.jvm.internal.a0 a0Var;
        dd.a e10;
        t tVar;
        if (dVar2 instanceof v) {
            vVar = (v) dVar2;
            int i10 = vVar.f5768d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                vVar.f5768d = i10 - Integer.MIN_VALUE;
            } else {
                vVar = new v(dVar2);
            }
        } else {
            vVar = new v(dVar2);
        }
        Object obj = vVar.f5767c;
        int i11 = vVar.f5768d;
        ?? r10 = dd.m.f21797a;
        if (i11 == 0) {
            cc.l.a(obj);
            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            a0Var2.f27018a = r10;
            t tVar2 = new t(a0Var2);
            try {
                vVar.f5765a = a0Var2;
                vVar.f5766b = tVar2;
                vVar.f5768d = 1;
                Object objCollect = dVar.collect(tVar2, vVar);
                Object obj2 = hc.a.f23978a;
                if (objCollect == obj2) {
                    return obj2;
                }
                a0Var = a0Var2;
            } catch (dd.a e11) {
                a0Var = a0Var2;
                e10 = e11;
                tVar = tVar2;
                if (e10.f21762a != tVar) {
                    throw e10;
                }
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            tVar = vVar.f5766b;
            a0Var = vVar.f5765a;
            try {
                cc.l.a(obj);
            } catch (dd.a e12) {
                e10 = e12;
                if (e10.f21762a != tVar) {
                    throw e10;
                }
            }
        }
        T t10 = a0Var.f27018a;
        if (t10 != r10) {
            return t10;
        }
        throw new NoSuchElementException("Expected at least one element");
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0081  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r0v9, types: [pc.p] */
    /* JADX WARN: Type inference failed for: r2v0, types: [T, ed.z] */
    /* JADX WARN: Type inference failed for: r5v0, types: [cd.d] */
    /* JADX WARN: Type inference failed for: r6v0, types: [pc.p] */
    /* JADX WARN: Type inference failed for: r6v5, types: [java.lang.StringBuilder] */
    public static final Object l(d dVar, pc.p pVar, ic.c cVar) {
        w wVar;
        ?? r10;
        kotlin.jvm.internal.a0 a0Var;
        dd.a e10;
        u uVar;
        ?? r11;
        if (cVar instanceof w) {
            wVar = (w) cVar;
            int i10 = wVar.f5778e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                wVar.f5778e = i10 - Integer.MIN_VALUE;
            } else {
                wVar = new w(cVar);
            }
        } else {
            wVar = new w(cVar);
        }
        Object obj = wVar.f5777d;
        int i11 = wVar.f5778e;
        ?? r12 = dd.m.f21797a;
        if (i11 == 0) {
            cc.l.a(obj);
            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            a0Var2.f27018a = r12;
            u uVar2 = new u(pVar, a0Var2);
            try {
                wVar.f5774a = (ic.i) pVar;
                wVar.f5775b = a0Var2;
                wVar.f5776c = uVar2;
                wVar.f5778e = 1;
                Object objCollect = dVar.collect(uVar2, wVar);
                hc.a aVar = hc.a.f23978a;
                if (objCollect == aVar) {
                    return aVar;
                }
                r11 = pVar;
                a0Var = a0Var2;
            } catch (dd.a e11) {
                r10 = pVar;
                a0Var = a0Var2;
                e10 = e11;
                uVar = uVar2;
                r11 = r10;
                if (e10.f21762a != uVar) {
                    throw e10;
                }
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uVar = wVar.f5776c;
            a0Var = wVar.f5775b;
            r10 = (pc.p) wVar.f5774a;
            try {
                cc.l.a(obj);
                r11 = r10;
            } catch (dd.a e12) {
                e10 = e12;
                r11 = r10;
                if (e10.f21762a != uVar) {
                    throw e10;
                }
            }
        }
        Object obj2 = a0Var.f27018a;
        if (obj2 != r12) {
            return obj2;
        }
        throw new NoSuchElementException("Expected at least one element matching the predicate " + r11);
    }

    public static ze.h m(String str) throws JSONException {
        Object aVar;
        LinkedHashMap linkedHashMap;
        String str2;
        String str3;
        Set set;
        String string;
        JSONObject jSONObject = new JSONObject(str);
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        JSONObject jSONObject2 = jSONObject.getJSONObject("properties");
        JSONArray jSONArrayNames = jSONObject2.names();
        int length = jSONArrayNames != null ? jSONArrayNames.length() : 0;
        for (int i10 = 0; i10 < length; i10++) {
            if (jSONArrayNames != null && (string = jSONArrayNames.getString(i10)) != null) {
                linkedHashMap2.put(string, jSONObject2.getString(string));
            }
        }
        String str4 = "versionName";
        String string2 = jSONObject.getString("versionName");
        long j = jSONObject.getLong(av.aP);
        String strOptString = jSONObject.optString("packageName");
        if (strOptString.length() <= 0) {
            strOptString = null;
        }
        if (strOptString == null) {
            try {
                Context context = ze.i.f37621d;
                if (context == null) {
                    context = null;
                }
                aVar = context.getPackageName();
            } catch (Throwable th2) {
                aVar = new cc.k.a(th2);
            }
            if (cc.k.a(aVar) != null) {
                aVar = "NA";
            }
            strOptString = (String) aVar;
        }
        String strOptString2 = jSONObject.optString("environment");
        if (strOptString2.length() <= 0) {
            strOptString2 = null;
        }
        String strOptString3 = jSONObject.optString("buildUuid");
        if (strOptString3.length() <= 0) {
            strOptString3 = null;
        }
        String strOptString4 = jSONObject.optString("sessionUuid");
        if (strOptString4.length() <= 0) {
            strOptString4 = null;
        }
        if (strOptString4 == null) {
            strOptString4 = UUID.randomUUID().toString();
        }
        String string3 = jSONObject.getString("device");
        String string4 = jSONObject.getString("deviceId");
        String string5 = jSONObject.getString("vendor");
        String str5 = strOptString;
        String string6 = jSONObject.getString("osVersion");
        boolean z10 = jSONObject.getBoolean("inBackground");
        boolean z11 = jSONObject.getBoolean("isRooted");
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("hostedLibrariesInfo");
        if (jSONArrayOptJSONArray == null || jSONArrayOptJSONArray.length() == 0) {
            linkedHashMap = linkedHashMap2;
            str2 = string4;
            str3 = string2;
            set = dc.w.f21757a;
        } else {
            ec.g gVar = new ec.g();
            linkedHashMap = linkedHashMap2;
            int length2 = jSONArrayOptJSONArray.length();
            str2 = string4;
            int i11 = 0;
            while (i11 < length2) {
                int i12 = length2;
                JSONObject jSONObject3 = jSONArrayOptJSONArray.getJSONObject(i11);
                JSONArray jSONArray = jSONArrayOptJSONArray;
                String string7 = jSONObject3.getString("packageName");
                int i13 = i11;
                String string8 = jSONObject3.getString(str4);
                String strOptString5 = jSONObject3.optString("buildUuid");
                String str6 = strOptString5.length() > 0 ? strOptString5 : null;
                String strOptString6 = jSONObject3.optString("environment");
                if (strOptString6.length() <= 0) {
                    strOptString6 = null;
                }
                String str7 = string2;
                gVar.add(new ze.f(string7, string8, str6, strOptString6));
                i11 = i13 + 1;
                length2 = i12;
                jSONArrayOptJSONArray = jSONArray;
                str4 = str4;
                string2 = str7;
            }
            str3 = string2;
            ec.c<E, ?> cVar = gVar.f22520a;
            cVar.k();
            set = gVar;
            if (cVar.f22505i <= 0) {
                set = ec.g.f22519b;
            }
        }
        return new ze.h(str3, j, str5, strOptString2, strOptString3, strOptString4, string3, str2, string5, string6, z10, z11, linkedHashMap, set);
    }

    public static String n(int i10) {
        switch (i10) {
            case -1:
                return "SUCCESS_CACHE";
            case 0:
                return "SUCCESS";
            case 1:
            case 9:
            case 11:
            case 12:
            default:
                StringBuilder sb2 = new StringBuilder(32);
                sb2.append("unknown status code: ");
                sb2.append(i10);
                return sb2.toString();
            case 2:
                return "SERVICE_VERSION_UPDATE_REQUIRED";
            case 3:
                return "SERVICE_DISABLED";
            case 4:
                return "SIGN_IN_REQUIRED";
            case 5:
                return "INVALID_ACCOUNT";
            case 6:
                return "RESOLUTION_REQUIRED";
            case 7:
                return "NETWORK_ERROR";
            case 8:
                return "INTERNAL_ERROR";
            case 10:
                return "DEVELOPER_ERROR";
            case 13:
                return "ERROR";
            case 14:
                return "INTERRUPTED";
            case 15:
                return "TIMEOUT";
            case 16:
                return "CANCELED";
            case 17:
                return "API_NOT_CONNECTED";
            case 18:
                return "DEAD_CLIENT";
            case 19:
                return "REMOTE_EXCEPTION";
            case 20:
                return "CONNECTION_SUSPENDED_DURING_CALL";
            case 21:
                return "RECONNECTION_TIMED_OUT_DURING_UPDATE";
            case 22:
                return "RECONNECTION_TIMED_OUT";
        }
    }

    public static final void o(d dVar, zc.c0 c0Var) {
        zc.f.b(c0Var, null, new h(dVar, null), 3);
    }

    public static Pair p(byte[] bArr) {
        b5.m mVar = new b5.m(bArr);
        if (mVar.f4525c < 32) {
            return null;
        }
        mVar.w(0);
        if (mVar.e() != mVar.a() + 4 || mVar.e() != l4.a.V) {
            return null;
        }
        int iB = l4.a.b(mVar.e());
        if (iB > 1) {
            Log.w("PsshAtomUtil", "Unsupported pssh version: " + iB);
            return null;
        }
        UUID uuid = new UUID(mVar.j(), mVar.j());
        if (iB == 1) {
            mVar.x(mVar.q() * 16);
        }
        int iQ = mVar.q();
        if (iQ != mVar.a()) {
            return null;
        }
        byte[] bArr2 = new byte[iQ];
        mVar.c(0, bArr2, iQ);
        return Pair.create(uuid, bArr2);
    }

    public static final void q(zc.i iVar, gc.d dVar, boolean z10) {
        Object obj = zc.i.f37508g.get(iVar);
        Throwable thD = iVar.d(obj);
        Object aVar = thD != null ? new cc.k.a(thD) : iVar.e(obj);
        if (!z10) {
            dVar.resumeWith(aVar);
            return;
        }
        ed.h hVar = (ed.h) dVar;
        ic.c cVar = hVar.f22545e;
        Object obj2 = hVar.f22547g;
        gc.f context = cVar.getContext();
        Object objB = ed.b0.b(context, obj2);
        i2<?> i2VarC = objB != ed.b0.f22524a ? zc.w.c(cVar, context, objB) : null;
        try {
            hVar.f22545e.resumeWith(aVar);
            cc.r rVar = cc.r.f5602a;
        } finally {
            if (i2VarC == null || i2VarC.m0()) {
                ed.b0.a(context, objB);
            }
        }
    }

    public static final bg.g r(d dVar, zc.c0 c0Var, int i10) {
        bd.g.X8.getClass();
        int i11 = bd.g.a.f4643b;
        if (i10 >= i11) {
            i11 = i10;
        }
        int i12 = i11 - i10;
        boolean z10 = dVar instanceof c;
        bd.a aVar = bd.a.f4601a;
        if (z10) {
            c cVar = (c) dVar;
            bd.a aVar2 = cVar.f5630c;
            cVar.getClass();
        }
        o0 o0Var = new o0(dVar, i12, aVar, gc.g.f23466a);
        k0 k0VarA = m0.a(i10, o0Var.f5714b, o0Var.f5715c);
        Object obj = p0.f5720a;
        zc.e0 e0Var = obj.equals(obj) ? zc.e0.f37486a : zc.e0.f37489d;
        pc.p zVar = new z(o0Var.f5713a, k0VarA, null);
        gc.f fVarB = zc.w.b(c0Var, o0Var.f5716d);
        z1 r1Var = e0Var == zc.e0.f37487b ? new r1(fVarB, zVar) : new z1(fVarB, true);
        r1Var.l0(e0Var, r1Var, zVar);
        return new bg.g(k0VarA, r1Var);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r2v0, types: [T, ed.z] */
    public static final Object s(d dVar, ic.c cVar) {
        x xVar;
        kotlin.jvm.internal.a0 a0Var;
        if (cVar instanceof x) {
            xVar = (x) cVar;
            int i10 = xVar.f5783c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                xVar.f5783c = i10 - Integer.MIN_VALUE;
            } else {
                xVar = new x(cVar);
            }
        } else {
            xVar = new x(cVar);
        }
        Object obj = xVar.f5782b;
        int i11 = xVar.f5783c;
        ?? r10 = dd.m.f21797a;
        if (i11 == 0) {
            cc.l.a(obj);
            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            a0Var2.f27018a = r10;
            y yVar = new y(a0Var2);
            xVar.f5781a = a0Var2;
            xVar.f5783c = 1;
            Object objCollect = dVar.collect(yVar, xVar);
            Object obj2 = hc.a.f23978a;
            if (objCollect == obj2) {
                return obj2;
            }
            a0Var = a0Var2;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a0Var = xVar.f5781a;
            cc.l.a(obj);
        }
        T t10 = a0Var.f27018a;
        if (t10 != r10) {
            return t10;
        }
        throw new NoSuchElementException("Flow is empty");
    }

    public static JSONObject t(ze.h hVar) throws JSONException {
        JSONArray jSONArray;
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("versionName", hVar.f37605a);
        jSONObject.put(av.aP, hVar.f37606b);
        jSONObject.put("packageName", hVar.f37607c);
        jSONObject.put("environment", hVar.f37608d);
        jSONObject.put("buildUuid", hVar.f37609e);
        jSONObject.put("sessionUuid", hVar.f37610f);
        jSONObject.put("device", hVar.f37611g);
        jSONObject.put("deviceId", hVar.f37612h);
        jSONObject.put("vendor", hVar.f37613i);
        jSONObject.put("osVersion", hVar.j);
        jSONObject.put("inBackground", hVar.f37614k);
        jSONObject.put("isRooted", hVar.f37615l);
        jSONObject.put("properties", new JSONObject(hVar.f37616m));
        Set<ze.f> set = hVar.f37617n;
        if (set == null || set.isEmpty()) {
            jSONArray = null;
        } else {
            jSONArray = new JSONArray();
            for (ze.f fVar : set) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put("packageName", fVar.f37593a);
                jSONObject2.put("versionName", fVar.f37594b);
                jSONObject2.put("buildUuid", fVar.f37595c);
                jSONObject2.put("environment", fVar.f37596d);
                jSONArray.put(jSONObject2);
            }
        }
        jSONObject.put("hostedLibrariesInfo", jSONArray);
        return jSONObject;
    }

    public static String u(String str) {
        int length = str.length();
        int i10 = 0;
        while (i10 < length) {
            char cCharAt = str.charAt(i10);
            if (cCharAt >= 'A' && cCharAt <= 'Z') {
                char[] charArray = str.toCharArray();
                while (i10 < length) {
                    char c10 = charArray[i10];
                    if (c10 >= 'A' && c10 <= 'Z') {
                        charArray[i10] = (char) (c10 ^ ' ');
                    }
                    i10++;
                }
                return String.valueOf(charArray);
            }
            i10++;
        }
        return str;
    }

    public static String v(String str) {
        int length = str.length();
        int i10 = 0;
        while (i10 < length) {
            char cCharAt = str.charAt(i10);
            if (cCharAt >= 'a' && cCharAt <= 'z') {
                char[] charArray = str.toCharArray();
                while (i10 < length) {
                    char c10 = charArray[i10];
                    if (c10 >= 'a' && c10 <= 'z') {
                        charArray[i10] = (char) (c10 ^ ' ');
                    }
                    i10++;
                }
                return String.valueOf(charArray);
            }
            i10++;
        }
        return str;
    }
}
