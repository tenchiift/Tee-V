package com.unity3d.ads.core.domain;

import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonGetFileExtensionFromUrl implements GetFileExtensionFromUrl {
    private final RemoveUrlQuery removeUrlQuery;

    public CommonGetFileExtensionFromUrl(RemoveUrlQuery removeUrlQuery) {
        this.removeUrlQuery = removeUrlQuery;
    }

    public final RemoveUrlQuery getRemoveUrlQuery() {
        return this.removeUrlQuery;
    }

    @Override // com.unity3d.ads.core.domain.GetFileExtensionFromUrl
    public String invoke(String str) {
        String strInvoke = this.removeUrlQuery.invoke(str);
        if (strInvoke == null) {
            return null;
        }
        String strE0 = n.e0('/', strInvoke, strInvoke);
        if (!n.z(strE0, '.')) {
            return null;
        }
        String strE1 = n.e0('.', strE0, strE0);
        if (strE1.length() == 0) {
            return null;
        }
        return strE1;
    }
}
