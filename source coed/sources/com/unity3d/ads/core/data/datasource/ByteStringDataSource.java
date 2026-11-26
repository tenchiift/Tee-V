package com.unity3d.ads.core.data.datasource;

import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface ByteStringDataSource {
    Object get(d<? super ByteStringStoreOuterClass.ByteStringStore> dVar);

    Object set(ByteString byteString, d<? super r> dVar);
}
