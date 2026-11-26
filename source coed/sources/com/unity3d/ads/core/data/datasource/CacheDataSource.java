package com.unity3d.ads.core.data.datasource;

import com.huawei.hms.framework.common.NetworkUtil;
import com.unity3d.ads.core.data.model.CacheResult;
import gc.d;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public interface CacheDataSource {

    public static final class DefaultImpls {
        public static /* synthetic */ Object getFile$default(CacheDataSource cacheDataSource, File file, String str, String str2, Integer num, d dVar, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getFile");
            }
            if ((i10 & 4) != 0) {
                str2 = null;
            }
            String str3 = str2;
            if ((i10 & 8) != 0) {
                num = Integer.valueOf(NetworkUtil.UNAVAILABLE);
            }
            return cacheDataSource.getFile(file, str, str3, num, dVar);
        }
    }

    Object getFile(File file, String str, String str2, Integer num, d<? super CacheResult> dVar);
}
