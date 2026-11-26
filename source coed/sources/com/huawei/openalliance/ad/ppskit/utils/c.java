package com.huawei.openalliance.ad.ppskit.utils;

import java.io.BufferedInputStream;
import java.nio.charset.Charset;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes3.dex */
public final /* synthetic */ class c {
    public static /* synthetic */ ZipInputStream a(BufferedInputStream bufferedInputStream, Charset charset) {
        return new ZipInputStream(bufferedInputStream, charset);
    }
}
