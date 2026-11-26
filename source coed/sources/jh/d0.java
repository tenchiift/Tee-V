package jh;

import ah.a1;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.msgpack.core.buffer.OutputStreamBufferOutput;

/* JADX INFO: loaded from: classes4.dex */
public final class d0 {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f25901a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Object f25902b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f25903c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f25904d;

        public a(int i10, String str, List list, String str2) {
            this.f25901a = str;
            this.f25902b = list;
            this.f25903c = str2;
            this.f25904d = i10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return kotlin.jvm.internal.l.a(this.f25901a, aVar.f25901a) && this.f25902b.equals(aVar.f25902b) && kotlin.jvm.internal.l.a(this.f25903c, aVar.f25903c) && this.f25904d == aVar.f25904d;
        }

        public final int hashCode() {
            int iHashCode = (this.f25902b.hashCode() + (this.f25901a.hashCode() * 31)) * 31;
            String str = this.f25903c;
            return ((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.f25904d;
        }

        public final String toString() {
            return "Data(name=" + this.f25901a + ", path=" + this.f25902b + ", icon=" + this.f25903c + ", providerId=" + this.f25904d + ")";
        }
    }

    public static ArrayList a() {
        byte[] bArr;
        cg.l lVar = cg.l.f5885w;
        lVar.getClass();
        cg.w wVarB = cg.k.b(lVar, null);
        if (wVarB == null) {
            return new ArrayList();
        }
        cg.s sVar = (cg.s) wVarB.f5920d;
        if (sVar == null || (bArr = sVar.f5907b) == null) {
            return new ArrayList();
        }
        try {
            ArrayList arrayList = new ArrayList();
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
            try {
                oe.m mVarB = oe.g.b(byteArrayInputStream);
                try {
                    ag.m mVar = new ag.m(mVarB);
                    mVarB.v();
                    ArrayList arrayListA = mVar.a(new a1(mVar, 6));
                    if (arrayListA != null) {
                        arrayList.addAll(arrayListA);
                    }
                    mVarB.close();
                    byteArrayInputStream.close();
                    return arrayList;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(mVarB, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(byteArrayInputStream, th4);
                    throw th5;
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
            return new ArrayList();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.lang.Object, java.util.List] */
    public static void b(ArrayList arrayList) {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            oe.g.b bVar = oe.g.f29834b;
            oe.i iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream, bVar.f29838c), bVar);
            try {
                ag.n nVar = new ag.n(iVar);
                nVar.c((byte) 1);
                oe.i iVar2 = nVar.f611a;
                if (arrayList.isEmpty()) {
                    iVar2.q();
                } else {
                    iVar2.h(arrayList.size());
                    Iterator it = arrayList.iterator();
                    while (it.hasNext()) {
                        a aVar = (a) it.next();
                        nVar.e(aVar.f25901a);
                        nVar.e(aVar.f25903c);
                        nVar.d(aVar.f25904d);
                        nVar.a(aVar.f25902b);
                        cc.r rVar = cc.r.f5602a;
                    }
                }
                cc.r rVar2 = cc.r.f5602a;
                iVar.close();
                cg.l.f5885w.a(new cg.w((fg.c) null, (Map) null, new cg.s(byteArrayOutputStream.toByteArray()), 7));
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(iVar, th2);
                    throw th3;
                }
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
