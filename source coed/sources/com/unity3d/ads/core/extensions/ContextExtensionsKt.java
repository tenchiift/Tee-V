package com.unity3d.ads.core.extensions;

import android.content.Context;
import androidx.appcompat.widget.y;
import com.unity3d.services.UnityAdsConstants;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public final class ContextExtensionsKt {
    public static final File unityAdsDataStoreFile(Context context, String str) {
        return new File(context.getApplicationContext().getFilesDir(), y.e(UnityAdsConstants.Cache.DATASTORE_PATH, str));
    }
}
