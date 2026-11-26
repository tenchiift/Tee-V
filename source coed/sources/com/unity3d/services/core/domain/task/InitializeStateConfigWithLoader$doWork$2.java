package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.configuration.ConfigurationLoader;
import com.unity3d.services.core.configuration.ConfigurationRequestFactory;
import com.unity3d.services.core.configuration.ErrorState;
import com.unity3d.services.core.configuration.InitRequestType;
import com.unity3d.services.core.configuration.InitializeEventsMetricSender;
import com.unity3d.services.core.configuration.PrivacyConfigStorage;
import com.unity3d.services.core.configuration.PrivacyConfigurationLoader;
import com.unity3d.services.core.device.reader.DeviceInfoDataFactory;
import com.unity3d.services.core.extensions.AbortRetryException;
import com.unity3d.services.core.extensions.TaskExtensionsKt;
import com.unity3d.services.core.network.core.HttpClient;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.b0;
import pc.p;
import zc.c0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateConfigWithLoader$doWork$2", f = "InitializeStateConfigWithLoader.kt", l = {58, 101, 109}, m = "invokeSuspend")
public final class InitializeStateConfigWithLoader$doWork$2 extends i implements p<c0, d<? super k<? extends Configuration>>, Object> {
    final /* synthetic */ InitializeStateConfigWithLoader.Params $params;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    int label;
    final /* synthetic */ InitializeStateConfigWithLoader this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateConfigWithLoader$doWork$2(InitializeStateConfigWithLoader initializeStateConfigWithLoader, InitializeStateConfigWithLoader.Params params, d<? super InitializeStateConfigWithLoader$doWork$2> dVar) {
        super(2, dVar);
        this.this$0 = initializeStateConfigWithLoader;
        this.$params = params;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        InitializeStateConfigWithLoader$doWork$2 initializeStateConfigWithLoader$doWork$2 = new InitializeStateConfigWithLoader$doWork$2(this.this$0, this.$params, dVar);
        initializeStateConfigWithLoader$doWork$2.L$0 = obj;
        return initializeStateConfigWithLoader$doWork$2;
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<? extends Configuration>> dVar) {
        return ((InitializeStateConfigWithLoader$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:52:0x019b A[Catch: all -> 0x0022, CancellationException -> 0x0025, TryCatch #6 {CancellationException -> 0x0025, all -> 0x0022, blocks: (B:8:0x001d, B:56:0x01c6, B:62:0x01f7, B:50:0x0197, B:52:0x019b, B:57:0x01d0, B:58:0x01e2, B:49:0x0191, B:37:0x0154, B:39:0x0158, B:59:0x01e3, B:60:0x01f0, B:61:0x01f1, B:36:0x014d, B:27:0x0082), top: B:82:0x000d }] */
    /* JADX WARN: Code duplicated, block: B:55:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:57:0x01d0 A[Catch: all -> 0x0022, CancellationException -> 0x0025, TryCatch #6 {CancellationException -> 0x0025, all -> 0x0022, blocks: (B:8:0x001d, B:56:0x01c6, B:62:0x01f7, B:50:0x0197, B:52:0x019b, B:57:0x01d0, B:58:0x01e2, B:49:0x0191, B:37:0x0154, B:39:0x0158, B:59:0x01e3, B:60:0x01f0, B:61:0x01f1, B:36:0x014d, B:27:0x0082), top: B:82:0x000d }] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [T, com.unity3d.services.core.configuration.Configuration] */
    /* JADX WARN: Type inference failed for: r3v4, types: [T, com.unity3d.services.core.configuration.PrivacyConfigurationLoader] */
    /* JADX WARN: Type inference failed for: r6v1, types: [T, com.unity3d.services.core.configuration.ConfigurationLoader, com.unity3d.services.core.configuration.IConfigurationLoader] */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        a0 a0Var;
        InitializeStateConfigWithLoader initializeStateConfigWithLoader;
        InitializeStateConfigWithLoader.Params params;
        a0 a0Var2;
        Object aVar2;
        InitializeStateConfigWithLoader initializeStateConfigWithLoader2;
        InitializeStateConfigWithLoader.Params params2;
        a0 a0Var3;
        a0 a0Var4;
        a0 a0Var5;
        Object objMo231invokegIAlus;
        Object aVar3;
        a0 a0Var6;
        a0 a0Var7;
        InitializeStateConfigWithLoader initializeStateConfigWithLoader3;
        InitializeStateConfigWithLoader.Params params3;
        a0 a0Var8;
        y io;
        InitializeStateConfigWithLoader$doWork$2$1$1 initializeStateConfigWithLoader$doWork$2$1$1;
        a0 a0Var9;
        T t10;
        int i10 = this.label;
        a aVar4 = a.f23978a;
        try {
            if (i10 == 0) {
                l.a(obj);
                c0 c0Var = (c0) this.L$0;
                InitializeStateConfigWithLoader initializeStateConfigWithLoader4 = this.this$0;
                InitializeStateConfigWithLoader.Params params4 = this.$params;
                PrivacyConfigStorage privacyConfigStorage = PrivacyConfigStorage.getInstance();
                DeviceInfoDataFactory deviceInfoDataFactory = new DeviceInfoDataFactory(initializeStateConfigWithLoader4.sdkMetricsSender);
                a0 a0Var10 = new a0();
                ?? configurationLoader = new ConfigurationLoader(new ConfigurationRequestFactory(params4.getConfig(), deviceInfoDataFactory.getDeviceInfoData(InitRequestType.TOKEN)), initializeStateConfigWithLoader4.sdkMetricsSender, (HttpClient) initializeStateConfigWithLoader4.getServiceProvider().getRegistry().getService("", b0.a(HttpClient.class)));
                a0Var10.f27018a = configurationLoader;
                a0Var10.f27018a = new PrivacyConfigurationLoader(configurationLoader, new ConfigurationRequestFactory(params4.getConfig(), deviceInfoDataFactory.getDeviceInfoData(InitRequestType.PRIVACY)), privacyConfigStorage, (HttpClient) initializeStateConfigWithLoader4.getServiceProvider().getRegistry().getService("", b0.a(HttpClient.class)));
                a0 a0Var11 = new a0();
                a0Var11.f27018a = new Configuration();
                try {
                    int maxRetries = params4.getConfig().getMaxRetries();
                    double retryScalingFactor = params4.getConfig().getRetryScalingFactor();
                    long retryDelay = params4.getConfig().getRetryDelay();
                    InitializationException initializationException = new InitializationException(ErrorState.NetworkConfigRequest, new Exception(), params4.getConfig());
                    InitializeStateConfigWithLoader$doWork$2$1$configResult$1$1 initializeStateConfigWithLoader$doWork$2$1$configResult$1$1 = new InitializeStateConfigWithLoader$doWork$2$1$configResult$1$1(initializeStateConfigWithLoader4, a0Var10, a0Var11, null);
                    this.L$0 = c0Var;
                    this.L$1 = initializeStateConfigWithLoader4;
                    this.L$2 = params4;
                    this.L$3 = a0Var10;
                    this.L$4 = a0Var11;
                    this.label = 1;
                    if (TaskExtensionsKt.withRetry(retryDelay, maxRetries, retryScalingFactor, initializationException, initializeStateConfigWithLoader$doWork$2$1$configResult$1$1, this) != aVar4) {
                        a0Var = a0Var11;
                        initializeStateConfigWithLoader = initializeStateConfigWithLoader4;
                        params = params4;
                        a0Var2 = a0Var10;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    a0Var = a0Var11;
                    initializeStateConfigWithLoader = initializeStateConfigWithLoader4;
                    params = params4;
                    a0Var2 = a0Var10;
                    aVar2 = new k.a(th);
                }
                return aVar4;
            }
            if (i10 == 1) {
                a0Var = (a0) this.L$4;
                a0Var2 = (a0) this.L$3;
                params = (InitializeStateConfigWithLoader.Params) this.L$2;
                initializeStateConfigWithLoader = (InitializeStateConfigWithLoader) this.L$1;
                try {
                    l.a(obj);
                } catch (Throwable th3) {
                    th = th3;
                    aVar2 = new k.a(th);
                }
            } else {
                if (i10 == 2) {
                    a0Var = (a0) this.L$4;
                    a0Var5 = (a0) this.L$3;
                    a0Var3 = (a0) this.L$2;
                    params2 = (InitializeStateConfigWithLoader.Params) this.L$1;
                    initializeStateConfigWithLoader2 = (InitializeStateConfigWithLoader) this.L$0;
                    try {
                        l.a(obj);
                        objMo231invokegIAlus = ((k) obj).f5590a;
                        aVar3 = new k(objMo231invokegIAlus);
                    } catch (Throwable th4) {
                        th = th4;
                        aVar3 = new k.a(th);
                    }
                    a0Var6 = a0Var3;
                    a0Var7 = a0Var5;
                    initializeStateConfigWithLoader3 = initializeStateConfigWithLoader2;
                    params3 = params2;
                    a0Var8 = a0Var;
                    if (!(aVar3 instanceof k.a)) {
                        throw new InitializationException(ErrorState.NetworkConfigRequest, new Exception("No connected events within the timeout!"), params3.getConfig());
                    }
                    InitializeEventsMetricSender.getInstance().onRetryConfig();
                    io = initializeStateConfigWithLoader3.dispatchers.getIo();
                    initializeStateConfigWithLoader$doWork$2$1$1 = new InitializeStateConfigWithLoader$doWork$2$1$1(a0Var6, a0Var7, initializeStateConfigWithLoader3, params3, null);
                    this.L$0 = a0Var7;
                    this.L$1 = a0Var8;
                    this.L$2 = null;
                    this.L$3 = null;
                    this.L$4 = null;
                    this.label = 3;
                    if (f.d(io, initializeStateConfigWithLoader$doWork$2$1$1, this) != aVar4) {
                        a0Var9 = a0Var7;
                    }
                    return aVar4;
                }
                if (i10 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a0Var8 = (a0) this.L$1;
                a0Var9 = (a0) this.L$0;
                l.a(obj);
            }
            Configuration configuration = (Configuration) a0Var9.f27018a;
            a0 a0Var12 = a0Var9;
            a0Var = a0Var8;
            a0Var4 = a0Var12;
            t10 = configuration;
            a0Var.f27018a = t10;
            aVar = a0Var4.f27018a;
            if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
                aVar = new k.a(thA);
            }
            return new k(aVar);
            aVar2 = r.f5602a;
            initializeStateConfigWithLoader2 = initializeStateConfigWithLoader;
            params2 = params;
            a0Var3 = a0Var2;
            if (aVar2 instanceof k.a) {
                Throwable thA2 = k.a(aVar2);
                if (thA2 instanceof AbortRetryException) {
                    throw new InitializationException(ErrorState.NetworkConfigRequest, (Exception) thA2, params2.getConfig());
                }
                try {
                    InitializeStateNetworkError initializeStateNetworkError = initializeStateConfigWithLoader2.initializeStateNetworkError;
                    InitializeStateNetworkError.Params params5 = new InitializeStateNetworkError.Params(params2.getConfig());
                    this.L$0 = initializeStateConfigWithLoader2;
                    this.L$1 = params2;
                    this.L$2 = a0Var3;
                    this.L$3 = a0Var;
                    this.L$4 = a0Var;
                    this.label = 2;
                    objMo231invokegIAlus = initializeStateNetworkError.mo231invokegIAlus(params5, this);
                    if (objMo231invokegIAlus != aVar4) {
                        a0Var5 = a0Var;
                        aVar3 = new k(objMo231invokegIAlus);
                        a0Var6 = a0Var3;
                        a0Var7 = a0Var5;
                        initializeStateConfigWithLoader3 = initializeStateConfigWithLoader2;
                        params3 = params2;
                        a0Var8 = a0Var;
                        if (!(aVar3 instanceof k.a)) {
                            throw new InitializationException(ErrorState.NetworkConfigRequest, new Exception("No connected events within the timeout!"), params3.getConfig());
                        }
                        InitializeEventsMetricSender.getInstance().onRetryConfig();
                        io = initializeStateConfigWithLoader3.dispatchers.getIo();
                        initializeStateConfigWithLoader$doWork$2$1$1 = new InitializeStateConfigWithLoader$doWork$2$1$1(a0Var6, a0Var7, initializeStateConfigWithLoader3, params3, null);
                        this.L$0 = a0Var7;
                        this.L$1 = a0Var8;
                        this.L$2 = null;
                        this.L$3 = null;
                        this.L$4 = null;
                        this.label = 3;
                        if (f.d(io, initializeStateConfigWithLoader$doWork$2$1$1, this) != aVar4) {
                            a0Var9 = a0Var7;
                            Configuration configuration2 = (Configuration) a0Var9.f27018a;
                            a0 a0Var13 = a0Var9;
                            a0Var = a0Var8;
                            a0Var4 = a0Var13;
                            t10 = configuration2;
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    a0Var5 = a0Var;
                    aVar3 = new k.a(th);
                }
                return aVar4;
            }
            a0Var4 = a0Var;
            t10 = (Configuration) a0Var.f27018a;
            a0Var.f27018a = t10;
            aVar = a0Var4.f27018a;
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th6) {
            aVar = new k.a(th6);
        }
        if (aVar instanceof k.a) {
            aVar = new k.a(thA);
        }
        return new k(aVar);
    }
}
