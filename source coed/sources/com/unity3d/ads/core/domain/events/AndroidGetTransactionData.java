package com.unity3d.ads.core.domain.events;

import com.unity3d.ads.core.domain.GetByteStringId;
import com.unity3d.ads.core.extensions.TimestampExtensionsKt;
import com.unity3d.ads.core.extensions.TransactionStateExtensionsKt;
import com.unity3d.ads.metadata.InAppPurchaseMetaData;
import com.unity3d.services.store.gpbl.bridges.PurchaseBridge;
import gatewayprotocol.v1.TransactionDataKt;
import gatewayprotocol.v1.TransactionEventRequestOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetTransactionData implements GetTransactionData {
    private final GetByteStringId getByteStringId;

    public AndroidGetTransactionData(GetByteStringId getByteStringId) {
        this.getByteStringId = getByteStringId;
    }

    @Override // com.unity3d.ads.core.domain.events.GetTransactionData
    public TransactionEventRequestOuterClass.TransactionData invoke(PurchaseBridge purchaseBridge, String str) {
        TransactionDataKt.Dsl dsl_create = TransactionDataKt.Dsl.Companion._create(TransactionEventRequestOuterClass.TransactionData.newBuilder());
        dsl_create.setProductId(purchaseBridge.getOriginalJson().get(InAppPurchaseMetaData.KEY_PRODUCT_ID).toString());
        dsl_create.setEventId(this.getByteStringId.invoke());
        dsl_create.setTimestamp(TimestampExtensionsKt.fromMillis(((Long) purchaseBridge.getOriginalJson().get("purchaseTime")).longValue()));
        dsl_create.setTransactionId(purchaseBridge.getOriginalJson().get("orderId").toString());
        dsl_create.setProduct(str);
        dsl_create.setTransaction(purchaseBridge.getOriginalJson().toString());
        dsl_create.setSignature(purchaseBridge.getSignature());
        dsl_create.setTransactionState(TransactionStateExtensionsKt.fromPurchaseState(((Integer) purchaseBridge.getOriginalJson().get("purchaseState")).intValue()));
        return dsl_create._build();
    }
}
