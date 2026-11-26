package com.unity3d.ads.core.data.datasource;

import a1.a;
import a1.i;
import a1.j;
import android.content.Context;
import b1.b;
import com.unity3d.ads.core.data.model.UniversalRequestStoreSerializer;
import com.unity3d.ads.core.extensions.ContextExtensionsKt;
import com.unity3d.ads.datastore.UniversalRequestStoreOuterClass;
import com.unity3d.services.core.di.ServiceProvider;
import java.io.File;
import kotlin.jvm.internal.m;
import pc.l;
import zc.a2;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class UniversalRequestDataStoreProvider {
    private i<UniversalRequestStoreOuterClass.UniversalRequestStore> cachedDataStore;
    private final Context context;
    private final y dispatcher;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.UniversalRequestDataStoreProvider$createDataStore$1, reason: invalid class name */
    public static final class AnonymousClass1 extends m implements l<a, UniversalRequestStoreOuterClass.UniversalRequestStore> {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        @Override // pc.l
        public final UniversalRequestStoreOuterClass.UniversalRequestStore invoke(a aVar) {
            return new UniversalRequestStoreSerializer().getDefaultValue();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.UniversalRequestDataStoreProvider$createDataStore$2, reason: invalid class name */
    public static final class AnonymousClass2 extends m implements pc.a<File> {
        public AnonymousClass2() {
            super(0);
        }

        @Override // pc.a
        public final File invoke() {
            return ContextExtensionsKt.unityAdsDataStoreFile(UniversalRequestDataStoreProvider.this.getContext(), ServiceProvider.DATA_STORE_UNIVERSAL_REQUEST);
        }
    }

    public UniversalRequestDataStoreProvider(Context context, y yVar) {
        this.context = context;
        this.dispatcher = yVar;
    }

    private final i<UniversalRequestStoreOuterClass.UniversalRequestStore> createDataStore() {
        return j.a(new UniversalRequestStoreSerializer(), new b(AnonymousClass1.INSTANCE), null, d0.a(this.dispatcher.plus(new a2())), new AnonymousClass2(), 4);
    }

    public final Context getContext() {
        return this.context;
    }

    public final y getDispatcher() {
        return this.dispatcher;
    }

    public final i<UniversalRequestStoreOuterClass.UniversalRequestStore> invoke() {
        synchronized (this) {
            i<UniversalRequestStoreOuterClass.UniversalRequestStore> iVar = this.cachedDataStore;
            if (iVar != null) {
                return iVar;
            }
            i<UniversalRequestStoreOuterClass.UniversalRequestStore> iVarCreateDataStore = createDataStore();
            this.cachedDataStore = iVarCreateDataStore;
            return iVarCreateDataStore;
        }
    }
}
