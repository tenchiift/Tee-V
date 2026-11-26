package com.unity3d.ads.core.data.datasource;

import a1.a;
import cc.l;
import cc.r;
import cd.f;
import com.google.protobuf.ByteString;
import com.unity3d.ads.datastore.UniversalRequestStoreOuterClass;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class UniversalRequestDataSource {
    private final UniversalRequestDataStoreProvider universalRequestStoreProvider;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$get$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$get$2", f = "UniversalRequestDataSource.kt", l = {15}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements q<cd.e<? super UniversalRequestStoreOuterClass.UniversalRequestStore>, Throwable, d<? super r>, Object> {
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(3, dVar);
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super UniversalRequestStoreOuterClass.UniversalRequestStore> eVar, Throwable th2, d<? super r> dVar) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(dVar);
            anonymousClass2.L$0 = eVar;
            anonymousClass2.L$1 = th2;
            return anonymousClass2.invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws Throwable {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                cd.e eVar = (cd.e) this.L$0;
                Throwable th2 = (Throwable) this.L$1;
                if (!(th2 instanceof a)) {
                    throw th2;
                }
                UniversalRequestStoreOuterClass.UniversalRequestStore defaultInstance = UniversalRequestStoreOuterClass.UniversalRequestStore.getDefaultInstance();
                this.L$0 = null;
                this.label = 1;
                Object objEmit = eVar.emit(defaultInstance, this);
                hc.a aVar = hc.a.f23978a;
                if (objEmit == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$remove$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$remove$2", f = "UniversalRequestDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class C04492 extends i implements p<UniversalRequestStoreOuterClass.UniversalRequestStore, d<? super UniversalRequestStoreOuterClass.UniversalRequestStore>, Object> {
        final /* synthetic */ String $key;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04492(String str, d<? super C04492> dVar) {
            super(2, dVar);
            this.$key = str;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            C04492 c04492 = new C04492(this.$key, dVar);
            c04492.L$0 = obj;
            return c04492;
        }

        @Override // pc.p
        public final Object invoke(UniversalRequestStoreOuterClass.UniversalRequestStore universalRequestStore, d<? super UniversalRequestStoreOuterClass.UniversalRequestStore> dVar) {
            return ((C04492) create(universalRequestStore, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            UniversalRequestStoreOuterClass.UniversalRequestStore.Builder builder = ((UniversalRequestStoreOuterClass.UniversalRequestStore) this.L$0).toBuilder();
            builder.removeUniversalRequestMap(this.$key);
            return builder.build();
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$set$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.datasource.UniversalRequestDataSource$set$2", f = "UniversalRequestDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class C04502 extends i implements p<UniversalRequestStoreOuterClass.UniversalRequestStore, d<? super UniversalRequestStoreOuterClass.UniversalRequestStore>, Object> {
        final /* synthetic */ ByteString $data;
        final /* synthetic */ String $key;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04502(String str, ByteString byteString, d<? super C04502> dVar) {
            super(2, dVar);
            this.$key = str;
            this.$data = byteString;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            C04502 c04502 = new C04502(this.$key, this.$data, dVar);
            c04502.L$0 = obj;
            return c04502;
        }

        @Override // pc.p
        public final Object invoke(UniversalRequestStoreOuterClass.UniversalRequestStore universalRequestStore, d<? super UniversalRequestStoreOuterClass.UniversalRequestStore> dVar) {
            return ((C04502) create(universalRequestStore, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            UniversalRequestStoreOuterClass.UniversalRequestStore.Builder builder = ((UniversalRequestStoreOuterClass.UniversalRequestStore) this.L$0).toBuilder();
            builder.putUniversalRequestMap(this.$key, this.$data);
            return builder.build();
        }
    }

    public UniversalRequestDataSource(UniversalRequestDataStoreProvider universalRequestDataStoreProvider) {
        this.universalRequestStoreProvider = universalRequestDataStoreProvider;
    }

    public final Object get(d<? super UniversalRequestStoreOuterClass.UniversalRequestStore> dVar) {
        return f.k(new cd.l(this.universalRequestStoreProvider.invoke().getData(), new AnonymousClass2(null)), dVar);
    }

    public final Object remove(String str, d<? super r> dVar) {
        Object objA = this.universalRequestStoreProvider.invoke().a(new C04492(str, null), dVar);
        return objA == hc.a.f23978a ? objA : r.f5602a;
    }

    public final Object set(String str, ByteString byteString, d<? super r> dVar) {
        Object objA = this.universalRequestStoreProvider.invoke().a(new C04502(str, byteString, null), dVar);
        return objA == hc.a.f23978a ? objA : r.f5602a;
    }
}
