package com.unity3d.ads.core.data.repository;

import cd.f;
import cd.f0;
import cd.j0;
import cd.k0;
import cd.m0;
import gatewayprotocol.v1.TransactionEventRequestOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidTransactionEventRepository implements TransactionEventRepository {
    private final f0<TransactionEventRequestOuterClass.TransactionEventRequest> _transactionEvents;
    private final j0<TransactionEventRequestOuterClass.TransactionEventRequest> transactionEvents;

    public AndroidTransactionEventRepository() {
        k0 k0VarA = m0.a(10, 10, bd.a.f4602b);
        this._transactionEvents = k0VarA;
        this.transactionEvents = f.c(k0VarA);
    }

    @Override // com.unity3d.ads.core.data.repository.TransactionEventRepository
    public void addTransactionEvent(TransactionEventRequestOuterClass.TransactionEventRequest transactionEventRequest) {
        this._transactionEvents.c(transactionEventRequest);
    }

    @Override // com.unity3d.ads.core.data.repository.TransactionEventRepository
    public j0<TransactionEventRequestOuterClass.TransactionEventRequest> getTransactionEvents() {
        return this.transactionEvents;
    }
}
