package com.google.android.exoplayer2.source.rtsp;

import android.net.Uri;
import android.util.Base64;
import c5.c1;
import d7.j0;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9849a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9850b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9851c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f9852d;

    public c(String str, int i10, String str2, String str3) {
        this.f9849a = i10;
        this.f9850b = str;
        this.f9851c = str2;
        this.f9852d = str3;
    }

    public final String a(h.a aVar, Uri uri, int i10) throws c1 {
        String str = this.f9852d;
        String str2 = this.f9850b;
        String str3 = this.f9851c;
        int i11 = this.f9849a;
        if (i11 == 1) {
            return Base64.encodeToString((aVar.f9934a + ":" + aVar.f9935b).getBytes(g.f9909g), 0);
        }
        if (i11 != 2) {
            throw new c1(null, new UnsupportedOperationException(), false, 4);
        }
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            String strD = h.d(i10);
            String str4 = aVar.f9934a + ":" + str2 + ":" + aVar.f9935b;
            Charset charset = g.f9909g;
            String strO = j0.O(messageDigest.digest((j0.O(messageDigest.digest(str4.getBytes(charset))) + ":" + str3 + ":" + j0.O(messageDigest.digest((strD + ":" + uri).getBytes(charset)))).getBytes(charset)));
            return str.isEmpty() ? String.format(Locale.US, "Digest username=\"%s\", realm=\"%s\", nonce=\"%s\", uri=\"%s\", response=\"%s\"", aVar.f9934a, str2, str3, uri, strO) : String.format(Locale.US, "Digest username=\"%s\", realm=\"%s\", nonce=\"%s\", uri=\"%s\", response=\"%s\", opaque=\"%s\"", aVar.f9934a, str2, str3, uri, strO, str);
        } catch (NoSuchAlgorithmException e10) {
            throw new c1(null, e10, false, 4);
        }
    }
}
