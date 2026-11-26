package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.configuration.IModuleConfiguration;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateComplete$doWork$2", f = "InitializeStateComplete.kt", l = {26}, m = "invokeSuspend")
public final class InitializeStateComplete$doWork$2 extends i implements p<c0, d<? super k<? extends r>>, Object> {
    final /* synthetic */ InitializeStateComplete.Params $params;
    int label;
    final /* synthetic */ InitializeStateComplete this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateComplete$doWork$2(InitializeStateComplete.Params params, InitializeStateComplete initializeStateComplete, d<? super InitializeStateComplete$doWork$2> dVar) {
        super(2, dVar);
        this.$params = params;
        this.this$0 = initializeStateComplete;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateComplete$doWork$2(this.$params, this.this$0, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<r>> dVar) {
        return ((InitializeStateComplete$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        int i10 = this.label;
        try {
            if (i10 == 0) {
                l.a(obj);
                InitializeStateComplete.Params params = this.$params;
                InitializeStateComplete initializeStateComplete = this.this$0;
                for (Class cls : params.getConfig().getModuleConfigurationList()) {
                    IModuleConfiguration moduleConfiguration = params.getConfig().getModuleConfiguration(cls);
                    if (moduleConfiguration != null) {
                        moduleConfiguration.initCompleteState(params.getConfig());
                    }
                }
                a1.i iVar = initializeStateComplete.dataStore;
                InitializeStateComplete$doWork$2$1$1 initializeStateComplete$doWork$2$1$1 = new InitializeStateComplete$doWork$2$1$1(null);
                this.label = 1;
                Object objA = iVar.a(initializeStateComplete$doWork$2$1$1, this);
                a aVar2 = a.f23978a;
                if (objA == aVar2) {
                    return aVar2;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            aVar = r.f5602a;
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
            aVar = new k.a(thA);
        }
        return new k(aVar);
    }
}
