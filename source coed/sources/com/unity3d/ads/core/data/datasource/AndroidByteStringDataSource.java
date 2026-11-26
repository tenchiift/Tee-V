package com.unity3d.ads.core.data.datasource;

import a1.a;
import a1.i;
import cc.l;
import cc.r;
import cd.f;
import com.google.protobuf.ByteString;
import com.unity3d.ads.datastore.ByteStringStoreKt;
import com.unity3d.ads.datastore.ByteStringStoreOuterClass;
import gc.d;
import ic.e;
import pc.p;
import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidByteStringDataSource implements ByteStringDataSource {
    private final i<ByteStringStoreOuterClass.ByteStringStore> dataStore;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidByteStringDataSource$get$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidByteStringDataSource$get$2", f = "AndroidByteStringDataSource.kt", l = {18}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends ic.i implements q<cd.e<? super ByteStringStoreOuterClass.ByteStringStore>, Throwable, d<? super r>, Object> {
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(3, dVar);
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super ByteStringStoreOuterClass.ByteStringStore> eVar, Throwable th2, d<? super r> dVar) {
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
                ByteStringStoreKt.Dsl dsl_create = ByteStringStoreKt.Dsl.Companion._create(ByteStringStoreOuterClass.ByteStringStore.newBuilder());
                dsl_create.setData(ByteString.EMPTY);
                ByteStringStoreOuterClass.ByteStringStore byteStringStore_build = dsl_create._build();
                this.L$0 = null;
                this.label = 1;
                Object objEmit = eVar.emit(byteStringStore_build, this);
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

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidByteStringDataSource$set$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidByteStringDataSource$set$2", f = "AndroidByteStringDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class C04472 extends ic.i implements p<ByteStringStoreOuterClass.ByteStringStore, d<? super ByteStringStoreOuterClass.ByteStringStore>, Object> {
        final /* synthetic */ ByteString $data;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04472(ByteString byteString, d<? super C04472> dVar) {
            super(2, dVar);
            this.$data = byteString;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            C04472 c04472 = new C04472(this.$data, dVar);
            c04472.L$0 = obj;
            return c04472;
        }

        @Override // pc.p
        public final Object invoke(ByteStringStoreOuterClass.ByteStringStore byteStringStore, d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) {
            return ((C04472) create(byteStringStore, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return ((ByteStringStoreOuterClass.ByteStringStore) this.L$0).toBuilder().setData(this.$data).build();
        }
    }

    public AndroidByteStringDataSource(i<ByteStringStoreOuterClass.ByteStringStore> iVar) {
        this.dataStore = iVar;
    }

    @Override // com.unity3d.ads.core.data.datasource.ByteStringDataSource
    public Object get(d<? super ByteStringStoreOuterClass.ByteStringStore> dVar) {
        return f.k(new cd.l(this.dataStore.getData(), new AnonymousClass2(null)), dVar);
    }

    @Override // com.unity3d.ads.core.data.datasource.ByteStringDataSource
    public Object set(ByteString byteString, d<? super r> dVar) {
        Object objA = this.dataStore.a(new C04472(byteString, null), dVar);
        return objA == hc.a.f23978a ? objA : r.f5602a;
    }
}
