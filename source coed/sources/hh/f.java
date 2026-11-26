package hh;

import android.net.Uri;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.unity3d.services.core.network.model.HttpRequest;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.locks.ReentrantLock;
import java.util.zip.GZIPInputStream;
import kg.g3;
import okhttp3.OkHttpClient;
import okhttp3.Response;
import okhttp3.ResponseBody;

/* JADX INFO: loaded from: classes4.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f24046a;

    public f(String str) {
        this.f24046a = str;
    }

    public static int a(BufferedInputStream bufferedInputStream) throws IOException {
        bufferedInputStream.mark(512);
        byte[] bArr = new byte[512];
        bufferedInputStream.read(bArr);
        bufferedInputStream.reset();
        try {
            GZIPInputStream gZIPInputStream = new GZIPInputStream(new ByteArrayInputStream(bArr));
            try {
                gZIPInputStream.close();
                gZIPInputStream.close();
                return 1;
            } catch (Throwable th2) {
                try {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(gZIPInputStream, th2);
                        throw th3;
                    }
                } catch (IOException unused) {
                    return 0;
                }
            }
        } catch (IOException unused2) {
            qe.c0 c0Var = new qe.c0(new ByteArrayInputStream(bArr));
            try {
                c0Var.close();
                c0Var.close();
                return 2;
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    jd.a.c(c0Var, th4);
                    throw th5;
                }
            }
        }
    }

    public final int b(g0 g0Var, o oVar, z zVar, j jVar) {
        int iIntValue;
        InputStream inputStreamByteStream;
        long j;
        a.C0243a c0243aA;
        CopyOnWriteArrayList<String> copyOnWriteArrayList = oVar.f24108i;
        ah.b0 b0Var = new ah.b0(this, g0Var);
        String str = this.f24046a;
        String strI0 = xc.n.i0(str, "://");
        int iHashCode = strI0.hashCode();
        if (iHashCode != 101730) {
            if (iHashCode != 3143036) {
                if (iHashCode == 951530617 && strI0.equals("content")) {
                    try {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        InputStream inputStreamOpenInputStream = studio.scillarium.ottnavigator.b.a.a().getApplicationContext().getContentResolver().openInputStream(Uri.parse(str));
                        if (inputStreamOpenInputStream == null) {
                            return 1;
                        }
                        try {
                            int iIntValue2 = ((Number) b0Var.invoke(inputStreamOpenInputStream)).intValue();
                            inputStreamOpenInputStream.close();
                            return iIntValue2;
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(inputStreamOpenInputStream, th2);
                                throw th3;
                            }
                        }
                    } catch (Exception e10) {
                        Log.e("epg", "Error reading content URI: " + str, e10);
                        return 1;
                    }
                }
            } else if (strI0.equals("file")) {
                try {
                    FileInputStream fileInputStream = new FileInputStream(new File(xc.n.d0(str, et.f14873c)));
                    try {
                        int iIntValue3 = ((Number) b0Var.invoke(fileInputStream)).intValue();
                        fileInputStream.close();
                        return iIntValue3;
                    } catch (Throwable th4) {
                        try {
                            throw th4;
                        } catch (Throwable th5) {
                            jd.a.c(fileInputStream, th4);
                            throw th5;
                        }
                    }
                } catch (Exception e11) {
                    Log.e("epg", "Error reading file URI: " + str, e11);
                    return 1;
                }
            }
        } else if (strI0.equals("ftp")) {
            InputStream inputStream = new URL(str).openConnection().getInputStream();
            try {
                int iIntValue4 = ((Number) b0Var.invoke(inputStream)).intValue();
                jd.a.c(inputStream, null);
                return iIntValue4;
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    jd.a.c(inputStream, th6);
                    throw th7;
                }
            }
        }
        if (g3.O0.l(true) && (strI0.equals("http") || strI0.equals(HttpRequest.DEFAULT_SCHEME))) {
            String str2 = zVar.f24156h;
            if (str2.length() > 0) {
                cc.n nVar = a.f24020a;
                File file = new File(a.a(), a9.a.d(str2, ".data"));
                File file2 = new File(a.a(), a9.a.d(str2, ".meta"));
                if (file.exists() && file2.exists()) {
                    ReentrantLock reentrantLockA = a.f24021b.a(str2);
                    reentrantLockA.lock();
                    try {
                        if (file.length() <= 0) {
                            cc.n nVar2 = ag.g0.f588c;
                            file.delete();
                            file2.delete();
                        } else {
                            try {
                                c0243aA = a.C0243a.C0244a.a(nc.d.y(file2));
                            } catch (Exception unused) {
                                cc.n nVar3 = ag.g0.f588c;
                                c0243aA = null;
                            }
                            if (c0243aA != null) {
                                cc.n nVar4 = a.f24020a;
                                j = 0;
                                if (a.b(str, c0243aA, file.length())) {
                                    cc.n nVar5 = ag.g0.f588c;
                                    file = null;
                                } else {
                                    cc.n nVar6 = ag.g0.f588c;
                                    file.setLastModified(System.currentTimeMillis() + ag.g0.f586a);
                                    file2.setLastModified(System.currentTimeMillis() + ag.g0.f586a);
                                }
                            }
                            reentrantLockA.unlock();
                        }
                        file = null;
                        j = 0;
                        reentrantLockA.unlock();
                    } catch (Throwable th8) {
                        reentrantLockA.unlock();
                        throw th8;
                    }
                } else {
                    j = 0;
                    file = null;
                }
                if (file == null) {
                    cc.n nVar7 = a.f24020a;
                    file = new File(a.a(), a9.a.d(str2, ".data"));
                    File file3 = new File(a.a(), a9.a.d(str2, ".meta"));
                    File file4 = new File(a.a(), a9.a.d(str2, ".tmp"));
                    File file5 = new File(a.a(), a9.a.d(str2, ".mtmp"));
                    ReentrantLock reentrantLockA2 = a.f24021b.a(str2);
                    reentrantLockA2.lock();
                    try {
                        if (file.exists() && file3.exists() && file.length() > j) {
                            cc.n nVar8 = ag.g0.f588c;
                        } else {
                            cc.n nVar9 = ag.g0.f588c;
                            try {
                                Response responseExecute = ((OkHttpClient) bg.f.j.getValue()).newCall(bg.f.m(str, null, null, 6)).execute();
                                try {
                                    if (responseExecute.isSuccessful()) {
                                        String strHeader$default = Response.header$default(responseExecute, "ETag", null, 2, null);
                                        String strHeader$default2 = Response.header$default(responseExecute, "Last-Modified", null, 2, null);
                                        String strHeader$default3 = Response.header$default(responseExecute, com.huawei.openalliance.ad.ppskit.net.http.c.f17098h, null, 2, null);
                                        Long lO = strHeader$default3 != null ? xc.k.o(strHeader$default3) : null;
                                        ResponseBody responseBodyBody = responseExecute.body();
                                        if (responseBodyBody != null) {
                                            InputStream inputStreamByteStream2 = responseBodyBody.byteStream();
                                            try {
                                                FileOutputStream fileOutputStream = new FileOutputStream(file4);
                                                try {
                                                    androidx.lifecycle.s.g(inputStreamByteStream2, fileOutputStream);
                                                    fileOutputStream.close();
                                                    inputStreamByteStream2.close();
                                                    if (file4.length() <= j) {
                                                        file4.delete();
                                                    } else {
                                                        a.C0243a c0243a = new a.C0243a(strHeader$default, strHeader$default2, Long.valueOf(lO != null ? lO.longValue() : file4.length()), System.currentTimeMillis() + ag.g0.f586a);
                                                        nc.d.C(file5, c0243a.a());
                                                        if (file.exists()) {
                                                            file.delete();
                                                        }
                                                        if (file4.renameTo(file)) {
                                                            if (file3.exists()) {
                                                                file3.delete();
                                                            }
                                                            if (!file5.renameTo(file3)) {
                                                                nc.d.C(file3, c0243a.a());
                                                                file5.delete();
                                                            }
                                                        } else {
                                                            file4.delete();
                                                            file5.delete();
                                                        }
                                                    }
                                                } catch (Throwable th9) {
                                                    try {
                                                        throw th9;
                                                    } catch (Throwable th10) {
                                                        jd.a.c(fileOutputStream, th9);
                                                        throw th10;
                                                    }
                                                }
                                            } catch (Throwable th11) {
                                                try {
                                                    throw th11;
                                                } catch (Throwable th12) {
                                                    jd.a.c(inputStreamByteStream2, th11);
                                                    throw th12;
                                                }
                                            }
                                        }
                                        file = null;
                                    } else {
                                        file = null;
                                    }
                                    responseExecute.close();
                                } catch (Throwable th13) {
                                    try {
                                        throw th13;
                                    } catch (Throwable th14) {
                                        jd.a.c(responseExecute, th13);
                                        throw th14;
                                    }
                                }
                            } catch (IOException unused2) {
                                file4.delete();
                                file5.delete();
                                file = null;
                            }
                        }
                        reentrantLockA2.unlock();
                    } catch (Throwable th15) {
                        reentrantLockA2.unlock();
                        throw th15;
                    }
                }
                if (file != null) {
                    try {
                        FileInputStream fileInputStream2 = new FileInputStream(file);
                        try {
                            int iIntValue5 = ((Number) b0Var.invoke(fileInputStream2)).intValue();
                            fileInputStream2.close();
                            return iIntValue5;
                        } catch (Throwable th16) {
                            try {
                                throw th16;
                            } catch (Throwable th17) {
                                jd.a.c(fileInputStream2, th16);
                                throw th17;
                            }
                        }
                    } catch (Exception e12) {
                        ag.g0.b(e12, null);
                    }
                }
            }
        }
        bg.f fVar = bg.f.f4679a;
        Response responseExecute2 = ((OkHttpClient) bg.f.j.getValue()).newCall(bg.f.m(str, null, null, 6)).execute();
        try {
            if (responseExecute2.isSuccessful()) {
                ResponseBody responseBodyBody2 = responseExecute2.body();
                if (responseBodyBody2 == null || (inputStreamByteStream = responseBodyBody2.byteStream()) == null) {
                    iIntValue = 1;
                } else {
                    try {
                        iIntValue = ((Number) b0Var.invoke(inputStreamByteStream)).intValue();
                        inputStreamByteStream.close();
                    } catch (Throwable th18) {
                        try {
                            throw th18;
                        } catch (Throwable th19) {
                            jd.a.c(inputStreamByteStream, th18);
                            throw th19;
                        }
                    }
                }
            } else if (responseExecute2.code() == 404 && zVar.f24153e) {
                copyOnWriteArrayList.add(zVar.a() + ": " + responseExecute2.code() + ": " + responseExecute2.message());
                if (jVar != null) {
                    jVar.invoke();
                }
                iIntValue = 0;
            } else {
                copyOnWriteArrayList.add(zVar.a() + ": " + responseExecute2.code() + ": " + responseExecute2.message());
                iIntValue = 1;
            }
            responseExecute2.close();
            return iIntValue;
        } catch (Throwable th20) {
            try {
                throw th20;
            } catch (Throwable th21) {
                jd.a.c(responseExecute2, th20);
                throw th21;
            }
        }
    }
}
