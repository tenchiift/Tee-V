package com.google.android.gms.internal.cast;

import com.unity3d.services.core.fid.Constants;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class a7 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final y6 f10902b = new y6();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z6 f10903a;

    public a7() {
        h7 h7Var;
        try {
            h7Var = (h7) Class.forName("com.google.protobuf.DescriptorMessageInfoFactory").getDeclaredMethod(Constants.GET_INSTANCE, null).invoke(null, null);
        } catch (Exception unused) {
            h7Var = f10902b;
        }
        z6 z6Var = new z6(f6.f10995a, h7Var);
        Charset charset = p6.f11107a;
        this.f10903a = z6Var;
    }
}
