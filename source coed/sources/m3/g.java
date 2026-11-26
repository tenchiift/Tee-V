package m3;

import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes.dex */
public final class g {
    /* JADX WARN: Code duplicated, block: B:30:0x0077  */
    /* JADX WARN: Code duplicated, block: B:37:0x0088  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [T, androidx.lifecycle.q, m3.f] */
    public static final Object a(androidx.lifecycle.k kVar, ic.c cVar) throws Throwable {
        e eVar;
        androidx.lifecycle.k kVar2;
        a0 a0Var;
        Throwable th2;
        androidx.lifecycle.k kVar3;
        androidx.lifecycle.q qVar;
        androidx.lifecycle.q qVar2;
        if (cVar instanceof e) {
            eVar = (e) cVar;
            int i10 = eVar.f28033d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                eVar.f28033d = i10 - Integer.MIN_VALUE;
            } else {
                eVar = new e(cVar);
            }
        } else {
            eVar = new e(cVar);
        }
        Object obj = eVar.f28032c;
        int i11 = eVar.f28033d;
        if (i11 != 0) {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a0Var = eVar.f28031b;
            kVar2 = eVar.f28030a;
            try {
                cc.l.a(obj);
                kVar3 = kVar2;
                qVar2 = (androidx.lifecycle.q) a0Var.f27018a;
                if (qVar2 != null) {
                    kVar3.c(qVar2);
                }
                return cc.r.f5602a;
            } catch (Throwable th3) {
                th2 = th3;
                qVar = (androidx.lifecycle.q) a0Var.f27018a;
                if (qVar != null) {
                    kVar2.c(qVar);
                }
                throw th2;
            }
        }
        cc.l.a(obj);
        if (kVar.b().a(androidx.lifecycle.k.b.f2959d)) {
            return cc.r.f5602a;
        }
        a0 a0Var2 = new a0();
        try {
            eVar.f28030a = kVar;
            eVar.f28031b = a0Var2;
            eVar.f28033d = 1;
            zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(eVar));
            iVar.s();
            ?? fVar = new f(iVar);
            a0Var2.f27018a = fVar;
            kVar.a(fVar);
            Object objR = iVar.r();
            hc.a aVar = hc.a.f23978a;
            if (objR == aVar) {
                return aVar;
            }
            kVar3 = kVar;
            a0Var = a0Var2;
            qVar2 = (androidx.lifecycle.q) a0Var.f27018a;
            if (qVar2 != null) {
                kVar3.c(qVar2);
            }
            return cc.r.f5602a;
        } catch (Throwable th4) {
            kVar2 = kVar;
            a0Var = a0Var2;
            th2 = th4;
            qVar = (androidx.lifecycle.q) a0Var.f27018a;
            if (qVar != null) {
                kVar2.c(qVar);
            }
            throw th2;
        }
    }
}
