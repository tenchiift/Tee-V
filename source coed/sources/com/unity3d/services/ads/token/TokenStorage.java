package com.unity3d.services.ads.token;

import cc.r;
import org.json.JSONArray;
import org.json.JSONException;

/* JADX INFO: loaded from: classes3.dex */
public interface TokenStorage {
    void appendTokens(JSONArray jSONArray) throws JSONException;

    void createTokens(JSONArray jSONArray) throws JSONException;

    void deleteTokens();

    r getNativeGeneratedToken();

    String getToken();

    void setInitToken(String str);
}
