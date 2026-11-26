package com.unity3d.ads.core.domain.billing;

import com.unity3d.services.store.gpbl.BillingResultResponseCode;
import com.unity3d.services.store.gpbl.bridges.BillingResultBridge;
import com.unity3d.services.store.gpbl.bridges.billingclient.BillingClientAdapter;
import com.unity3d.services.store.gpbl.listeners.ProductDetailsListener;
import gc.d;
import zc.i;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonProductDetailsFetcher implements ProductDetailsFetcher {
    private final BillingClientAdapter billingClientAdapter;
    private final String productType;

    public CommonProductDetailsFetcher(BillingClientAdapter billingClientAdapter, String str) {
        this.billingClientAdapter = billingClientAdapter;
        this.productType = str;
    }

    @Override // com.unity3d.ads.core.domain.billing.ProductDetailsFetcher
    public Object fetchProductDetails(String str, d<? super ProductDetailsResult> dVar) {
        final i iVar = new i(1, androidx.appcompat.widget.i.n(dVar));
        iVar.s();
        ProductDetailsListener productDetailsListener = new ProductDetailsListener() { // from class: com.unity3d.ads.core.domain.billing.CommonProductDetailsFetcher$fetchProductDetails$2$listener$1
            @Override // com.unity3d.services.store.gpbl.listeners.ProductDetailsListener
            public final void onProductDetailsResponse(BillingResultBridge billingResultBridge, String str2) {
                if (str2 != null && billingResultBridge.getResponseCode() == BillingResultResponseCode.OK) {
                    iVar.resumeWith(new ProductDetailsResult.Success(str2));
                } else if (billingResultBridge.getResponseCode() == BillingResultResponseCode.OK) {
                    iVar.resumeWith(ProductDetailsResult.NotFound.INSTANCE);
                } else {
                    iVar.resumeWith(new ProductDetailsResult.Failure(billingResultBridge));
                }
            }
        };
        BillingClientAdapter billingClientAdapter = this.billingClientAdapter;
        if (billingClientAdapter != null) {
            billingClientAdapter.queryProductDetailsAsync(str, this.productType, productDetailsListener);
        }
        return iVar.r();
    }
}
