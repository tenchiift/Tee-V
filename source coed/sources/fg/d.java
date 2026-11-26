package fg;

import java.io.IOException;
import oe.i;
import oe.m;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    public static final /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f22887a;

        static {
            int[] iArr = new int[oe.b.values().length];
            try {
                oe.b bVar = oe.b.f29808b;
                iArr[4] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                oe.b bVar2 = oe.b.f29808b;
                iArr[7] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                oe.b bVar3 = oe.b.f29808b;
                iArr[8] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                oe.b bVar4 = oe.b.f29808b;
                iArr[9] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            f22887a = iArr;
        }
    }

    public static String a(m mVar) throws IOException {
        oe.b bVarD = mVar.d();
        int i10 = bVarD == null ? -1 : a.f22887a[bVarD.ordinal()];
        if (i10 == 1) {
            mVar.D();
            return null;
        }
        if (i10 != 2 && i10 != 3 && i10 != 4) {
            return mVar.G();
        }
        byte[] bArr = new byte[mVar.s()];
        mVar.p(bArr);
        return new String(bArr, xc.a.f36811b);
    }

    public static void b(i iVar, c cVar, StringBuilder sb2) throws IOException {
        iVar.u(cVar.f22876i);
        long j = 1000;
        iVar.m((int) (cVar.f22874g / j));
        iVar.m((int) (cVar.f22875h / j));
        String str = cVar.f22868a;
        if (str == null || str.length() == 0) {
            iVar.q();
        } else {
            byte[] bytes = str.getBytes(xc.a.f36811b);
            iVar.i(bytes.length);
            iVar.a(bytes);
        }
        String strI = cVar.i();
        if (strI == null || strI.length() == 0) {
            iVar.q();
        } else {
            byte[] bytes2 = strI.getBytes(xc.a.f36811b);
            iVar.i(bytes2.length);
            iVar.a(bytes2);
        }
        androidx.appcompat.widget.i.q(iVar, cVar.f(), sb2);
        androidx.appcompat.widget.i.q(iVar, cVar.j(), sb2);
        iVar.s((short) cVar.f22873f);
        iVar.s((short) cVar.j);
        iVar.s((short) cVar.f22877k);
        iVar.s((short) cVar.f22879m);
        androidx.appcompat.widget.i.r(iVar, cVar.f22878l);
        androidx.appcompat.widget.i.q(iVar, cVar.h(), sb2);
        iVar.k((byte) cVar.f22881o);
        androidx.appcompat.widget.i.r(iVar, cVar.f22882p);
        iVar.l(cVar.f22883q);
        androidx.appcompat.widget.i.q(iVar, cVar.g(), sb2);
        iVar.m(cVar.f22884r);
        androidx.appcompat.widget.i.r(iVar, cVar.f22885s);
        androidx.appcompat.widget.i.r(iVar, cVar.f22886t);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:21:0x00a6  */
    public static c c(m mVar, byte b10) throws IOException {
        c cVar = new c();
        String strG = mVar.G();
        long jX = ((long) mVar.x()) * 1000;
        long jX2 = ((long) mVar.x()) * 1000;
        cVar.f22876i = strG;
        cVar.f22874g = jX;
        cVar.f22875h = jX2;
        String strA = a(mVar);
        if (strA == null) {
            strA = "";
        }
        cVar.f22868a = strA;
        cVar.f22869b = a(mVar);
        cVar.f22871d = androidx.appcompat.widget.i.t(mVar);
        cVar.f22872e = androidx.appcompat.widget.i.t(mVar);
        cVar.f22873f = mVar.F();
        cVar.j = mVar.F();
        cVar.f22877k = mVar.F();
        if (b10 >= 5) {
            cVar.f22879m = mVar.F();
        }
        cVar.f22878l = androidx.appcompat.widget.i.u(mVar);
        cVar.f22880n = androidx.appcompat.widget.i.t(mVar);
        cVar.f22881o = mVar.v();
        cVar.f22882p = androidx.appcompat.widget.i.u(mVar);
        cVar.f22883q = mVar.w();
        cVar.f22870c = androidx.appcompat.widget.i.t(mVar);
        if (b10 == -1 && mVar.b()) {
            oe.b bVarD = mVar.d();
            if (bVarD == oe.b.f29813g) {
                bVarD.getClass();
                throw new oe.c("Cannot convert NEVER_USED to ValueType");
            }
            if (bVarD.f29831a == pe.a.f30981c) {
                cVar.f22884r = mVar.x();
            } else if (b10 >= 3) {
                cVar.f22884r = mVar.x();
            }
        } else if (b10 >= 3) {
            cVar.f22884r = mVar.x();
        }
        if (b10 >= 6) {
            cVar.f22885s = androidx.appcompat.widget.i.u(mVar);
            cVar.f22886t = androidx.appcompat.widget.i.u(mVar);
        }
        return cVar;
    }
}
