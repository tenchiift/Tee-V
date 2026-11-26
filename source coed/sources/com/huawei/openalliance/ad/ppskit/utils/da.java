package com.huawei.openalliance.ad.ppskit.utils;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes3.dex */
public abstract class da {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18601a = "Sha256Util";

    public static String a(File file) throws Throwable {
        FileInputStream fileInputStream;
        FileInputStream fileInputStream2 = null;
        if (ao.a(file)) {
            try {
                MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
                fileInputStream = new FileInputStream(file);
                try {
                    try {
                        byte[] bArr = new byte[8192];
                        boolean z10 = false;
                        while (true) {
                            int i10 = fileInputStream.read(bArr);
                            if (i10 <= 0) {
                                break;
                            }
                            messageDigest.update(bArr, 0, i10);
                            z10 = true;
                            th = th;
                            fileInputStream2 = fileInputStream;
                            dd.a((Closeable) fileInputStream2);
                            throw th;
                        }
                        String strA = z10 ? ax.a(messageDigest.digest()) : null;
                        dd.a((Closeable) fileInputStream);
                        return strA;
                    } catch (FileNotFoundException | IOException | NoSuchAlgorithmException unused) {
                        lw.c(f18601a, "fail to get file sha256");
                        dd.a((Closeable) fileInputStream);
                        return null;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    fileInputStream2 = fileInputStream;
                }
            } catch (FileNotFoundException unused2) {
                fileInputStream = null;
            } catch (IOException unused3) {
                fileInputStream = null;
            } catch (NoSuchAlgorithmException unused4) {
                fileInputStream = null;
            } catch (Throwable th3) {
                th = th3;
            }
        }
        return null;
    }

    public static String a(String str) {
        if (TextUtils.isEmpty(str)) {
            return "";
        }
        try {
            return ax.a(a(str.getBytes("UTF-8")));
        } catch (UnsupportedEncodingException unused) {
            lw.c(f18601a, "digest UnsupportedEncodingException");
            return "";
        }
    }

    public static byte[] a(byte[] bArr) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(bArr);
        } catch (NoSuchAlgorithmException unused) {
            lw.d(f18601a, "sha256 NoSuchAlgorithmException");
            return new byte[0];
        }
    }
}
