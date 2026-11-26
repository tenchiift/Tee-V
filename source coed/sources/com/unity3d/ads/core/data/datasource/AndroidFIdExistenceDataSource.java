package com.unity3d.ads.core.data.datasource;

import cc.k;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidFIdExistenceDataSource implements FIdExistenceDataSource {
    private final String className;

    public AndroidFIdExistenceDataSource(String str) {
        this.className = str;
    }

    @Override // com.unity3d.ads.core.data.datasource.FIdExistenceDataSource
    public boolean invoke() {
        Object aVar;
        try {
            aVar = Class.forName(this.className);
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        return !(aVar instanceof k.a);
    }
}
