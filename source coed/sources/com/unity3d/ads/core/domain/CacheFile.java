package com.unity3d.ads.core.domain;

import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.CacheResult;
import gc.d;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes3.dex */
public interface CacheFile {
    Object invoke(String str, AdObject adObject, JSONArray jSONArray, int i10, d<? super CacheResult> dVar);
}
