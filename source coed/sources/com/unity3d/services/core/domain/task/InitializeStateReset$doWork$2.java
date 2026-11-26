package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.configuration.Configuration;
import com.unity3d.services.core.configuration.IModuleConfiguration;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.properties.SdkProperties;
import com.unity3d.services.core.webview.WebViewApp;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.util.concurrent.CancellationException;
import pc.p;
import zc.c0;
import zc.g2;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateReset$doWork$2", f = "InitializeStateReset.kt", l = {41}, m = "invokeSuspend")
public final class InitializeStateReset$doWork$2 extends i implements p<c0, d<? super k<? extends Configuration>>, Object> {
    final /* synthetic */ InitializeStateReset.Params $params;
    Object L$0;
    Object L$1;
    int label;
    final /* synthetic */ InitializeStateReset this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateReset$doWork$2(InitializeStateReset.Params params, InitializeStateReset initializeStateReset, d<? super InitializeStateReset$doWork$2> dVar) {
        super(2, dVar);
        this.$params = params;
        this.this$0 = initializeStateReset;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateReset$doWork$2(this.$params, this.this$0, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<? extends Configuration>> dVar) {
        return ((InitializeStateReset$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x007d A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x0083 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:38:0x0091 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:41:0x0096 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:43:0x00a2 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:46:0x00b1 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:48:0x00b9 A[Catch: all -> 0x0014, CancellationException -> 0x0017, TryCatch #2 {CancellationException -> 0x0017, all -> 0x0014, blocks: (B:6:0x0010, B:27:0x0060, B:32:0x006e, B:34:0x007d, B:36:0x0083, B:38:0x0091, B:39:0x0093, B:41:0x0096, B:43:0x00a2, B:44:0x00a9, B:45:0x00ac, B:46:0x00b1, B:47:0x00b8, B:48:0x00b9, B:49:0x00c0, B:30:0x0066, B:31:0x006d, B:15:0x0029, B:17:0x0034, B:19:0x0039, B:22:0x0041), top: B:60:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x00a9 A[SYNTHETIC] */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        InitializeStateReset.Params params;
        InitializeStateReset initializeStateReset;
        InitializeStateReset.Params params2;
        int i10;
        Class[] moduleConfigurationList;
        IModuleConfiguration moduleConfiguration;
        int i11 = this.label;
        try {
            if (i11 == 0) {
                l.a(obj);
                params = this.$params;
                initializeStateReset = this.this$0;
                DeviceLog.debug("Unity Ads init: starting init");
                WebViewApp currentApp = WebViewApp.getCurrentApp();
                if (currentApp != null) {
                    currentApp.resetWebViewAppInitialization();
                }
                if ((currentApp != null ? currentApp.getWebView() : null) != null) {
                    long webViewAppCreateTimeout = params.getConfig().getWebViewAppCreateTimeout();
                    InitializeStateReset$doWork$2$1$success$1 initializeStateReset$doWork$2$1$success$1 = new InitializeStateReset$doWork$2$1$success$1(initializeStateReset, currentApp, null);
                    this.L$0 = params;
                    this.L$1 = initializeStateReset;
                    this.label = 1;
                    Object objC = g2.c(webViewAppCreateTimeout, initializeStateReset$doWork$2$1$success$1, this);
                    a aVar2 = a.f23978a;
                    if (objC == aVar2) {
                        return aVar2;
                    }
                    params2 = params;
                    obj = objC;
                }
                initializeStateReset.unregisterLifecycleCallbacks();
                SdkProperties.setCacheDirectory(null);
                SdkProperties.setWebViewCacheDirectory(null);
                if (SdkProperties.getCacheDirectory() != null) {
                    throw new Exception("Cache directory is NULL");
                }
                if (SdkProperties.getWebViewCacheDirectory() != null) {
                    throw new Exception("WebView cache directory is NULL");
                }
                SdkProperties.setInitialized(false);
                moduleConfigurationList = params.getConfig().getModuleConfigurationList();
                if (moduleConfigurationList == null) {
                    moduleConfigurationList = new Class[0];
                }
                for (Class cls : moduleConfigurationList) {
                    moduleConfiguration = params.getConfig().getModuleConfiguration(cls);
                    if (moduleConfiguration != null) {
                        moduleConfiguration.resetState(params.getConfig());
                    }
                }
                aVar = params.getConfig();
                if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
                    aVar = new k.a(thA);
                }
                return new k(aVar);
            }
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            initializeStateReset = (InitializeStateReset) this.L$1;
            params2 = (InitializeStateReset.Params) this.L$0;
            l.a(obj);
            if (((r) obj) == null) {
                throw new Exception("Reset failed on opening ConditionVariable");
            }
            params = params2;
            initializeStateReset.unregisterLifecycleCallbacks();
            SdkProperties.setCacheDirectory(null);
            SdkProperties.setWebViewCacheDirectory(null);
            if (SdkProperties.getCacheDirectory() != null) {
                throw new Exception("Cache directory is NULL");
            }
            if (SdkProperties.getWebViewCacheDirectory() != null) {
                throw new Exception("WebView cache directory is NULL");
            }
            SdkProperties.setInitialized(false);
            moduleConfigurationList = params.getConfig().getModuleConfigurationList();
            if (moduleConfigurationList == null) {
                moduleConfigurationList = new Class[0];
            }
            while (i10 < r2) {
                moduleConfiguration = params.getConfig().getModuleConfiguration(cls);
                if (moduleConfiguration != null) {
                    moduleConfiguration.resetState(params.getConfig());
                }
            }
            aVar = params.getConfig();
            if (aVar instanceof k.a) {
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
