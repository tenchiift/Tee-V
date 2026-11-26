package com.unity3d.ads.core.data.datasource;

import android.content.Context;
import cc.k;
import cc.r;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import kotlin.jvm.internal.a0;
import nc.f;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidUnityBootConfigDataSource implements UnityBootConfigDataSource {
    private final Context context;

    public AndroidUnityBootConfigDataSource(Context context) {
        this.context = context;
    }

    @Override // com.unity3d.ads.core.data.datasource.UnityBootConfigDataSource
    public String getValue(String str) {
        Object aVar;
        try {
            String str2 = str + '=';
            a0 a0Var = new a0();
            InputStream inputStreamOpen = this.context.getAssets().open("bin/Data/boot.config");
            try {
                f.a(new BufferedReader(new InputStreamReader(inputStreamOpen, a.f36811b), 8192), new AndroidUnityBootConfigDataSource$getValue$1$1$1(str2, a0Var));
                r rVar = r.f5602a;
                jd.a.c(inputStreamOpen, null);
                aVar = (String) a0Var.f27018a;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(inputStreamOpen, th2);
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            aVar = new k.a(th4);
        }
        return (String) (aVar instanceof k.a ? null : aVar);
    }
}
