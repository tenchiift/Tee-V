package com.unity3d.ads.core.data.repository;

import cd.j0;
import gatewayprotocol.v1.TransactionEventRequestOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public interface TransactionEventRepository {
    void addTransactionEvent(TransactionEventRequestOuterClass.TransactionEventRequest transactionEventRequest);

    j0<TransactionEventRequestOuterClass.TransactionEventRequest> getTransactionEvents();
}
