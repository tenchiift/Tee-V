package com.huawei.openalliance.ad.ppskit;

import com.huawei.openalliance.ad.ppskit.utils.bq;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public class ph extends pc {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17257a = "JsonObjDataConverter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Class<R> f17258b;

    public ph(Class<R> cls) {
        this.f17258b = cls;
    }

    /* JADX WARN: Type inference failed for: r3v2, types: [R, java.lang.Object] */
    @Override // com.huawei.openalliance.ad.ppskit.pc
    public R a(String str) throws JSONException {
        try {
            return bq.a(str, this.f17258b, new Class[0]);
        } catch (JSONException e10) {
            lw.c(f17257a, "convertStringToData json JSONException");
            throw e10;
        }
    }
}
