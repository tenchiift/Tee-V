package com.unity3d.ads.core.domain;

import android.net.Uri;
import android.webkit.WebResourceResponse;
import androidx.lifecycle.s;
import cc.h;
import cc.l;
import cc.r;
import com.unity3d.ads.core.extensions.JSONArrayExtensionsKt;
import com.unity3d.services.core.network.core.HttpClient;
import com.unity3d.services.core.network.model.HttpRequest;
import com.unity3d.services.core.network.model.HttpResponse;
import com.unity3d.services.core.network.model.RequestType;
import dc.k;
import dc.v;
import gc.d;
import ic.e;
import ic.i;
import java.io.InputStream;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import pc.p;
import zc.c0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidExecuteAdViewerRequest implements ExecuteAdViewerRequest {
    private final GetCachedAsset getCachedAsset;
    private final HttpClientProvider httpClientProvider;
    private final y ioDispatcher;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[RequestType.values().length];
            try {
                iArr[RequestType.GET.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[RequestType.HEAD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[RequestType.POST.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidExecuteAdViewerRequest$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidExecuteAdViewerRequest$invoke$2", f = "AndroidExecuteAdViewerRequest.kt", l = {28, 29}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super HttpResponse>, Object> {
        final /* synthetic */ Object[] $parameters;
        final /* synthetic */ RequestType $type;
        int label;
        final /* synthetic */ AndroidExecuteAdViewerRequest this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(Object[] objArr, AndroidExecuteAdViewerRequest androidExecuteAdViewerRequest, RequestType requestType, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$parameters = objArr;
            this.this$0 = androidExecuteAdViewerRequest;
            this.$type = requestType;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass2(this.$parameters, this.this$0, this.$type, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super HttpResponse> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            Object aVar;
            Object objInvoke;
            WebResourceResponse webResourceResponseInvoke$default;
            InputStream data;
            int i10 = this.label;
            hc.a aVar2 = hc.a.f23978a;
            if (i10 == 0) {
                l.a(obj);
                Object objX = k.x(1, this.$parameters);
                byte[] bArrN = null;
                String str = objX instanceof String ? (String) objX : null;
                if (str == null) {
                    str = "";
                }
                if (str.length() <= 0) {
                    throw new IllegalArgumentException("Failed requirement.");
                }
                try {
                    aVar = Uri.parse(str);
                } catch (Throwable th2) {
                    aVar = new cc.k.a(th2);
                }
                if (aVar instanceof cc.k.a) {
                    aVar = null;
                }
                Uri uri = (Uri) aVar;
                if (uri != null) {
                    if (this.$type != RequestType.GET) {
                        uri = null;
                    }
                    if (uri != null && (webResourceResponseInvoke$default = GetCachedAsset.invoke$default(this.this$0.getCachedAsset, uri, null, 2, null)) != null && (data = webResourceResponseInvoke$default.getData()) != null) {
                        bArrN = s.n(data);
                    }
                }
                byte[] bArr = bArrN;
                if (bArr != null) {
                    return new HttpResponse(bArr, 0, null, null, null, null, 0L, 126, null);
                }
                HttpClientProvider httpClientProvider = this.this$0.httpClientProvider;
                this.label = 1;
                objInvoke = httpClientProvider.invoke(this);
                if (objInvoke != aVar2) {
                }
            }
            if (i10 != 1) {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            objInvoke = obj;
            HttpRequest httpRequestCreateRequest = this.this$0.createRequest(this.$type, this.$parameters);
            this.label = 2;
            Object objExecute$default = HttpClient.DefaultImpls.execute$default((HttpClient) objInvoke, httpRequestCreateRequest, false, this, 2, null);
            return objExecute$default == aVar2 ? aVar2 : objExecute$default;
        }
    }

    public AndroidExecuteAdViewerRequest(y yVar, HttpClientProvider httpClientProvider, GetCachedAsset getCachedAsset) {
        this.ioDispatcher = yVar;
        this.httpClientProvider = httpClientProvider;
        this.getCachedAsset = getCachedAsset;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HttpRequest createRequest(RequestType requestType, Object[] objArr) {
        Map<String, List<String>> headersMap;
        Map<String, List<String>> headersMap2;
        String str = (String) k.x(1, objArr);
        if (str == null || str.length() == 0) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        int i10 = WhenMappings.$EnumSwitchMapping$0[requestType.ordinal()];
        Map<String, List<String>> map = v.f21756a;
        if (i10 == 1 || i10 == 2) {
            JSONArray jSONArray = (JSONArray) k.x(2, objArr);
            Integer num = (Integer) k.x(3, objArr);
            Integer num2 = (Integer) k.x(4, objArr);
            if (jSONArray == null || (headersMap = JSONArrayExtensionsKt.getHeadersMap(jSONArray)) == null) {
                headersMap = map;
            }
            return new HttpRequest(str, null, requestType, null, headersMap, null, null, null, null, num != null ? num.intValue() : 30000, num2 != null ? num2.intValue() : 30000, 0, 0, false, null, null, 0, 129514, null);
        }
        if (i10 != 3) {
            throw new h();
        }
        String str2 = (String) k.x(2, objArr);
        JSONArray jSONArray2 = (JSONArray) k.x(3, objArr);
        Integer num3 = (Integer) k.x(4, objArr);
        Integer num4 = (Integer) k.x(5, objArr);
        if (jSONArray2 != null && (headersMap2 = JSONArrayExtensionsKt.getHeadersMap(jSONArray2)) != null) {
            map = headersMap2;
        }
        return new HttpRequest(str, null, requestType, str2, map, null, null, null, null, num3 != null ? num3.intValue() : 30000, num4 != null ? num4.intValue() : 30000, 0, 0, false, null, null, 0, 129506, null);
    }

    @Override // com.unity3d.ads.core.domain.ExecuteAdViewerRequest
    public Object invoke(RequestType requestType, Object[] objArr, d<? super HttpResponse> dVar) {
        return f.d(this.ioDispatcher, new AnonymousClass2(objArr, this, requestType, null), dVar);
    }
}
