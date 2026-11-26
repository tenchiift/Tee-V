package com.unity3d.ads.core.domain;

import android.net.Uri;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidRemoveUrlQuery implements RemoveUrlQuery {
    @Override // com.unity3d.ads.core.domain.RemoveUrlQuery
    public String invoke(String str) {
        return Uri.parse(str).buildUpon().clearQuery().build().toString();
    }
}
