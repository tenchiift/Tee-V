package com.unity3d.ads.core.data.datasource;

import a1.a;
import a1.i;
import cc.l;
import cc.r;
import cd.f;
import com.unity3d.ads.datastore.WebviewConfigurationStore;
import gc.d;
import ic.e;
import pc.p;
import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class WebviewConfigurationDataSource {
    private final i<WebviewConfigurationStore.WebViewConfigurationStore> webviewConfigurationStore;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.WebviewConfigurationDataSource$get$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.WebviewConfigurationDataSource$get$2", f = "WebviewConfigurationDataSource.kt", l = {15}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends ic.i implements q<cd.e<? super WebviewConfigurationStore.WebViewConfigurationStore>, Throwable, d<? super r>, Object> {
        private /* synthetic */ Object L$0;
        /* synthetic */ Object L$1;
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(3, dVar);
        }

        @Override // pc.q
        public final Object invoke(cd.e<? super WebviewConfigurationStore.WebViewConfigurationStore> eVar, Throwable th2, d<? super r> dVar) {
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
                WebviewConfigurationStore.WebViewConfigurationStore defaultInstance = WebviewConfigurationStore.WebViewConfigurationStore.getDefaultInstance();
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

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.WebviewConfigurationDataSource$set$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.datasource.WebviewConfigurationDataSource$set$2", f = "WebviewConfigurationDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class C04512 extends ic.i implements p<WebviewConfigurationStore.WebViewConfigurationStore, d<? super WebviewConfigurationStore.WebViewConfigurationStore>, Object> {
        final /* synthetic */ WebviewConfigurationStore.WebViewConfigurationStore $data;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04512(WebviewConfigurationStore.WebViewConfigurationStore webViewConfigurationStore, d<? super C04512> dVar) {
            super(2, dVar);
            this.$data = webViewConfigurationStore;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C04512(this.$data, dVar);
        }

        @Override // pc.p
        public final Object invoke(WebviewConfigurationStore.WebViewConfigurationStore webViewConfigurationStore, d<? super WebviewConfigurationStore.WebViewConfigurationStore> dVar) {
            return ((C04512) create(webViewConfigurationStore, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            return this.$data;
        }
    }

    public WebviewConfigurationDataSource(i<WebviewConfigurationStore.WebViewConfigurationStore> iVar) {
        this.webviewConfigurationStore = iVar;
    }

    public final Object get(d<? super WebviewConfigurationStore.WebViewConfigurationStore> dVar) {
        return f.k(new cd.l(this.webviewConfigurationStore.getData(), new AnonymousClass2(null)), dVar);
    }

    public final Object set(WebviewConfigurationStore.WebViewConfigurationStore webViewConfigurationStore, d<? super r> dVar) {
        Object objA = this.webviewConfigurationStore.a(new C04512(webViewConfigurationStore, null), dVar);
        return objA == hc.a.f23978a ? objA : r.f5602a;
    }
}
