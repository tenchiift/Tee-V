package com.unity3d.services.core.domain.task;

import cc.l;
import cc.r;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import gc.d;
import ic.e;
import ic.i;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateComplete$doWork$2$1$1", f = "InitializeStateComplete.kt", l = {}, m = "invokeSuspend")
public final class InitializeStateComplete$doWork$2$1$1 extends i implements p<ByteStringStoreOuterClass.ByteStringStore, d<? super ByteStringStoreOuterClass.ByteStringStore>, Object> {
    /* synthetic */ Object L$0;
    int label;

    public InitializeStateComplete$doWork$2$1$1(d<? super InitializeStateComplete$doWork$2$1$1> dVar) {
        super(2, dVar);
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        InitializeStateComplete$doWork$2$1$1 initializeStateComplete$doWork$2$1$1 = new InitializeStateComplete$doWork$2$1$1(dVar);
        initializeStateComplete$doWork$2$1$1.L$0 = obj;
        return initializeStateComplete$doWork$2$1$1;
    }

    @Override // pc.p
    public final Object invoke(ByteStringStoreOuterClass.ByteStringStore byteStringStore, d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) {
        return ((InitializeStateComplete$doWork$2$1$1) create(byteStringStore, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        l.a(obj);
        return ((ByteStringStoreOuterClass.ByteStringStore) this.L$0).toBuilder().clear().build();
    }
}
