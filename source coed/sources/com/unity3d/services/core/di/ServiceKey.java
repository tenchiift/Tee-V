package com.unity3d.services.core.di;

import kotlin.jvm.internal.g;
import kotlin.jvm.internal.l;
import vc.c;

/* JADX INFO: loaded from: classes3.dex */
public final class ServiceKey {
    private final c<?> instanceClass;
    private final String named;

    public ServiceKey(String str, c<?> cVar) {
        this.named = str;
        this.instanceClass = cVar;
    }

    public /* synthetic */ ServiceKey(String str, c cVar, int i10, g gVar) {
        this((i10 & 1) != 0 ? "" : str, cVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ServiceKey copy$default(ServiceKey serviceKey, String str, c cVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = serviceKey.named;
        }
        if ((i10 & 2) != 0) {
            cVar = serviceKey.instanceClass;
        }
        return serviceKey.copy(str, cVar);
    }

    public final String component1() {
        return this.named;
    }

    public final c<?> component2() {
        return this.instanceClass;
    }

    public final ServiceKey copy(String str, c<?> cVar) {
        return new ServiceKey(str, cVar);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ServiceKey)) {
            return false;
        }
        ServiceKey serviceKey = (ServiceKey) obj;
        return l.a(this.named, serviceKey.named) && l.a(this.instanceClass, serviceKey.instanceClass);
    }

    public final c<?> getInstanceClass() {
        return this.instanceClass;
    }

    public final String getNamed() {
        return this.named;
    }

    public int hashCode() {
        return this.instanceClass.hashCode() + (this.named.hashCode() * 31);
    }

    public String toString() {
        return "ServiceKey(named=" + this.named + ", instanceClass=" + this.instanceClass + ')';
    }
}
