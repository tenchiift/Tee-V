package com.unity3d.ads.core.configuration;

import cd.g0;
import cd.t0;

/* JADX INFO: loaded from: classes3.dex */
public final class ForceAlternativeFlow {
    private final g0<Boolean> _forceAlternativeFlow = t0.a(Boolean.FALSE);

    public final boolean getForceAlternativeFlow() {
        return ((Boolean) this._forceAlternativeFlow.getValue()).booleanValue();
    }

    public final void invoke(boolean z10) {
        Object value;
        g0<Boolean> g0Var = this._forceAlternativeFlow;
        do {
            value = g0Var.getValue();
            ((Boolean) value).getClass();
        } while (!g0Var.f(value, Boolean.valueOf(z10)));
    }
}
