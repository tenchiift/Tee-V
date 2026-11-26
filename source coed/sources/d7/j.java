package d7;

import android.content.Context;
import android.opengl.GLES20;
import android.opengl.GLU;
import android.util.Log;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.be;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.net.InetAddress;
import java.net.URL;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class j implements be, u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static j f21509a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static ag.w f21510b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile ec.g f21511c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Context f21512d;

    public static void b(int i10, int i11, String str) {
        int iGlCreateShader = GLES20.glCreateShader(i10);
        GLES20.glShaderSource(iGlCreateShader, str);
        GLES20.glCompileShader(iGlCreateShader);
        int[] iArr = {0};
        GLES20.glGetShaderiv(iGlCreateShader, 35713, iArr, 0);
        if (iArr[0] != 1) {
            p.b("GlUtil", GLES20.glGetShaderInfoLog(iGlCreateShader) + ", source: " + str);
        }
        GLES20.glAttachShader(i11, iGlCreateShader);
        GLES20.glDeleteShader(iGlCreateShader);
        c();
    }

    public static void c() {
        while (true) {
            int iGlGetError = GLES20.glGetError();
            if (iGlGetError == 0) {
                return;
            }
            p.b("GlUtil", "glError " + GLU.gluErrorString(iGlGetError));
        }
    }

    public static int d(String str, String str2) {
        int iGlCreateProgram = GLES20.glCreateProgram();
        c();
        b(35633, iGlCreateProgram, str);
        b(35632, iGlCreateProgram, str2);
        GLES20.glLinkProgram(iGlCreateProgram);
        int[] iArr = {0};
        GLES20.glGetProgramiv(iGlCreateProgram, 35714, iArr, 0);
        if (iArr[0] != 1) {
            p.b("GlUtil", "Unable to link shader program: \n" + GLES20.glGetProgramInfoLog(iGlCreateProgram));
        }
        c();
        return iGlCreateProgram;
    }

    public static FloatBuffer e(float[] fArr) {
        return (FloatBuffer) ByteBuffer.allocateDirect(fArr.length * 4).order(ByteOrder.nativeOrder()).asFloatBuffer().put(fArr).flip();
    }

    public static void f(String str, String str2) {
        ag.w wVar = f21510b;
        if (wVar == null) {
            wVar = null;
        }
        wVar.getClass();
        cg.k.j("epgb/" + str + "/" + str2, null, null);
    }

    public static void g(wb.m mVar, String str) {
        Log.e("FastKV", mVar.f36199b + " " + str);
    }

    public static final boolean h(kd.q qVar, InetAddress inetAddress) {
        String location = qVar.getLocation();
        boolean zA = false;
        if (location != null) {
            int i10 = kd.g.f26444a;
            if (xc.l.w(location, et.f14871a, true)) {
                try {
                    zA = kotlin.jvm.internal.l.a(inetAddress, InetAddress.getByName(new URL(location).getHost()));
                } catch (IOException unused) {
                }
            }
        }
        boolean z10 = !zA;
        if (!zA) {
            new pd.c(qVar, inetAddress);
        }
        return z10;
    }

    public static void i(wb.m mVar, String str) {
        Log.i("FastKV", mVar.f36199b + " " + str);
    }

    public static final boolean j(kd.q qVar) {
        if (qVar.e() == null) {
            return false;
        }
        Arrays.copyOf(new Object[0], 0);
        return true;
    }

    public static void k(String str, String str2, ArrayList arrayList) {
        List listS0;
        byte[] bArrF;
        if (arrayList.isEmpty()) {
            return;
        }
        if (arrayList.size() > 1440) {
            listS0 = arrayList;
            ag.g0.b(new IllegalStateException(a0.g.c(a0.g.f("EPG for ", str, " (day ", str2, ") has too many records "), arrayList.size(), ", truncating to 1440")), null);
            listS0 = dc.s.s0(arrayList, 1440);
        }
        try {
            listS0 = arrayList;
            oe.a aVarA = oe.g.a();
            try {
                aVarA.v((byte) -61);
                aVarA.k((byte) 6);
                aVarA.h(listS0.size());
                Iterator it = listS0.iterator();
                while (it.hasNext()) {
                    fg.d.b(aVarA, (fg.c) it.next(), new StringBuilder());
                }
                bArrF = aVarA.F();
                aVarA.close();
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(aVarA, th2);
                    throw th3;
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            bArrF = new byte[0];
        }
        if (bArrF.length == 0) {
            return;
        }
        ag.w wVar = f21510b;
        ag.w wVar2 = wVar != null ? wVar : null;
        String strE = a9.a.e("epgb/", str, "/", str2);
        wVar2.getClass();
        cg.k.j(strE, bArrF, 5184000L);
    }

    @Override // com.huawei.openalliance.ad.ppskit.utils.be
    public Pair a(Context context, String str) {
        try {
            if (lw.a()) {
                lw.a("HmsOaidAccessor", "query oaid");
            }
            return ha.q.b(context, str);
        } catch (ha.r unused) {
            lw.c("HmsOaidAccessor", "getOaidAndTrackLimit ".concat(ha.r.class.getSimpleName()));
            return null;
        }
    }

    @Override // bc.a
    public Object get() {
        a4.c cVar = new a4.c();
        HashMap map = new HashMap();
        Set set = Collections.EMPTY_SET;
        if (set == null) {
            throw new NullPointerException("Null flags");
        }
        map.put(p3.c.f30779a, new x3.c(30000L, 86400000L, set));
        if (set == null) {
            throw new NullPointerException("Null flags");
        }
        map.put(p3.c.f30781c, new x3.c(1000L, 86400000L, set));
        if (set == null) {
            throw new NullPointerException("Null flags");
        }
        Set setUnmodifiableSet = DesugarCollections.unmodifiableSet(new HashSet(Arrays.asList(x3.f.b.f36633a, x3.f.b.f36634b)));
        if (setUnmodifiableSet == null) {
            throw new NullPointerException("Null flags");
        }
        map.put(p3.c.f30780b, new x3.c(86400000L, 86400000L, setUnmodifiableSet));
        if (map.keySet().size() < p3.c.values().length) {
            throw new IllegalStateException("Not all priorities have been configured");
        }
        new HashMap();
        return new x3.b(cVar, map);
    }
}
