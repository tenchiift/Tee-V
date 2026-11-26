package com.unity3d.ads.core.data.model;

import a1.a;
import a1.n;
import cc.r;
import com.google.protobuf.InvalidProtocolBufferException;
import com.unity3d.ads.datastore.WebviewConfigurationStore;
import gc.d;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes3.dex */
public final class WebViewConfigurationStoreSerializer implements n {
    private final WebviewConfigurationStore.WebViewConfigurationStore defaultValue = WebviewConfigurationStore.WebViewConfigurationStore.getDefaultInstance();

    @Override // a1.n
    public WebviewConfigurationStore.WebViewConfigurationStore getDefaultValue() {
        return this.defaultValue;
    }

    @Override // a1.n
    public Object readFrom(InputStream inputStream, d<? super WebviewConfigurationStore.WebViewConfigurationStore> dVar) throws a {
        try {
            return WebviewConfigurationStore.WebViewConfigurationStore.parseFrom(inputStream);
        } catch (InvalidProtocolBufferException e10) {
            throw new a("Cannot read proto.", e10);
        }
    }

    public Object writeTo(WebviewConfigurationStore.WebViewConfigurationStore webViewConfigurationStore, OutputStream outputStream, d<? super r> dVar) throws IOException {
        webViewConfigurationStore.writeTo(outputStream);
        return r.f5602a;
    }

    @Override // a1.n
    public /* bridge */ /* synthetic */ Object writeTo(Object obj, OutputStream outputStream, d dVar) {
        return writeTo((WebviewConfigurationStore.WebViewConfigurationStore) obj, outputStream, (d<? super r>) dVar);
    }
}
