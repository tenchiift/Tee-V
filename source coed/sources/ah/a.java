package ah;

import android.content.Context;
import android.graphics.Color;
import android.util.TypedValue;
import android.view.View;
import java.io.ByteArrayOutputStream;
import java.util.Map;
import java.util.Set;
import org.msgpack.core.buffer.OutputStreamBufferOutput;

/* JADX INFO: loaded from: classes4.dex */
public class a implements g3.d {
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final Object b(cd.y0 y0Var, pc.q qVar, Throwable th2, ic.c cVar) {
        cd.i iVar;
        if (cVar instanceof cd.i) {
            iVar = (cd.i) cVar;
            int i10 = iVar.f5651c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                iVar.f5651c = i10 - Integer.MIN_VALUE;
            } else {
                iVar = new cd.i(cVar);
            }
        } else {
            iVar = new cd.i(cVar);
        }
        Object obj = iVar.f5650b;
        int i11 = iVar.f5651c;
        try {
            if (i11 == 0) {
                cc.l.a(obj);
                iVar.f5649a = th2;
                iVar.f5651c = 1;
                Object objInvoke = qVar.invoke(y0Var, th2, iVar);
                hc.a aVar = hc.a.f23978a;
                if (objInvoke == aVar) {
                    return aVar;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                th2 = iVar.f5649a;
                cc.l.a(obj);
            }
            return cc.r.f5602a;
        } catch (Throwable th3) {
            if (th2 != null && th2 != th3) {
                a1.h.b(th3, th2);
            }
            throw th3;
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: ModVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 ze.h, still in use, count: 2, list:
          (r0v0 ze.h) from 0x009e: MOVE (r18v0 ze.h) = (r0v0 ze.h)
          (r0v0 ze.h) from 0x0093: MOVE (r18v4 ze.h) = (r0v0 ze.h)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
        	at jadx.core.utils.InsnRemover.addAndUnbind(InsnRemover.java:59)
        	at jadx.core.dex.visitors.ModVisitor.removeStep(ModVisitor.java:468)
        	at jadx.core.dex.visitors.ModVisitor.visit(ModVisitor.java:97)
        */
    public static final ze.h c(android.content.Context r22) {
        /*
            Method dump skipped, instruction units count: 569
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: ah.a.c(android.content.Context):ze.h");
    }

    public static int d(int i10, View view) {
        Context context = view.getContext();
        TypedValue typedValueC = i9.b.c(view.getContext(), i10, view.getClass().getCanonicalName());
        int i11 = typedValueC.resourceId;
        return i11 != 0 ? j0.a.b(i11, context) : typedValueC.data;
    }

    public static int e(Context context, int i10, int i11) {
        Integer numValueOf;
        TypedValue typedValueA = i9.b.a(i10, context);
        if (typedValueA != null) {
            int i12 = typedValueA.resourceId;
            numValueOf = Integer.valueOf(i12 != 0 ? j0.a.b(i12, context) : typedValueA.data);
        } else {
            numValueOf = null;
        }
        return numValueOf != null ? numValueOf.intValue() : i11;
    }

    public static String f(long j, String[] strArr) {
        long j10 = 4294967295L & j;
        long j11 = (j10 ^ (j10 >>> 33)) * 7109453100751455733L;
        long jK = a4.b.k(((j11 ^ (j11 >>> 28)) * (-3808689974395783757L)) >>> 32);
        long j12 = (jK >>> 32) & 65535;
        long jK2 = a4.b.k(jK);
        int i10 = (int) (((j >>> 32) ^ j12) ^ ((jK2 >>> 16) & (-65536)));
        long jK3 = a4.b.k(jK2) ^ (((long) strArr[i10 / 8191].charAt(i10 % 8191)) << 32);
        int i11 = (int) ((jK3 >>> 32) & 65535);
        char[] cArr = new char[i11];
        for (int i12 = 0; i12 < i11; i12++) {
            int i13 = i10 + i12 + 1;
            jK3 = a4.b.k(jK3) ^ (((long) strArr[i13 / 8191].charAt(i13 % 8191)) << 32);
            cArr[i12] = (char) ((jK3 >>> 32) & 65535);
        }
        return new String(cArr);
    }

    public static int g(int i10, float f10, int i11) {
        return l0.a.g(l0.a.i(i11, Math.round(Color.alpha(i11) * f10)), i10);
    }

    public static void h(Set set) {
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            oe.g.b bVar = oe.g.f29834b;
            oe.i iVar = new oe.i(new OutputStreamBufferOutput(byteArrayOutputStream, bVar.f29838c), bVar);
            try {
                ag.n nVar = new ag.n(iVar);
                nVar.c((byte) 2);
                nVar.a(dc.s.x0(set));
                cc.r rVar = cc.r.f5602a;
                iVar.close();
                cg.l.f5883t.a(new cg.w((fg.c) null, (Map) null, new cg.s(byteArrayOutputStream.toByteArray()), 7));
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

    @Override // g3.d
    public boolean a() {
        return true;
    }

    @Override // g3.d
    public void shutdown() {
    }
}
