package com.unity3d.ads.core.data.model;

import a1.a;
import a1.n;
import cc.r;
import com.google.protobuf.InvalidProtocolBufferException;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import gc.d;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public final class ByteStringSerializer implements n {
    private final ByteStringStoreOuterClass.ByteStringStore defaultValue = ByteStringStoreOuterClass.ByteStringStore.getDefaultInstance();

    @Override // a1.n
    public ByteStringStoreOuterClass.ByteStringStore getDefaultValue() {
        return this.defaultValue;
    }

    @Override // a1.n
    public Object readFrom(InputStream inputStream, d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) throws a {
        try {
            return ByteStringStoreOuterClass.ByteStringStore.parseFrom(inputStream);
        } catch (InvalidProtocolBufferException e10) {
            throw new a("Cannot read proto.", e10);
        }
    }

    public Object writeTo(ByteStringStoreOuterClass.ByteStringStore byteStringStore, OutputStream outputStream, d<? super r> dVar) throws IOException {
        byteStringStore.writeTo(outputStream);
        return r.f5602a;
    }

    @Override // a1.n
    public /* bridge */ /* synthetic */ Object writeTo(Object obj, OutputStream outputStream, d dVar) {
        return writeTo((ByteStringStoreOuterClass.ByteStringStore) obj, outputStream, (d<? super r>) dVar);
    }
}
