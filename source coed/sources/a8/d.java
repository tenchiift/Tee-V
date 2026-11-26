package a8;

import android.os.Looper;
import android.util.Log;
import androidx.appcompat.widget.y;
import androidx.mediarouter.media.x;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.et;
import dc.p;
import dc.s;
import ed.z;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Map;
import vh.k;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static volatile ClassLoader f466a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile Thread f467b;

    public static void a(int i10, int i11, int i12, int[] iArr, int[] iArr2) {
        System.arraycopy(iArr, i11, iArr2, i10, i12 - i11);
    }

    public static void b(int i10, int i11, int i12, Object[] objArr, Object[] objArr2) {
        System.arraycopy(objArr, i11, objArr2, i10, i12 - i11);
    }

    public static void c(byte[] bArr, int i10, int i11, byte[] bArr2, int i12) {
        System.arraycopy(bArr, i11, bArr2, i10, i12 - i11);
    }

    public static void d(int i10, int i11, int i12, Object[] objArr, Object[] objArr2) {
        if ((i12 & 4) != 0) {
            i10 = 0;
        }
        if ((i12 & 8) != 0) {
            i11 = objArr.length;
        }
        System.arraycopy(objArr, i10, objArr2, 0, i11 - i10);
    }

    public static void e(byte[] bArr, int i10, byte[] bArr2, int i11) {
        System.arraycopy(bArr, i10, bArr2, 0, i11 - i10);
    }

    public static byte[] f(int i10, byte[] bArr, int i11) {
        h(i11, bArr.length);
        return Arrays.copyOfRange(bArr, i10, i11);
    }

    public static Object[] g(Object[] objArr, int i10, int i11) {
        h(i11, objArr.length);
        return Arrays.copyOfRange(objArr, i10, i11);
    }

    public static final void h(int i10, int i11) {
        if (i10 > i11) {
            throw new IndexOutOfBoundsException(x.c("toIndex (", i10, ") is greater than size (", i11, ")."));
        }
    }

    public static final int i(double d10) {
        if (!Double.isNaN(d10)) {
            double d11 = 2;
            if (d10 > (((double) 0) * d11) + ((double) 0)) {
                if (d10 >= (((double) 1073741824) * d11) + ((double) NetworkUtil.UNAVAILABLE)) {
                    return -1;
                }
                return d10 <= 2.147483647E9d ? (int) d10 : ((int) (d10 - ((double) NetworkUtil.UNAVAILABLE))) + NetworkUtil.UNAVAILABLE;
            }
        }
        return 0;
    }

    public static void j(Object[] objArr, z zVar) {
        Arrays.fill(objArr, 0, objArr.length, zVar);
    }

    public static String k() {
        ArrayList arrayListL0;
        int iHashCode = k.f().hashCode();
        sc.e eVar = new sc.e(iHashCode, iHashCode >> 31);
        Iterable cVar = new uc.c('0', '9');
        uc.c cVar2 = new uc.c('A', 'F');
        if (cVar instanceof Collection) {
            arrayListL0 = s.l0(cVar2, (Collection) cVar);
        } else {
            ArrayList arrayList = new ArrayList();
            p.P(cVar, arrayList);
            p.P(cVar2, arrayList);
            arrayListL0 = arrayList;
        }
        ArrayList arrayList2 = new ArrayList(6);
        for (int i10 = 0; i10 < 6; i10++) {
            Object objN0 = s.n0(arrayListL0, eVar);
            Object objN1 = s.n0(arrayListL0, eVar);
            StringBuilder sb2 = new StringBuilder();
            sb2.append(objN0);
            sb2.append(objN1);
            arrayList2.add(sb2.toString());
        }
        return s.h0(arrayList2, ":", null, null, null, 62);
    }

    public static String l() {
        ArrayList arrayListL0;
        int iHashCode = k.f().hashCode();
        sc.e eVar = new sc.e(iHashCode, iHashCode >> 31);
        Iterable cVar = new uc.c('0', '9');
        uc.c cVar2 = new uc.c('a', 'f');
        if (cVar instanceof Collection) {
            arrayListL0 = s.l0(cVar2, (Collection) cVar);
        } else {
            ArrayList arrayList = new ArrayList();
            p.P(cVar, arrayList);
            p.P(cVar2, arrayList);
            arrayListL0 = arrayList;
        }
        Object objN0 = s.n0(arrayListL0, eVar);
        Object objN1 = s.n0(arrayListL0, eVar);
        StringBuilder sb2 = new StringBuilder();
        sb2.append(objN0);
        sb2.append(objN1);
        String string = sb2.toString();
        Object objN2 = s.n0(arrayListL0, eVar);
        Object objN3 = s.n0(arrayListL0, eVar);
        StringBuilder sb3 = new StringBuilder();
        sb3.append(objN2);
        sb3.append(objN3);
        String string2 = sb3.toString();
        Object objN4 = s.n0(arrayListL0, eVar);
        Object objN5 = s.n0(arrayListL0, eVar);
        StringBuilder sb4 = new StringBuilder();
        sb4.append(objN4);
        sb4.append(objN5);
        return s.h0(Arrays.asList("00", "1a", am.ap, string, string2, sb4.toString()), ":", null, null, null, 62);
    }

    public static String m(String str) {
        if (l.q(str, "/index.html", false)) {
            str = n.j0('/', str, str);
        }
        if (!n.B(str, '/')) {
            str = a9.a.d(str, "/");
        }
        if (l.q(str, "/c/", false)) {
            str = n.k0(str, "c/");
        } else if (!l.q(str, "/stalker_portal/", false)) {
            str = str.concat("stalker_portal/");
        }
        String[] strArr = xa.k.f36809a;
        ah.a.f(11901354377216L, strArr);
        return n.y(str, ah.a.f(11918534246400L, strArr), false) ? str : y.e(et.f14871a, str);
    }

    public static int n(long j) {
        int i10 = 0;
        do {
            i10++;
            j >>= 7;
        } while (j != 0);
        return i10;
    }

    public static y6.f o(y6.f fVar, String[] strArr, Map map) {
        int i10 = 0;
        if (fVar == null) {
            if (strArr == null) {
                return null;
            }
            if (strArr.length == 1) {
                return (y6.f) map.get(strArr[0]);
            }
            if (strArr.length > 1) {
                y6.f fVar2 = new y6.f();
                int length = strArr.length;
                while (i10 < length) {
                    fVar2.a((y6.f) map.get(strArr[i10]));
                    i10++;
                }
                return fVar2;
            }
        } else {
            if (strArr != null && strArr.length == 1) {
                fVar.a((y6.f) map.get(strArr[0]));
                return fVar;
            }
            if (strArr != null && strArr.length > 1) {
                int length2 = strArr.length;
                while (i10 < length2) {
                    fVar.a((y6.f) map.get(strArr[i10]));
                    i10++;
                }
            }
        }
        return fVar;
    }

    public static synchronized ClassLoader p() {
        try {
            if (f466a == null) {
                f466a = q();
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f466a;
    }

    public static synchronized ClassLoader q() {
        ClassLoader contextClassLoader = null;
        if (f467b == null) {
            f467b = r();
            if (f467b == null) {
                return null;
            }
        }
        synchronized (f467b) {
            try {
                contextClassLoader = f467b.getContextClassLoader();
            } catch (SecurityException e10) {
                String strValueOf = String.valueOf(e10.getMessage());
                Log.w("DynamiteLoaderV2CL", strValueOf.length() != 0 ? "Failed to get thread context classloader ".concat(strValueOf) : new String("Failed to get thread context classloader "));
            }
        }
        return contextClassLoader;
    }

    public static synchronized Thread r() {
        SecurityException e10;
        Thread cVar;
        Thread thread;
        ThreadGroup threadGroup;
        ThreadGroup threadGroup2 = Looper.getMainLooper().getThread().getThreadGroup();
        if (threadGroup2 == null) {
            return null;
        }
        synchronized (Void.class) {
            try {
                try {
                    int iActiveGroupCount = threadGroup2.activeGroupCount();
                    ThreadGroup[] threadGroupArr = new ThreadGroup[iActiveGroupCount];
                    threadGroup2.enumerate(threadGroupArr);
                    int i10 = 0;
                    int i11 = 0;
                    while (true) {
                        if (i11 >= iActiveGroupCount) {
                            threadGroup = null;
                            break;
                        }
                        threadGroup = threadGroupArr[i11];
                        if ("dynamiteLoader".equals(threadGroup.getName())) {
                            break;
                        }
                        i11++;
                    }
                    if (threadGroup == null) {
                        threadGroup = new ThreadGroup(threadGroup2, "dynamiteLoader");
                    }
                    int iActiveCount = threadGroup.activeCount();
                    Thread[] threadArr = new Thread[iActiveCount];
                    threadGroup.enumerate(threadArr);
                    while (true) {
                        if (i10 >= iActiveCount) {
                            thread = null;
                            break;
                        }
                        thread = threadArr[i10];
                        if ("GmsDynamite".equals(thread.getName())) {
                            break;
                        }
                        i10++;
                    }
                    if (thread == null) {
                        try {
                            cVar = new c(threadGroup, "GmsDynamite");
                            try {
                                cVar.setContextClassLoader(null);
                                cVar.start();
                            } catch (SecurityException e11) {
                                e10 = e11;
                                String strValueOf = String.valueOf(e10.getMessage());
                                Log.w("DynamiteLoaderV2CL", strValueOf.length() != 0 ? "Failed to enumerate thread/threadgroup ".concat(strValueOf) : new String("Failed to enumerate thread/threadgroup "));
                            }
                        } catch (SecurityException e12) {
                            e10 = e12;
                            cVar = thread;
                        }
                        thread = cVar;
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            } catch (SecurityException e13) {
                e10 = e13;
                cVar = null;
            }
        }
        return thread;
    }
}
