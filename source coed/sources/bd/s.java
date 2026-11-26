package bd;

import zc.j1;

/* JADX INFO: loaded from: classes3.dex */
public final class s {
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    public static final Object a(u uVar, pc.a aVar, ic.c cVar) {
        q qVar;
        if (cVar instanceof q) {
            qVar = (q) cVar;
            int i10 = qVar.f4658d;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                qVar.f4658d = i10 - Integer.MIN_VALUE;
            } else {
                qVar = new q(cVar);
            }
        } else {
            qVar = new q(cVar);
        }
        Object obj = qVar.f4657c;
        int i11 = qVar.f4658d;
        try {
            if (i11 == 0) {
                cc.l.a(obj);
                if (qVar.getContext().get(j1.a.f37523a) != uVar) {
                    throw new IllegalStateException("awaitClose() can only be invoked from the producer context");
                }
                qVar.f4655a = uVar;
                qVar.f4656b = (kotlin.jvm.internal.m) aVar;
                qVar.f4658d = 1;
                zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(qVar));
                iVar.s();
                uVar.c(new r(iVar));
                Object objR = iVar.r();
                hc.a aVar2 = hc.a.f23978a;
                aVar = aVar;
                if (objR == aVar2) {
                    return aVar2;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                pc.a aVar3 = (pc.a) qVar.f4656b;
                cc.l.a(obj);
                aVar = aVar3;
            }
            aVar.invoke();
            return cc.r.f5602a;
        } catch (Throwable th2) {
            aVar.invoke();
            throw th2;
        }
    }
}
