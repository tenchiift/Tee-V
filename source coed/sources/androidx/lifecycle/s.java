package androidx.lifecycle;

import android.net.Uri;
import android.os.Bundle;
import android.os.SystemClock;
import android.util.Log;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicReference;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;
import zc.a1;
import zc.a2;

/* JADX INFO: loaded from: classes.dex */
public final class s implements jg.n0, m3.n {
    public static final Executor e(zc.y yVar) {
        Executor executorT;
        a1 a1Var = yVar instanceof a1 ? (a1) yVar : null;
        return (a1Var == null || (executorT = a1Var.T()) == null) ? new zc.q0(yVar) : executorT;
    }

    public static void f(String str, List list, boolean z10) {
        if (z10) {
            return;
        }
        s(str, list);
    }

    public static void g(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[8192];
        int i10 = inputStream.read(bArr);
        while (i10 >= 0) {
            outputStream.write(bArr, 0, i10);
            i10 = inputStream.read(bArr);
        }
    }

    public static final void h() {
        o(6, "", new Object[0]);
    }

    public static void i(Bundle bundle, String str) {
        if (!bundle.containsKey(str)) {
            throw new IllegalArgumentException("Bundle must contain ".concat(str));
        }
    }

    public static final n j(r rVar) {
        k lifecycle = rVar.getLifecycle();
        while (true) {
            n nVar = (n) lifecycle.f2954a.get();
            if (nVar != null) {
                return nVar;
            }
            a2 a2Var = new a2();
            gd.c cVar = zc.r0.f37554a;
            n nVar2 = new n(lifecycle, gc.f.a.a(a2Var, ed.r.f22573a.T()));
            AtomicReference<Object> atomicReference = lifecycle.f2954a;
            do {
                if (atomicReference.compareAndSet(null, nVar2)) {
                    gd.c cVar2 = zc.r0.f37554a;
                    zc.f.b(nVar2, ed.r.f22573a.T(), new m(nVar2, null), 2);
                    return nVar2;
                }
            } while (atomicReference.get() == null);
        }
    }

    public static final void k(gc.f fVar, Throwable th2) {
        Throwable runtimeException;
        Iterator<zc.z> it = ed.f.f22541a.iterator();
        while (it.hasNext()) {
            try {
                it.next().handleException(fVar, th2);
            } catch (Throwable th3) {
                if (th2 == th3) {
                    runtimeException = th2;
                } else {
                    runtimeException = new RuntimeException("Exception while trying to handle coroutine exception", th3);
                    a1.h.b(runtimeException, th2);
                }
                Thread threadCurrentThread = Thread.currentThread();
                threadCurrentThread.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread, runtimeException);
            }
        }
        try {
            a1.h.b(th2, new ed.g(fVar));
        } catch (Throwable unused) {
        }
        Thread threadCurrentThread2 = Thread.currentThread();
        threadCurrentThread2.getUncaughtExceptionHandler().uncaughtException(threadCurrentThread2, th2);
    }

    public static boolean l(String str) {
        for (int i10 = 0; i10 < str.length(); i10++) {
            if (!m(str.charAt(i10))) {
                return false;
            }
        }
        return true;
    }

    public static boolean m(char c10) {
        return c10 >= '0' && c10 <= '9';
    }

    public static final byte[] n(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(Math.max(8192, inputStream.available()));
        g(inputStream, byteArrayOutputStream);
        return byteArrayOutputStream.toByteArray();
    }

    public static void o(int i10, String str, Object... objArr) {
        if (i10 < Integer.MAX_VALUE || str == null || objArr.length == 0) {
            return;
        }
        Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
        String.format(str, Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
    }

    public static List p(String str, char c10, ArrayList arrayList) {
        if (arrayList != null) {
            arrayList.clear();
        }
        if (str == null || str.isEmpty()) {
            return arrayList == null ? Collections.EMPTY_LIST : arrayList;
        }
        int i10 = 0;
        while (true) {
            int iIndexOf = str.indexOf(c10, i10);
            if (iIndexOf == -1) {
                break;
            }
            if (arrayList == null) {
                arrayList = new ArrayList();
            }
            arrayList.add(str.substring(i10, iIndexOf));
            i10 = iIndexOf + 1;
        }
        String strSubstring = str.substring(i10);
        if (arrayList == null) {
            return Collections.singletonList(strSubstring);
        }
        arrayList.add(strSubstring);
        return arrayList;
    }

    public static void q(String str, ArrayList arrayList) {
        arrayList.clear();
        boolean z10 = (str.indexOf(40) == -1 || str.indexOf(41) == -1) ? false : true;
        boolean z11 = (str.indexOf(91) == -1 || str.indexOf(93) == -1) ? false : true;
        if (!z10 && !z11) {
            arrayList.add(str.trim());
            return;
        }
        int i10 = 0;
        int i11 = 0;
        for (int i12 = 0; i12 < str.length(); i12++) {
            char cCharAt = str.charAt(i12);
            if (cCharAt == '(') {
                i10++;
            }
            if (cCharAt == '[') {
                i11++;
            }
        }
        if (i10 > 1 || i11 > 1) {
            arrayList.add(str.trim());
            return;
        }
        while (true) {
            int iIndexOf = str.indexOf(40);
            int iIndexOf2 = str.indexOf(91);
            if (iIndexOf == -1) {
                iIndexOf = iIndexOf2;
            } else if (iIndexOf2 != -1) {
                iIndexOf = Math.min(iIndexOf, iIndexOf2);
            }
            int i13 = iIndexOf + 1;
            int i14 = i13;
            int i15 = 0;
            while (true) {
                if (i14 >= str.length()) {
                    i14 = -1;
                    break;
                }
                if (str.charAt(i14) != '(' && str.charAt(i14) != '[') {
                    if ((str.charAt(i14) == ')' || str.charAt(i14) == ']') && (i15 = i15 - 1) < 0) {
                        break;
                    }
                } else {
                    i15++;
                }
                i14++;
            }
            if (iIndexOf == -1 || i14 == -1 || iIndexOf >= i14) {
                break;
            }
            arrayList.add(str.substring(i13, i14));
            str = str.substring(0, iIndexOf) + str.substring(i14 + 1).trim();
        }
        arrayList.add(0, str.trim());
    }

    public static void r(String str, ArrayList arrayList) {
        int i10;
        arrayList.clear();
        int i11 = 0;
        int i12 = 0;
        boolean z10 = false;
        boolean z11 = false;
        while (i11 < str.length()) {
            char cCharAt = str.charAt(i11);
            if (cCharAt == '\"') {
                z10 = !z10;
            }
            if (cCharAt == 171) {
                z11 = true;
            }
            if (cCharAt == 187) {
                z11 = false;
            }
            if (!z10 && !z11 && ((cCharAt == '.' || cCharAt == '!' || cCharAt == '?' || cCharAt == 8230) && ((i10 = i11 + 1) >= str.length() || str.charAt(i10) != ':'))) {
                if (i12 == i11) {
                    i12++;
                } else {
                    String strTrim = str.substring(i12, i11).trim();
                    if (!strTrim.isEmpty()) {
                        arrayList.add(strTrim);
                    }
                    i12 = i10;
                }
            }
            i11++;
        }
        if (i12 < i11) {
            String strTrim2 = str.substring(i12, i11).trim();
            if (strTrim2.isEmpty()) {
                return;
            }
            if (strTrim2.length() <= 1 || !strTrim2.startsWith("¿")) {
                arrayList.add(strTrim2);
            } else {
                arrayList.add(strTrim2.substring(1));
            }
        }
    }

    public static void s(String str, List list) {
        list.clear();
        int i10 = 0;
        int i11 = 0;
        while (i10 < str.length() && " .,-:!?\"".indexOf(str.charAt(i10)) != -1) {
            i11++;
            i10++;
        }
        while (i10 < str.length()) {
            if (" .,-:!?\"".indexOf(str.charAt(i10)) != -1 && i11 != i10) {
                String strTrim = str.substring(i11, i10).trim();
                if (!strTrim.isEmpty()) {
                    list.add(strTrim);
                }
                i11 = i10 + 1;
            }
            i10++;
        }
        if (i11 < i10) {
            String strTrim2 = str.substring(i11, i10).trim();
            if (strTrim2.isEmpty()) {
                return;
            }
            list.add(strTrim2);
        }
    }

    public static int t(int i10, String str) {
        if (str == null) {
            return i10;
        }
        try {
            return Integer.parseInt(str);
        } catch (NumberFormatException unused) {
            return i10;
        }
    }

    public static String u(String str) {
        if (str == null || str.isEmpty()) {
            return null;
        }
        String strTrim = str.trim();
        if (strTrim.length() >= 2 && strTrim.charAt(0) == '\"' && strTrim.charAt(strTrim.length() - 1) == '\"') {
            strTrim = androidx.appcompat.widget.z.d(1, 1, strTrim);
        }
        if (strTrim.isEmpty()) {
            return null;
        }
        return strTrim;
    }

    public static void v(List list) {
        Collection<ef.b> collectionD;
        list.size();
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            mf.c cVar = (mf.c) list.get(i10);
            if (i10 == 0) {
                ze.i iVar = ze.i.f37618a;
                collectionD = ze.i.b().d();
            } else {
                collectionD = null;
            }
            try {
                w(cVar, collectionD);
                cVar.getClass();
                nc.d.w(new File(cVar.f28288c));
            } catch (Throwable unused) {
                if (collectionD != null) {
                    ze.i iVar2 = ze.i.f37618a;
                    ze.i.b().a(collectionD);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00c1  */
    public static void w(mf.c cVar, Collection collection) throws JSONException, IOException {
        String string;
        String str;
        ze.i iVar = ze.i.f37618a;
        String strA = ze.i.a();
        if (strA == null) {
            tf.c cVar2 = tf.c.f34435a;
            return;
        }
        File file = new File(cVar.f28289d);
        if (!file.exists()) {
            tf.c cVar3 = tf.c.f34435a;
            return;
        }
        String strA2 = nc.d.A(file);
        File file2 = new File(cVar.f28290e);
        if (!file2.exists()) {
            file2 = null;
        }
        String strA3 = file2 != null ? nc.d.A(file2) : null;
        JSONObject jSONObject = new JSONObject(strA2);
        if (strA3 != null) {
            jSONObject.put("tags", new JSONArray(strA3));
        }
        String string2 = jSONObject.toString();
        byte[] bArrA = gf.b.a(new File(cVar.f28291f));
        File file3 = new File(cVar.f28292g);
        byte[] bArrA2 = file3.exists() ? gf.b.a(file3) : null;
        File file4 = new File(cVar.f28293h);
        byte[] bArrA3 = file4.exists() ? gf.b.a(file4) : null;
        if (collection == null) {
            string = null;
        } else {
            if (collection.isEmpty()) {
                collection = null;
            }
            if (collection != null) {
                JSONArray jSONArray = new JSONArray();
                for (ef.b bVar : collection) {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put(fv.j, bVar.f22592a);
                    jSONObject2.put("reason", bVar.f22593b);
                    jSONObject2.put("count", bVar.f22594c);
                    jSONArray.put(jSONObject2);
                }
                string = jSONArray.toString();
            } else {
                string = null;
            }
        }
        int i10 = cVar.f28287b;
        int iA = t1.d.a(i10);
        String str2 = (iA == 8 || iA == 9) ? "file" : "stackTrace";
        int iA2 = t1.d.a(i10);
        String str3 = (iA2 == 8 || iA2 == 9) ? "file.gzip" : "stack.gzip";
        int iA3 = t1.d.a(i10);
        String str4 = iA3 != 8 ? iA3 != 9 ? "api/crash/upload" : "api/crash/uploadAnr" : "api/crash/uploadNative";
        ze.i iVar2 = ze.i.f37618a;
        Object obj = ze.i.c().get(ze.b.f37592a);
        if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
            new ze.a.C0406a().a();
        }
        String string3 = Uri.parse("https://sdk-api.apptracer.ru").buildUpon().appendEncodedPath(str4).appendQueryParameter("crashToken", strA).toString();
        ff.e eVar = new ff.e();
        String str5 = "CRASH";
        String str6 = "MINIDUMP";
        switch (i10) {
            case 1:
                str = "CRASH";
                break;
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                str = "NON_FATAL";
                break;
            case 9:
                str = "MINIDUMP";
                break;
            case 10:
                str = "ANR";
                break;
            default:
                throw null;
        }
        eVar.b("type", str);
        switch (i10) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
                str6 = "JVM_STACKTRACE";
                break;
            case 9:
                break;
            case 10:
                str6 = "ANDROID_ANR";
                break;
            default:
                throw null;
        }
        eVar.b("format", str6);
        switch (i10) {
            case 1:
            case 9:
                break;
            case 2:
                str5 = "NON_FATAL";
                break;
            case 3:
                str5 = "FATAL";
                break;
            case 4:
                str5 = "ERROR";
                break;
            case 5:
                str5 = "WARNING";
                break;
            case 6:
                str5 = "NOTICE";
                break;
            case 7:
                str5 = "INFO";
                break;
            case 8:
                str5 = "DEBUG";
                break;
            case 10:
                str5 = null;
                break;
            default:
                throw null;
        }
        if (str5 != null) {
            eVar.b("severity", str5);
        }
        eVar.a(str2, str3, new ff.a("application/octet-stream", bArrA));
        eVar.a("uploadBean", null, ff.i.a.a("application/json; charset=utf-8", string2));
        if (bArrA2 != null) {
            eVar.a("threadDump", "threads.gzip", new ff.a("application/octet-stream", bArrA2));
        }
        if (bArrA3 != null) {
            eVar.a("logs", "logs.gzip", new ff.a("application/octet-stream", bArrA3));
        }
        if (string != null) {
            eVar.a("drops", "drops.json", ff.i.a.a("application/json", string));
        }
        ff.j jVarA = ((ff.b) ze.i.f37625h.getValue()).a(new ff.h(string3, eVar.c()));
        try {
            int i11 = jVarA.f22852a;
            ff.a aVar = jVarA.f22854c;
            String str7 = jVarA.f22853b;
            byte[] bArr = aVar.f22838b;
            String str8 = bArr != null ? new String(bArr, xc.a.f36811b) : null;
            if (str8 != null && xc.l.w(str8, "{", false)) {
                try {
                    sf.a.a(new JSONObject(str8), "CRASH_REPORT", null);
                } catch (JSONException unused) {
                }
            } else {
                tf.c cVar4 = tf.c.f34435a;
            }
            if (i11 == 200) {
                cc.r rVar = cc.r.f5602a;
                return;
            }
            Log.e("Tracer", str7 + " , " + str8);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jVarA, th2);
                throw th3;
            }
        }
    }

    public static final void x() {
        o(5, "", new Object[0]);
    }

    @Override // jg.n0
    public boolean a() {
        if ((jg.a.f25653b & 2) == 2) {
            if (!((jg.a.f25653b & 1) == 1)) {
                return true;
            }
        }
        return false;
    }

    @Override // jg.n0
    public String b() {
        if ((jg.a.f25653b & 1) != 1) {
            return null;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        return studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_network_connection);
    }

    @Override // m3.n
    public boolean c() {
        boolean z10;
        synchronized (m3.m.f28042a) {
            try {
                int i10 = m3.m.f28044c;
                m3.m.f28044c = i10 + 1;
                if (i10 >= 30 || SystemClock.uptimeMillis() > m3.m.f28045d + ((long) 30000)) {
                    m3.m.f28044c = 0;
                    m3.m.f28045d = SystemClock.uptimeMillis();
                    String[] list = m3.m.f28043b.list();
                    if (list == null) {
                        list = new String[0];
                    }
                    m3.m.f28046e = list.length < 800;
                }
                z10 = m3.m.f28046e;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return z10;
    }

    @Override // m3.n
    public boolean d(i3.g gVar) {
        i3.a aVar = gVar.f24198a;
        boolean z10 = aVar instanceof i3.a.C0245a;
        int i10 = NetworkUtil.UNAVAILABLE;
        if ((z10 ? ((i3.a.C0245a) aVar).f24187a : NetworkUtil.UNAVAILABLE) <= 100) {
            return false;
        }
        i3.a aVar2 = gVar.f24199b;
        if (aVar2 instanceof i3.a.C0245a) {
            i10 = ((i3.a.C0245a) aVar2).f24187a;
        }
        return i10 > 100;
    }
}
