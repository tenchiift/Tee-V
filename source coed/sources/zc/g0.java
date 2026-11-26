package zc;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public final class g0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Boolean f37496a;

    public static ArrayList a(byte[] bArr) {
        long j = (((long) (((bArr[11] & 255) << 8) | (bArr[10] & 255))) * 1000000000) / 48000;
        ArrayList arrayList = new ArrayList(3);
        arrayList.add(bArr);
        arrayList.add(ByteBuffer.allocate(8).order(ByteOrder.nativeOrder()).putLong(j).array());
        arrayList.add(ByteBuffer.allocate(8).order(ByteOrder.nativeOrder()).putLong(80000000L).array());
        return arrayList;
    }

    public static final String b(Object obj) {
        return Integer.toHexString(System.identityHashCode(obj));
    }

    public static boolean c() {
        if (f37496a == null) {
            try {
                Class.forName("android.Manifest");
                f37496a = Boolean.TRUE;
            } catch (Exception unused) {
                f37496a = Boolean.FALSE;
            }
        }
        return f37496a.booleanValue();
    }

    public static final Object d(ed.w wVar, ed.w wVar2, pc.p pVar) throws Throwable {
        Object sVar;
        Object objZ;
        try {
            kotlin.jvm.internal.d0.b(2, pVar);
            sVar = pVar.invoke(wVar2, wVar);
        } catch (Throwable th2) {
            sVar = new s(th2, false);
        }
        hc.a aVar = hc.a.f23978a;
        if (sVar == aVar || (objZ = wVar.Z(sVar)) == j.f37517c) {
            return aVar;
        }
        if (objZ instanceof s) {
            throw ((s) objZ).f37558a;
        }
        return j.a(objZ);
    }

    public static final String e(gc.d dVar) {
        Object aVar;
        if (dVar instanceof ed.h) {
            return dVar.toString();
        }
        try {
            aVar = dVar + '@' + b(dVar);
        } catch (Throwable th2) {
            aVar = new cc.k.a(th2);
        }
        if (cc.k.a(aVar) != null) {
            aVar = dVar.getClass().getName() + '@' + b(dVar);
        }
        return (String) aVar;
    }
}
