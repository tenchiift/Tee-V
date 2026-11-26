package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import com.unity3d.ads.core.data.model.CacheResult;
import com.unity3d.ads.core.data.repository.CacheRepository;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.GetCachedAsset$getCachedAsset$result$1", f = "GetCachedAsset.kt", l = {55}, m = "invokeSuspend")
public final class GetCachedAsset$getCachedAsset$result$1 extends i implements p<c0, d<? super CacheResult>, Object> {
    final /* synthetic */ String $fileName;
    int label;
    final /* synthetic */ GetCachedAsset this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GetCachedAsset$getCachedAsset$result$1(GetCachedAsset getCachedAsset, String str, d<? super GetCachedAsset$getCachedAsset$result$1> dVar) {
        super(2, dVar);
        this.this$0 = getCachedAsset;
        this.$fileName = str;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new GetCachedAsset$getCachedAsset$result$1(this.this$0, this.$fileName, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super CacheResult> dVar) {
        return ((GetCachedAsset$getCachedAsset$result$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.label;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return obj;
        }
        l.a(obj);
        CacheRepository cacheRepository = this.this$0.cacheRepository;
        String str = this.$fileName;
        this.label = 1;
        Object objRetrieveFile = cacheRepository.retrieveFile(str, this);
        hc.a aVar = hc.a.f23978a;
        return objRetrieveFile == aVar ? aVar : objRetrieveFile;
    }
}
