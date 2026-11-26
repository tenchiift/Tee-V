package com.ctc.wstx.io;

import j$.util.function.IntConsumer$CC;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements IntConsumer {
    @Override // java.util.function.IntConsumer
    public final void accept(int i10) {
        WstxInputData.lambda$static$1(i10);
    }

    public /* synthetic */ IntConsumer andThen(IntConsumer intConsumer) {
        return IntConsumer$CC.$default$andThen(this, intConsumer);
    }
}
