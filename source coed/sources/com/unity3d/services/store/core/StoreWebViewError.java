package com.unity3d.services.store.core;

import com.unity3d.scar.adapter.common.i;
import com.unity3d.services.core.webview.WebViewEventCategory;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public final class StoreWebViewError extends i {
    public StoreWebViewError(Enum<?> r10, String str, Object... objArr) {
        super(r10, str, Arrays.copyOf(objArr, objArr.length));
    }

    @Override // com.unity3d.scar.adapter.common.i
    public String getDomain() {
        return WebViewEventCategory.STORE.name();
    }
}
