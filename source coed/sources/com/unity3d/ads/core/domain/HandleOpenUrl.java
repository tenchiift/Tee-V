package com.unity3d.ads.core.domain;

import com.unity3d.ads.core.data.model.AdObject;
import gc.d;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface HandleOpenUrl {

    public static final class DefaultImpls {
        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ Object invoke$default(HandleOpenUrl handleOpenUrl, AdObject adObject, String str, String str2, String str3, Map map, boolean z10, d dVar, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: invoke");
            }
            if ((i10 & 8) != 0) {
                str3 = "android.intent.action.VIEW";
            }
            String str4 = str3;
            if ((i10 & 16) != 0) {
                map = null;
            }
            return handleOpenUrl.invoke(adObject, str, str2, str4, map, (i10 & 32) != 0 ? false : z10, dVar);
        }
    }

    Object invoke(AdObject adObject, String str, String str2, String str3, Map<String, ? extends Object> map, boolean z10, d<? super Boolean> dVar);
}
