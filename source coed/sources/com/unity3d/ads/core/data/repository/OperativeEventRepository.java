package com.unity3d.ads.core.data.repository;

import cd.f;
import cd.f0;
import cd.j0;
import cd.k0;
import cd.m0;
import gatewayprotocol.v1.OperativeEventRequestOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class OperativeEventRepository {
    private final f0<OperativeEventRequestOuterClass.OperativeEventRequest> _operativeEvents;
    private final j0<OperativeEventRequestOuterClass.OperativeEventRequest> operativeEvents;

    public OperativeEventRepository() {
        k0 k0VarA = m0.a(10, 10, bd.a.f4602b);
        this._operativeEvents = k0VarA;
        this.operativeEvents = f.c(k0VarA);
    }

    public final void addOperativeEvent(OperativeEventRequestOuterClass.OperativeEventRequest operativeEventRequest) {
        this._operativeEvents.c(operativeEventRequest);
    }

    public final j0<OperativeEventRequestOuterClass.OperativeEventRequest> getOperativeEvents() {
        return this.operativeEvents;
    }
}
