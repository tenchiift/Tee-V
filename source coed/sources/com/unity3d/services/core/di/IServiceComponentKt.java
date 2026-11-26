package com.unity3d.services.core.di;

import cc.e;
import cc.f;
import cc.g;
import kotlin.jvm.internal.b0;
import kotlin.jvm.internal.m;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class IServiceComponentKt {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: com.unity3d.services.core.di.IServiceComponentKt$inject$1, reason: invalid class name */
    public static final class AnonymousClass1<T> extends m implements a<T> {
        final /* synthetic */ String $named;
        final /* synthetic */ IServiceComponent $this_inject;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(IServiceComponent iServiceComponent, String str) {
            super(0);
            this.$this_inject = iServiceComponent;
            this.$named = str;
        }

        @Override // pc.a
        public final T invoke() {
            IServiceComponent iServiceComponent = this.$this_inject;
            return (T) iServiceComponent.getServiceProvider().getRegistry().getService(this.$named, b0.a(Object.class));
        }
    }

    public static final /* synthetic */ <T> T get(IServiceComponent iServiceComponent, String str) {
        return (T) iServiceComponent.getServiceProvider().getRegistry().getService(str, b0.a(Object.class));
    }

    public static /* synthetic */ Object get$default(IServiceComponent iServiceComponent, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        return iServiceComponent.getServiceProvider().getRegistry().getService(str, b0.a(Object.class));
    }

    public static /* synthetic */ e inject$default(IServiceComponent iServiceComponent, String str, g gVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        if ((i10 & 2) != 0) {
            gVar = g.f5586a;
        }
        return f.h(gVar, new AnonymousClass1(iServiceComponent, str));
    }
}
