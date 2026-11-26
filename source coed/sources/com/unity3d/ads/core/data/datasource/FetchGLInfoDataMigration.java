package com.unity3d.ads.core.data.datasource;

import a1.d;
import cc.r;
import com.google.protobuf.ByteString;
import com.unity3d.ads.core.domain.GetOpenGLRendererInfo;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class FetchGLInfoDataMigration implements d {
    private final GetOpenGLRendererInfo getOpenGLRendererInfo;

    public FetchGLInfoDataMigration(GetOpenGLRendererInfo getOpenGLRendererInfo) {
        this.getOpenGLRendererInfo = getOpenGLRendererInfo;
    }

    private final ByteString gatherOpenGLRendererInfo() {
        return this.getOpenGLRendererInfo.invoke();
    }

    @Override // a1.d
    public Object cleanUp(gc.d<? super r> dVar) {
        return r.f5602a;
    }

    public Object migrate(ByteStringStoreOuterClass.ByteStringStore byteStringStore, gc.d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) {
        ByteString byteStringGatherOpenGLRendererInfo;
        try {
            byteStringGatherOpenGLRendererInfo = gatherOpenGLRendererInfo();
        } catch (Exception unused) {
            byteStringGatherOpenGLRendererInfo = ByteString.EMPTY;
        }
        return ByteStringStoreOuterClass.ByteStringStore.newBuilder().setData(byteStringGatherOpenGLRendererInfo).build();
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
