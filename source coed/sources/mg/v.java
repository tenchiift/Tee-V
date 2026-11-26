package mg;

import ag.z;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class v {
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(ag.n nVar, ng.e eVar) {
        og.i iVar;
        nVar.e(eVar.f29043a);
        oe.i iVar2 = nVar.f611a;
        nVar.e(eVar.f29045c);
        nVar.e(eVar.f29044b);
        nVar.e(eVar.f29046d);
        nVar.e(eVar.f29047e);
        ng.c cVar = eVar.f29048f;
        nVar.e(cVar != null ? cVar.f29018b : null);
        ng.c cVar2 = eVar.f29048f;
        nVar.d((cVar2 == null || (iVar = cVar2.f29017a) == null) ? 0 : iVar.ordinal());
        nVar.e(eVar.f29049g);
        nVar.e(eVar.f29050h);
        iVar2.v(eVar.f29052k ? (byte) -61 : (byte) -62);
        long j = eVar.f29053l;
        if (j < -32) {
            if (j < -32768) {
                if (j < -2147483648L) {
                    iVar2.A((byte) -45, j);
                } else {
                    iVar2.x((byte) -46, (int) j);
                }
            } else if (j < -128) {
                iVar2.D((byte) -47, (short) j);
            } else {
                iVar2.w((byte) -48, (byte) j);
            }
        } else if (j < 128) {
            iVar2.v((byte) j);
        } else if (j < 65536) {
            if (j < 256) {
                iVar2.w((byte) -52, (byte) j);
            } else {
                iVar2.D((byte) -51, (short) j);
            }
        } else if (j < 4294967296L) {
            iVar2.x((byte) -50, (int) j);
        } else {
            iVar2.A((byte) -49, j);
        }
        nVar.d(eVar.f29054m);
        nVar.d(eVar.f29056o);
        nVar.d(eVar.f29057p);
        iVar2.l(eVar.j);
        List<z<String, String>.a> listE = eVar.f29051i.e();
        iVar2.p(listE.size());
        Iterator<T> it = listE.iterator();
        while (it.hasNext()) {
            z.a aVar = (z.a) it.next();
            String str = (String) aVar.f630a;
            Value value = aVar.f631b;
            iVar2.u(str);
            nVar.e((String) value);
            cc.r rVar = cc.r.f5602a;
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0091 A[PHI: r4
      0x0091: PHI (r4v28 int) = (r4v36 int), (r4v37 int), (r4v38 int), (r4v39 int), (r4v40 int), (r4v41 int), (r4v42 int) binds: [B:27:0x008f, B:45:0x00dc, B:44:0x00d3, B:42:0x00c5, B:35:0x00ac, B:34:0x00a7, B:33:0x00a2] A[DONT_GENERATE, DONT_INLINE]] */
    public static ng.e b(ag.m mVar, HashMap map, byte b10) throws IOException {
        long j;
        og.i iVar;
        ng.c cVar;
        ng.e eVar = new ng.e();
        String strC = mVar.c();
        oe.m mVar2 = mVar.f608a;
        if (strC == null) {
            strC = "";
        }
        String strC2 = mVar.c();
        if (strC2 == null) {
            strC2 = "";
        }
        eVar.w(strC, strC2);
        eVar.f29045c = strC2;
        eVar.f29044b = mVar.c();
        eVar.x(mVar.c());
        eVar.f29047e = mVar.c();
        String strC3 = mVar.c();
        if (strC3 == null) {
            strC3 = aw.f3do;
        }
        Object cVar2 = map.get(strC3);
        if (cVar2 == null) {
            cVar2 = new ng.c(strC3, strC3);
            map.put(strC3, cVar2);
        }
        eVar.f29048f = (ng.c) cVar2;
        LinkedHashMap linkedHashMap = null;
        if (b10 >= 2) {
            int iX = mVar2.x();
            Integer numValueOf = Integer.valueOf(iX);
            if (iX <= 0) {
                numValueOf = null;
            }
            if (numValueOf != null && (iVar = (og.i) dc.k.x(numValueOf.intValue(), (og.i[]) og.i.f29975d.getValue())) != null && (cVar = eVar.f29048f) != null) {
                cVar.f29017a = iVar;
            }
        }
        eVar.f29049g = mVar.c();
        eVar.f29050h = mVar.c();
        eVar.f29052k = mVar2.u();
        byte b11 = mVar2.readByte();
        boolean zA = oe.g.a.a(b11);
        int i10 = b11;
        if (zA) {
            j = i10;
        } else {
            switch (b11) {
                case -52:
                    i10 = mVar2.readByte() & 255;
                    j = i10;
                    break;
                case -51:
                    i10 = mVar2.readShort() & 65535;
                    j = i10;
                    break;
                case -50:
                    int i11 = mVar2.readInt();
                    i10 = i11;
                    if (i11 < 0) {
                        j = ((long) (i11 & NetworkUtil.UNAVAILABLE)) + 2147483648L;
                    } else {
                        j = i10;
                    }
                    break;
                case -49:
                    j = mVar2.readLong();
                    if (j < 0) {
                        throw oe.m.l(j);
                    }
                    break;
                case -48:
                    i10 = mVar2.readByte();
                    j = i10;
                    break;
                case -47:
                    i10 = mVar2.readShort();
                    j = i10;
                    break;
                case -46:
                    i10 = mVar2.readInt();
                    j = i10;
                    break;
                case -45:
                    j = mVar2.readLong();
                    break;
                default:
                    throw oe.m.q("Integer", b11);
            }
        }
        eVar.f29053l = j;
        eVar.f29054m = mVar2.x();
        eVar.f29056o = mVar2.x();
        eVar.f29057p = mVar2.x();
        if (b10 >= 2) {
            double dW = mVar2.w();
            if (dW >= 0.5d) {
                eVar.j = dW;
            }
        }
        if (mVar2.d() == oe.b.f29812f) {
            mVar2.D();
        } else {
            int iA = mVar2.A();
            LinkedHashMap linkedHashMap2 = new LinkedHashMap(iA);
            for (int i12 = 0; i12 < iA; i12++) {
                String strC4 = mVar.c();
                if (strC4 == null) {
                    strC4 = "";
                }
                linkedHashMap2.put(strC4, mVar.c());
            }
            linkedHashMap = linkedHashMap2;
        }
        if (linkedHashMap != null) {
            for (Map.Entry entry : linkedHashMap.entrySet()) {
                eVar.b((String) entry.getKey(), (String) entry.getValue());
            }
        }
        return eVar;
    }
}
