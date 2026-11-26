package com.huawei.openalliance.ad.ppskit;

import android.text.TextUtils;
import com.huawei.hms.network.base.common.RequestBodyProviders;
import com.huawei.hms.network.httpclient.Callback;
import com.huawei.hms.network.httpclient.HttpClient;
import com.huawei.hms.network.httpclient.Request;
import com.huawei.hms.network.httpclient.Response;
import com.huawei.hms.network.httpclient.ResponseBody;
import com.huawei.hms.network.httpclient.Submit;

/* JADX INFO: loaded from: classes3.dex */
public class mw implements nd {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17010a = "NetworkKitHttpClient";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private HttpClient f17011b;

    public mw(int i10, int i11, int i12) {
        HttpClient.Builder timeout = new HttpClient.Builder().callTimeout(i10).connectTimeout(i11).readTimeout(i12);
        if (mo.a() != null && mo.b() != null) {
            timeout.sslSocketFactory(mo.a(), mo.b());
        }
        this.f17011b = timeout.build();
    }

    private Request a(nf nfVar, String str) {
        nc ncVarB = nfVar.b();
        Request.Builder builderNewRequest = this.f17011b.newRequest();
        builderNewRequest.url(nfVar.a()).method(str);
        if (ncVarB != null) {
            for (String str2 : ncVarB.a()) {
                String strA = ncVarB.a(str2);
                if (!TextUtils.isEmpty(strA)) {
                    builderNewRequest.addHeader(str2, strA);
                }
            }
        }
        if ("POST".equalsIgnoreCase(str)) {
            builderNewRequest.requestBody(RequestBodyProviders.create(nfVar.c()));
        }
        return builderNewRequest.build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ng a(Response response) {
        nc ncVar = new nc();
        if (response.getHeaders() != null) {
            for (String str : response.getHeaders().keySet()) {
                ncVar.a(str, response.getHeaders().get(str).toString());
            }
        }
        return new ng(ncVar, response.getCode(), new nb(response.getBody() == null ? null : ((ResponseBody) response.getBody()).getInputStream()), response.getMessage());
    }

    @Override // com.huawei.openalliance.ad.ppskit.nd
    public ng a(nf nfVar) {
        return a(this.f17011b.newSubmit(a(nfVar, "POST")).execute());
    }

    @Override // com.huawei.openalliance.ad.ppskit.nd
    public void a(nf nfVar, final nd.a aVar) {
        this.f17011b.newSubmit(a(nfVar, "GET")).enqueue(new Callback() { // from class: com.huawei.openalliance.ad.ppskit.mw.1
            public void onFailure(Submit submit, Throwable th2) {
                lw.d(mw.f17010a, "failed:%s", th2.getClass().getSimpleName());
                nd.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a(th2);
                }
            }

            public void onResponse(Submit submit, Response response) {
                nd.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a(mw.this.a(response));
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.nd
    public void a(String str, nd.a aVar) {
        a(new nf(str), aVar);
    }

    @Override // com.huawei.openalliance.ad.ppskit.nd
    public void b(nf nfVar, final nd.a aVar) {
        this.f17011b.newSubmit(a(nfVar, "POST")).enqueue(new Callback() { // from class: com.huawei.openalliance.ad.ppskit.mw.2
            public void onFailure(Submit submit, Throwable th2) {
                lw.d(mw.f17010a, "failed:%s", th2.getClass().getSimpleName());
                nd.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a(th2);
                }
            }

            public void onResponse(Submit submit, Response response) {
                nd.a aVar2 = aVar;
                if (aVar2 != null) {
                    aVar2.a(mw.this.a(response));
                }
            }
        });
    }
}
