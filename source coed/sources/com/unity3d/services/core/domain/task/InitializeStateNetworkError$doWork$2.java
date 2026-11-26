package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.connectivity.ConnectivityMonitor;
import com.unity3d.services.core.log.DeviceLog;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import pc.p;
import zc.c0;
import zc.g2;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateNetworkError$doWork$2", f = "InitializeStateNetworkError.kt", l = {39}, m = "invokeSuspend")
public final class InitializeStateNetworkError$doWork$2 extends i implements p<c0, d<? super k<? extends r>>, Object> {
    final /* synthetic */ InitializeStateNetworkError.Params $params;
    Object L$0;
    int label;
    final /* synthetic */ InitializeStateNetworkError this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateNetworkError$doWork$2(InitializeStateNetworkError initializeStateNetworkError, InitializeStateNetworkError.Params params, d<? super InitializeStateNetworkError$doWork$2> dVar) {
        super(2, dVar);
        this.this$0 = initializeStateNetworkError;
        this.$params = params;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateNetworkError$doWork$2(this.this$0, this.$params, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<r>> dVar) {
        return ((InitializeStateNetworkError$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        InitializeStateNetworkError initializeStateNetworkError;
        int i10 = this.label;
        try {
            if (i10 == 0) {
                l.a(obj);
                initializeStateNetworkError = this.this$0;
                InitializeStateNetworkError.Params params = this.$params;
                DeviceLog.error("Unity Ads init: network error, waiting for connection events");
                initializeStateNetworkError.maximumConnectedEvents = params.getConfig().getMaximumConnectedEvents();
                initializeStateNetworkError.connectedEventThreshold = params.getConfig().getConnectedEventThreshold();
                long networkErrorTimeout = params.getConfig().getNetworkErrorTimeout();
                InitializeStateNetworkError$doWork$2$1$success$1 initializeStateNetworkError$doWork$2$1$success$1 = new InitializeStateNetworkError$doWork$2$1$success$1(initializeStateNetworkError, null);
                this.L$0 = initializeStateNetworkError;
                this.label = 1;
                obj = g2.c(networkErrorTimeout, initializeStateNetworkError$doWork$2$1$success$1, this);
                a aVar2 = a.f23978a;
                if (obj == aVar2) {
                    return aVar2;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                initializeStateNetworkError = (InitializeStateNetworkError) this.L$0;
                l.a(obj);
            }
            if (((r) obj) == null) {
                ConnectivityMonitor.removeListener(initializeStateNetworkError);
                throw new Exception("No connected events within the timeout!");
            }
            aVar = r.f5602a;
            if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
                aVar = new k.a(thA);
            }
            return new k(aVar);
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
    }
}
