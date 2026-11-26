package com.unity3d.services.core.configuration;

import android.app.Application;
import android.content.Context;
import cc.l;
import cc.r;
import com.unity3d.ads.core.data.repository.OrientationRepository;
import com.unity3d.services.core.di.ServiceProvider;
import com.unity3d.services.core.properties.ClientProperties;
import com.unity3d.services.core.properties.SdkProperties;
import dc.u;
import gc.d;
import ic.e;
import ic.i;
import java.util.List;
import kotlin.jvm.internal.b0;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.r0;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class AdsSdkInitializer implements b2.b {

    /* JADX INFO: renamed from: com.unity3d.services.core.configuration.AdsSdkInitializer$create$1, reason: invalid class name */
    @e(c = "com.unity3d.services.core.configuration.AdsSdkInitializer$create$1", f = "AdsSdkInitializer.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ Context $context;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(Context context, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$context = context;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$context, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            ((OrientationRepository) ServiceProvider.INSTANCE.getRegistry().getService("", b0.a(OrientationRepository.class))).invoke();
            try {
                j8.a.a(this.$context);
            } catch (Throwable unused) {
            }
            return r.f5602a;
        }
    }

    @Override // b2.b
    public /* bridge */ /* synthetic */ Object create(Context context) {
        m229create(context);
        return r.f5602a;
    }

    /* JADX INFO: renamed from: create, reason: collision with other method in class */
    public void m229create(Context context) {
        ClientProperties.setApplicationContext(context.getApplicationContext());
        if (context instanceof Application) {
            ClientProperties.setApplication((Application) context);
        } else if (context.getApplicationContext() instanceof Application) {
            ClientProperties.setApplication((Application) context.getApplicationContext());
        }
        SdkProperties.setAppInitializationTimeSinceEpoch(System.currentTimeMillis());
        f.b(d0.f(d0.a(r0.f37554a), new AdsSdkInitializer$create$$inlined$CoroutineExceptionHandler$1(z.a.f37582a)), null, new AnonymousClass1(context, null), 3);
    }

    @Override // b2.b
    public List<Class<? extends b2.b<?>>> dependencies() {
        return u.f21755a;
    }
}
