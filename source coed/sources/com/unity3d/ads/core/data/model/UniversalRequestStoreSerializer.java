package com.unity3d.ads.core.data.model;

import a1.a;
import a1.n;
import cc.r;
import com.google.protobuf.InvalidProtocolBufferException;
import com.unity3d.ads.datastore.UniversalRequestStoreOuterClass;
import gc.d;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public final class UniversalRequestStoreSerializer implements n {
    private final UniversalRequestStoreOuterClass.UniversalRequestStore defaultValue = UniversalRequestStoreOuterClass.UniversalRequestStore.getDefaultInstance();

    @Override // a1.n
    public UniversalRequestStoreOuterClass.UniversalRequestStore getDefaultValue() {
        return this.defaultValue;
    }

    @Override // a1.n
    public Object readFrom(InputStream inputStream, d<? super UniversalRequestStoreOuterClass.UniversalRequestStore> dVar) throws a {
        try {
            return UniversalRequestStoreOuterClass.UniversalRequestStore.parseFrom(inputStream);
        } catch (InvalidProtocolBufferException e10) {
            throw new a("Cannot read proto.", e10);
        } catch (Throwable th2) {
            throw new a("Error while reading proto file.", th2);
        }
    }

    public Object writeTo(UniversalRequestStoreOuterClass.UniversalRequestStore universalRequestStore, OutputStream outputStream, d<? super r> dVar) throws IOException {
        universalRequestStore.writeTo(outputStream);
        return r.f5602a;
    }

    @Override // a1.n
    public /* bridge */ /* synthetic */ Object writeTo(Object obj, OutputStream outputStream, d dVar) {
        return writeTo((UniversalRequestStoreOuterClass.UniversalRequestStore) obj, outputStream, (d<? super r>) dVar);
    }
}
