package com.huawei.openalliance.ad.inter.data;

import com.huawei.openalliance.ad.utils.as;
import java.io.Serializable;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public interface g extends d, Serializable {

    public static class a {
        public static g Code(String str) throws Throwable {
            Serializable serializableV = as.V(str);
            if (serializableV instanceof AdContentData) {
                return new m((AdContentData) serializableV);
            }
            return null;
        }

        public static String Code(g gVar) {
            if (gVar instanceof m) {
                return as.Code(((m) gVar).Code);
            }
            return null;
        }
    }

    u B();

    k I();

    List<k> Z();

    boolean d_();

    List<FeedbackInfo> f_();

    List<String> l();

    List<String> o();
}
