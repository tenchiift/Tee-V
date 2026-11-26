package com.unity3d.ads.core.data.datasource;

import a1.d;
import android.content.Context;
import cc.r;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class PreservingByteStringPreferenceMigration implements d {
    private final Context context;
    private final GetByteStringData getByteStringData;
    private final String key;
    private final String name;

    public PreservingByteStringPreferenceMigration(Context context, String str, String str2, GetByteStringData getByteStringData) {
        this.context = context;
        this.name = str;
        this.key = str2;
        this.getByteStringData = getByteStringData;
    }

    @Override // a1.d
    public Object cleanUp(gc.d<? super r> dVar) {
        return r.f5602a;
    }

    public Object migrate(ByteStringStoreOuterClass.ByteStringStore byteStringStore, gc.d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) {
        String string;
        return (!byteStringStore.getData().isEmpty() || (string = this.context.getSharedPreferences(this.name, 0).getString(this.key, null)) == null || string.length() == 0) ? byteStringStore : ByteStringStoreOuterClass.ByteStringStore.newBuilder().setData(this.getByteStringData.invoke(string)).build();
    }

    @Override // a1.d
    public /* bridge */ /* synthetic */ Object migrate(Object obj, gc.d dVar) {
        return migrate((ByteStringStoreOuterClass.ByteStringStore) obj, (gc.d<? super ByteStringStoreOuterClass.ByteStringStore>) dVar);
    }

    public Object shouldMigrate(ByteStringStoreOuterClass.ByteStringStore byteStringStore, gc.d<? super Boolean> dVar) {
        return Boolean.valueOf(byteStringStore.getData().isEmpty());
    }

    @Override // a1.d
    public /* bridge */ /* synthetic */ Object shouldMigrate(Object obj, gc.d dVar) {
        return shouldMigrate((ByteStringStoreOuterClass.ByteStringStore) obj, (gc.d<? super Boolean>) dVar);
    }
}
