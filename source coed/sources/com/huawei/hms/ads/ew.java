package com.huawei.hms.ads;

import android.text.TextUtils;
import android.util.Log;
import java.io.BufferedOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;

/* JADX INFO: loaded from: classes3.dex */
public final class ew extends ev {
    private static final long I = 4194304;
    private static final String V = "FileLogNode";
    private File Z;

    private ew() {
    }

    public static fc Code() {
        return new fa(new ew());
    }

    private static void Code(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
                Log.w(V, "Exception when closing the closeable.");
            }
        }
    }

    private void Code(String str) throws Throwable {
        if (str == null || this.Z == null) {
            return;
        }
        String str2 = str + '\n';
        if (V(str2)) {
            I(str2);
        }
    }

    private void I(String str) throws Throwable {
        FileOutputStream fileOutputStream;
        BufferedOutputStream bufferedOutputStream;
        OutputStreamWriter outputStreamWriter = null;
        try {
            try {
                fileOutputStream = new FileOutputStream(this.Z, true);
                try {
                    bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                    try {
                        OutputStreamWriter outputStreamWriter2 = new OutputStreamWriter(bufferedOutputStream, "UTF-8");
                        try {
                            outputStreamWriter2.write(str);
                            outputStreamWriter2.flush();
                            Code(outputStreamWriter2);
                            Code(bufferedOutputStream);
                            Code(fileOutputStream);
                        } catch (FileNotFoundException unused) {
                            outputStreamWriter = outputStreamWriter2;
                            Log.w(V, "Exception when writing the log file.");
                            Code(outputStreamWriter);
                            Code(bufferedOutputStream);
                            Code(fileOutputStream);
                        } catch (IOException unused2) {
                            outputStreamWriter = outputStreamWriter2;
                            Log.w(V, "Exception when writing the log file.");
                            Code(outputStreamWriter);
                            Code(bufferedOutputStream);
                            Code(fileOutputStream);
                        } catch (Throwable th2) {
                            th = th2;
                            outputStreamWriter = outputStreamWriter2;
                            Code(outputStreamWriter);
                            Code(bufferedOutputStream);
                            Code(fileOutputStream);
                            throw th;
                        }
                    } catch (FileNotFoundException | IOException unused3) {
                    }
                } catch (FileNotFoundException unused4) {
                    bufferedOutputStream = null;
                } catch (IOException unused5) {
                    bufferedOutputStream = null;
                } catch (Throwable th3) {
                    th = th3;
                    bufferedOutputStream = null;
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (FileNotFoundException unused6) {
            fileOutputStream = null;
            bufferedOutputStream = null;
        } catch (IOException unused7) {
            fileOutputStream = null;
            bufferedOutputStream = null;
        } catch (Throwable th5) {
            th = th5;
            fileOutputStream = null;
            bufferedOutputStream = null;
        }
    }

    private boolean V(String str) {
        String str2;
        if (this.Z.length() + ((long) str.length()) > I) {
            File file = new File(this.Z.getPath() + ".bak");
            if (file.exists() ? file.delete() : true) {
                str2 = this.Z.renameTo(file) ? "Cannot rename log file to bak." : "Failed to backup the log file.";
            }
            Log.w(V, str2);
            return false;
        }
        return true;
    }

    @Override // com.huawei.hms.ads.fc
    public fc Code(String str, String str2) {
        String strConcat;
        if (str2 == null || str2.isEmpty()) {
            Log.e(V, "Failed to initialize the file logger, parameter error.");
            return this;
        }
        if (this.Z == null) {
            try {
                if (!TextUtils.isEmpty(str)) {
                    File canonicalFile = new File(str, "Log").getCanonicalFile();
                    if (!canonicalFile.isDirectory()) {
                        if (com.huawei.openalliance.ad.utils.q.Code(canonicalFile)) {
                        }
                    }
                    File file = new File(canonicalFile, str2.concat(".log"));
                    this.Z = file;
                    file.setReadable(true);
                    this.Z.setWritable(true);
                    this.Z.setExecutable(false, false);
                    return this;
                }
            } catch (IOException unused) {
                strConcat = "file path error. ioex";
                Log.e(V, strConcat);
            } catch (Throwable th2) {
                strConcat = "file path error. ".concat(th2.getClass().getSimpleName());
                Log.e(V, strConcat);
            }
        }
        Log.w(V, "the file logger has been created already.");
        return this;
    }

    @Override // com.huawei.hms.ads.fc
    public void Code(fe feVar, int i10, String str) throws Throwable {
        if (feVar == null) {
            return;
        }
        Code(feVar.Code() + feVar.V());
        fc fcVar = this.Code;
        if (fcVar != null) {
            fcVar.Code(feVar, i10, str);
        }
    }
}
