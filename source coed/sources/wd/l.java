package wd;

import ah.l0;
import cc.r;
import dc.b0;
import dc.s;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.w;
import pc.p;
import vd.c0;
import vd.z;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class l {
    public static final LinkedHashMap a(ArrayList arrayList) {
        String str = z.f35459b;
        z zVarB = z.a.b("/");
        LinkedHashMap linkedHashMapH = b0.h(new cc.j(zVarB, new h(zVarB, true, null, 0L, 0L, 0L, 0, 0L, 0, 0, null, null, null, 65532)));
        for (h hVar : s.r0(arrayList, new l0(4))) {
            if (((h) linkedHashMapH.put(hVar.f36298a, hVar)) == null) {
                while (true) {
                    z zVar = hVar.f36298a;
                    z zVarB2 = zVar.b();
                    if (zVarB2 == null) {
                        break;
                    }
                    h hVar2 = (h) linkedHashMapH.get(zVarB2);
                    if (hVar2 != null) {
                        hVar2.f36313q.add(zVar);
                        break;
                    }
                    h hVar3 = new h(zVarB2, true, null, 0L, 0L, 0L, 0, 0L, 0, 0, null, null, null, 65532);
                    linkedHashMapH.put(zVarB2, hVar3);
                    hVar3.f36313q.add(zVar);
                    hVar = hVar3;
                }
            }
        }
        return linkedHashMapH;
    }

    public static final String b(int i10) {
        a4.c.e(16);
        return "0x".concat(Integer.toString(i10, 16));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final h c(c0 c0Var) throws IOException {
        int intLe = c0Var.readIntLe();
        if (intLe != 33639248) {
            throw new IOException("bad zip: expected " + b(33639248) + " but was " + b(intLe));
        }
        c0Var.skip(4L);
        short shortLe = c0Var.readShortLe();
        int i10 = shortLe & 65535;
        if ((shortLe & 1) != 0) {
            throw new IOException("unsupported zip: general purpose bit flag=" + b(i10));
        }
        int shortLe2 = c0Var.readShortLe() & 65535;
        int shortLe3 = c0Var.readShortLe() & 65535;
        int shortLe4 = c0Var.readShortLe() & 65535;
        long intLe2 = ((long) c0Var.readIntLe()) & 4294967295L;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f27030a = ((long) c0Var.readIntLe()) & 4294967295L;
        kotlin.jvm.internal.z zVar2 = new kotlin.jvm.internal.z();
        zVar2.f27030a = ((long) c0Var.readIntLe()) & 4294967295L;
        int shortLe5 = c0Var.readShortLe() & 65535;
        int shortLe6 = c0Var.readShortLe() & 65535;
        int shortLe7 = 65535 & c0Var.readShortLe();
        c0Var.skip(8L);
        kotlin.jvm.internal.z zVar3 = new kotlin.jvm.internal.z();
        zVar3.f27030a = ((long) c0Var.readIntLe()) & 4294967295L;
        String utf8 = c0Var.readUtf8(shortLe5);
        if (n.z(utf8, (char) 0)) {
            throw new IOException("bad zip: filename contains 0x00");
        }
        long j = zVar2.f27030a == 4294967295L ? 8 : 0L;
        long j10 = zVar.f27030a == 4294967295L ? j + ((long) 8) : j;
        if (zVar3.f27030a == 4294967295L) {
            j10 += (long) 8;
        }
        long j11 = j10;
        a0 a0Var = new a0();
        a0 a0Var2 = new a0();
        a0 a0Var3 = new a0();
        w wVar = new w();
        d(c0Var, shortLe6, new j(wVar, j11, zVar2, c0Var, zVar, zVar3, a0Var, a0Var2, a0Var3));
        if (j11 > 0 && !wVar.f27027a) {
            throw new IOException("bad zip: zip64 extra required but absent");
        }
        String utf9 = c0Var.readUtf8(shortLe7);
        String str = z.f35459b;
        return new h(z.a.b("/").d(utf8), xc.l.q(utf8, "/", false), utf9, intLe2, zVar.f27030a, zVar2.f27030a, shortLe2, zVar3.f27030a, shortLe4, shortLe3, (Long) a0Var.f27018a, (Long) a0Var2.f27018a, (Long) a0Var3.f27018a, 57344);
    }

    public static final void d(vd.g gVar, int i10, p<? super Integer, ? super Long, r> pVar) {
        long j = i10;
        while (j != 0) {
            if (j < 4) {
                throw new IOException("bad zip: truncated header in extra field");
            }
            int shortLe = gVar.readShortLe() & 65535;
            long shortLe2 = ((long) gVar.readShortLe()) & 65535;
            long j10 = j - ((long) 4);
            if (j10 < shortLe2) {
                throw new IOException("bad zip: truncated value in extra field");
            }
            gVar.require(shortLe2);
            long j11 = gVar.getBuffer().f35400b;
            pVar.invoke(Integer.valueOf(shortLe), Long.valueOf(shortLe2));
            long j12 = (gVar.getBuffer().f35400b + shortLe2) - j11;
            if (j12 < 0) {
                throw new IOException(androidx.appcompat.view.menu.r.f(shortLe, "unsupported zip: too many bytes processed for "));
            }
            if (j12 > 0) {
                gVar.getBuffer().skip(j12);
            }
            j = j10 - shortLe2;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final h e(c0 c0Var, h hVar) throws IOException {
        int intLe = c0Var.readIntLe();
        if (intLe != 67324752) {
            throw new IOException("bad zip: expected " + b(67324752) + " but was " + b(intLe));
        }
        c0Var.skip(2L);
        short shortLe = c0Var.readShortLe();
        int i10 = shortLe & 65535;
        if ((shortLe & 1) != 0) {
            throw new IOException("unsupported zip: general purpose bit flag=" + b(i10));
        }
        c0Var.skip(18L);
        long shortLe2 = ((long) c0Var.readShortLe()) & 65535;
        int shortLe3 = c0Var.readShortLe() & 65535;
        c0Var.skip(shortLe2);
        if (hVar == null) {
            c0Var.skip(shortLe3);
            return null;
        }
        a0 a0Var = new a0();
        a0 a0Var2 = new a0();
        a0 a0Var3 = new a0();
        d(c0Var, shortLe3, new k(c0Var, a0Var, a0Var2, a0Var3));
        return new h(hVar.f36298a, hVar.f36299b, hVar.f36300c, hVar.f36301d, hVar.f36302e, hVar.f36303f, hVar.f36304g, hVar.f36305h, hVar.f36306i, hVar.j, hVar.f36307k, hVar.f36308l, hVar.f36309m, (Integer) a0Var.f27018a, (Integer) a0Var2.f27018a, (Integer) a0Var3.f27018a);
    }
}
