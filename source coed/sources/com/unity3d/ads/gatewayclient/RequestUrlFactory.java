package com.unity3d.ads.gatewayclient;

import com.unity3d.ads.core.data.model.OperationType;

/* JADX INFO: loaded from: classes3.dex */
public interface RequestUrlFactory {

    public static final class DefaultImpls {
        public static /* synthetic */ String getRequestUrl$default(RequestUrlFactory requestUrlFactory, OperationType operationType, String str, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getRequestUrl");
            }
            if ((i10 & 2) != 0) {
                str = null;
            }
            return requestUrlFactory.getRequestUrl(operationType, str);
        }
    }

    String getRequestUrl(OperationType operationType, String str);
}
