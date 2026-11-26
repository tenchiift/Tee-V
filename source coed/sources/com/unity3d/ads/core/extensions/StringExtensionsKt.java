package com.unity3d.ads.core.extensions;

import java.net.URLConnection;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import vd.h;
import xc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class StringExtensionsKt {
    public static final String getSHA256Hash(String str) throws NoSuchAlgorithmException {
        byte[] bytes = str.getBytes(a.f36811b);
        byte[] bArrCopyOf = Arrays.copyOf(bytes, bytes.length);
        byte[] bArrCopyOf2 = Arrays.copyOf(bArrCopyOf, bArrCopyOf.length);
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(bArrCopyOf2, 0, bArrCopyOf2.length);
        return new h(messageDigest.digest()).q();
    }

    public static final String guessMimeType(String str) {
        return URLConnection.guessContentTypeFromName(str);
    }
}
