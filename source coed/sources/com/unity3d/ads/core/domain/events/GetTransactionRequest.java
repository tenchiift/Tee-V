package com.unity3d.ads.core.domain.events;

import gatewayprotocol.v1.TransactionEventRequestOuterClass;
import gc.d;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface GetTransactionRequest {
    Object invoke(List<TransactionEventRequestOuterClass.TransactionData> list, String str, TransactionEventRequestOuterClass.TransactionOrigin transactionOrigin, d<? super TransactionEventRequestOuterClass.TransactionEventRequest> dVar);
}
