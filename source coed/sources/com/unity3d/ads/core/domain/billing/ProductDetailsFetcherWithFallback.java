package com.unity3d.ads.core.domain.billing;

import cc.h;
import cc.l;
import gc.d;
import hc.a;
import ic.c;
import ic.e;

/* JADX INFO: loaded from: classes3.dex */
public final class ProductDetailsFetcherWithFallback implements ProductDetailsFetcher {
    private final ProductDetailsFetcher primaryFetcher;
    private final ProductDetailsFetcher secondaryFetcher;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.billing.ProductDetailsFetcherWithFallback$fetchProductDetails$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.billing.ProductDetailsFetcherWithFallback", f = "ProductDetailsFetcherWithFallback.kt", l = {16, 20, 24}, m = "fetchProductDetails")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ProductDetailsFetcherWithFallback.this.fetchProductDetails(null, this);
        }
    }

    public ProductDetailsFetcherWithFallback(ProductDetailsFetcher productDetailsFetcher, ProductDetailsFetcher productDetailsFetcher2) {
        this.primaryFetcher = productDetailsFetcher;
        this.secondaryFetcher = productDetailsFetcher2;
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0094 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x0095 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.domain.billing.ProductDetailsFetcher
    public Object fetchProductDetails(String str, d<? super ProductDetailsResult> dVar) {
        AnonymousClass1 anonymousClass1;
        ProductDetailsFetcherWithFallback productDetailsFetcherWithFallback;
        ProductDetailsResult productDetailsResult;
        ProductDetailsResult productDetailsResult2;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objFetchProductDetails = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        a aVar = a.f23978a;
        if (i11 == 0) {
            l.a(objFetchProductDetails);
            ProductDetailsFetcher productDetailsFetcher = this.primaryFetcher;
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = str;
            anonymousClass1.label = 1;
            objFetchProductDetails = productDetailsFetcher.fetchProductDetails(str, anonymousClass1);
            if (objFetchProductDetails != aVar) {
                productDetailsFetcherWithFallback = this;
            }
            return aVar;
        }
        if (i11 == 1) {
            str = (String) anonymousClass1.L$1;
            productDetailsFetcherWithFallback = (ProductDetailsFetcherWithFallback) anonymousClass1.L$0;
            l.a(objFetchProductDetails);
        } else {
            if (i11 == 2) {
                l.a(objFetchProductDetails);
                return objFetchProductDetails;
            }
            if (i11 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            productDetailsResult = (ProductDetailsResult) anonymousClass1.L$0;
            l.a(objFetchProductDetails);
        }
        productDetailsResult2 = (ProductDetailsResult) objFetchProductDetails;
        if (productDetailsResult2 instanceof ProductDetailsResult.Success) {
            return productDetailsResult2;
        }
        return productDetailsResult;
        ProductDetailsResult productDetailsResult3 = (ProductDetailsResult) objFetchProductDetails;
        if (productDetailsResult3 instanceof ProductDetailsResult.Success) {
            return productDetailsResult3;
        }
        if (productDetailsResult3 instanceof ProductDetailsResult.NotFound) {
            ProductDetailsFetcher productDetailsFetcher2 = productDetailsFetcherWithFallback.secondaryFetcher;
            anonymousClass1.L$0 = null;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 2;
            Object objFetchProductDetails2 = productDetailsFetcher2.fetchProductDetails(str, anonymousClass1);
            if (objFetchProductDetails2 != aVar) {
                return objFetchProductDetails2;
            }
        } else {
            if (!(productDetailsResult3 instanceof ProductDetailsResult.Failure)) {
                throw new h();
            }
            ProductDetailsFetcher productDetailsFetcher3 = productDetailsFetcherWithFallback.secondaryFetcher;
            anonymousClass1.L$0 = productDetailsResult3;
            anonymousClass1.L$1 = null;
            anonymousClass1.label = 3;
            Object objFetchProductDetails3 = productDetailsFetcher3.fetchProductDetails(str, anonymousClass1);
            if (objFetchProductDetails3 != aVar) {
                objFetchProductDetails = objFetchProductDetails3;
                productDetailsResult = productDetailsResult3;
                productDetailsResult2 = (ProductDetailsResult) objFetchProductDetails;
                if (productDetailsResult2 instanceof ProductDetailsResult.Success) {
                    return productDetailsResult2;
                }
                return productDetailsResult;
            }
        }
        return aVar;
    }
}
