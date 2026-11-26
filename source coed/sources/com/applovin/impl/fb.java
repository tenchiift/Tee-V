package com.applovin.impl;

import com.applovin.sdk.AppLovinSdkUtils;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class fb implements Executor {
    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        AppLovinSdkUtils.runOnUiThread(runnable);
    }
}
