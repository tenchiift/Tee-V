package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.configuration.ErrorState;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.properties.SdkProperties;
import com.unity3d.services.core.request.NetworkIOException;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateConfig$doWork$2", f = "InitializeStateConfig.kt", l = {32}, m = "invokeSuspend")
public final class InitializeStateConfig$doWork$2 extends i implements p<c0, d<? super k<? extends Configuration>>, Object> {
    final /* synthetic */ InitializeStateConfig.Params $params;
    Object L$0;
    int label;
    final /* synthetic */ InitializeStateConfig this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateConfig$doWork$2(InitializeStateConfig.Params params, InitializeStateConfig initializeStateConfig, d<? super InitializeStateConfig$doWork$2> dVar) {
        super(2, dVar);
        this.$params = params;
        this.this$0 = initializeStateConfig;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateConfig$doWork$2(this.$params, this.this$0, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<? extends Configuration>> dVar) {
        return ((InitializeStateConfig$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v9 */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        Object objMo231invokegIAlus;
        Configuration configuration = "Unity Ads init: load configuration from ";
        int i10 = this.label;
        try {
            try {
                if (i10 == 0) {
                    l.a(obj);
                    InitializeStateConfig.Params params = this.$params;
                    InitializeStateConfig initializeStateConfig = this.this$0;
                    DeviceLog.info("Unity Ads init: load configuration from " + SdkProperties.getConfigUrl());
                    Configuration configuration2 = new Configuration(SdkProperties.getConfigUrl(), params.getConfig().getExperimentsReader());
                    InitializeStateConfigWithLoader initializeStateConfigWithLoader = initializeStateConfig.initializeStateConfigWithLoader;
                    InitializeStateConfigWithLoader.Params params2 = new InitializeStateConfigWithLoader.Params(configuration2);
                    this.L$0 = configuration2;
                    this.label = 1;
                    objMo231invokegIAlus = initializeStateConfigWithLoader.mo231invokegIAlus((BaseParams) params2, (d<? super k<? extends Configuration>>) this);
                    a aVar2 = a.f23978a;
                    configuration = configuration2;
                    if (objMo231invokegIAlus == aVar2) {
                        return aVar2;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    Configuration configuration3 = (Configuration) this.L$0;
                    l.a(obj);
                    objMo231invokegIAlus = ((k) obj).f5590a;
                    configuration = configuration3;
                }
                l.a(objMo231invokegIAlus);
                aVar = (Configuration) objMo231invokegIAlus;
            } catch (NetworkIOException e10) {
                throw new InitializationException(ErrorState.NetworkConfigRequest, e10, configuration);
            }
        } catch (CancellationException e11) {
            throw e11;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
            aVar = new k.a(thA);
        }
        return new k(aVar);
    }
}
