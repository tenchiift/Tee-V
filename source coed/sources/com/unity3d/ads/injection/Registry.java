package com.unity3d.ads.injection;

import cc.e;
import cc.n;
import cd.g0;
import cd.t0;
import dc.v;
import java.util.Collections;
import java.util.Map;
import kotlin.jvm.internal.b0;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class Registry {
    private final g0<Map<EntryKey, e<?>>> _services = t0.a(v.f21756a);

    public static /* synthetic */ EntryKey factory$default(Registry registry, String str, a aVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        registry.add(entryKey, new Factory(aVar));
        return entryKey;
    }

    public static /* synthetic */ Object get$default(Registry registry, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        e<?> eVar = registry.getServices().get(entryKey);
        if (eVar != null) {
            return eVar.getValue();
        }
        throw new IllegalStateException("No entry found for " + entryKey);
    }

    public static /* synthetic */ Object getOrNull$default(Registry registry, String str, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        e<?> eVar = registry.getServices().get(new EntryKey(str, b0.a(Object.class)));
        if (eVar == null) {
            return null;
        }
        return eVar.getValue();
    }

    public static EntryKey single$default(Registry registry, String str, a aVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = "";
        }
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        registry.add(entryKey, new n(aVar));
        return entryKey;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final <T> void add(EntryKey entryKey, e<? extends T> eVar) {
        Object value;
        if (getServices().containsKey(entryKey)) {
            throw new IllegalStateException("Cannot have identical entries.");
        }
        g0<Map<EntryKey, e<?>>> g0Var = this._services;
        do {
            value = g0Var.getValue();
        } while (!g0Var.f(value, dc.b0.i((Map) value, Collections.singletonMap(entryKey, eVar))));
    }

    public final /* synthetic */ <T> EntryKey factory(String str, a<? extends T> aVar) {
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        add(entryKey, new Factory(aVar));
        return entryKey;
    }

    public final /* synthetic */ <T> T get(String str) {
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        e<?> eVar = getServices().get(entryKey);
        if (eVar != null) {
            return (T) eVar.getValue();
        }
        throw new IllegalStateException("No entry found for " + entryKey);
    }

    public final /* synthetic */ <T> T getOrNull(String str) {
        e<?> eVar = getServices().get(new EntryKey(str, b0.a(Object.class)));
        if (eVar == null) {
            return null;
        }
        return (T) eVar.getValue();
    }

    public final Map<EntryKey, e<?>> getServices() {
        return (Map) this._services.getValue();
    }

    public final <T> EntryKey single(String str, a<? extends T> aVar) {
        EntryKey entryKey = new EntryKey(str, b0.a(Object.class));
        add(entryKey, new n(aVar));
        return entryKey;
    }
}
