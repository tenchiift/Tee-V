package mf;

import ag.h0;
import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.view.View;
import android.view.Window;
import dc.u;
import dc.v;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    /* JADX WARN: Code duplicated, block: B:100:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:102:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:105:0x01d5  */
    /* JADX WARN: Code duplicated, block: B:106:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:108:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:109:0x01e7  */
    /* JADX WARN: Code duplicated, block: B:112:0x01fb A[LOOP:2: B:110:0x01f3->B:112:0x01fb, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:116:0x0238  */
    /* JADX WARN: Code duplicated, block: B:156:0x0254 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:96:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:97:0x01b5  */
    public static void a(Context context, qf.b bVar, qf.c cVar, l lVar, g gVar, b bVar2) {
        String string;
        int iH;
        int iH2;
        StringBuilder sb2;
        int iH3;
        int iH4;
        byte[] bytes;
        dc.i iVar;
        File file;
        if (Build.VERSION.SDK_INT < 30) {
            return;
        }
        String str = null;
        try {
            List<ApplicationExitInfo> historicalProcessExitReasons = ((ActivityManager) context.getSystemService("activity")).getHistoricalProcessExitReasons(null, 0, 0);
            String strA = jf.a.a();
            Iterator<ApplicationExitInfo> it = historicalProcessExitReasons.iterator();
            while (it.hasNext()) {
                ApplicationExitInfo next = it.next();
                if (next.getReason() == 6) {
                    if (kotlin.jvm.internal.l.a(next.getProcessName(), strA)) {
                        bVar.b();
                        if (next.getTimestamp() < bVar.f31787g) {
                            next.getTimestamp();
                        } else {
                            try {
                                InputStream traceInputStream = next.getTraceInputStream();
                                if (traceInputStream != null) {
                                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(traceInputStream, xc.a.f36811b), 8192);
                                    try {
                                        string = nc.f.c(bufferedReader);
                                        bufferedReader.close();
                                    } catch (Throwable th2) {
                                        try {
                                            throw th2;
                                        } catch (Throwable th3) {
                                            jd.a.c(bufferedReader, th2);
                                            throw th3;
                                        }
                                    }
                                } else {
                                    string = str;
                                }
                            } catch (Exception unused) {
                                string = str;
                            }
                            if (string == null || string.length() == 0) {
                                strA = strA;
                                it = it;
                                next.getDescription();
                                tf.c cVar2 = tf.c.f34435a;
                                strA = strA;
                                it = it;
                                str = null;
                            } else {
                                next.getTimestamp();
                                bVar.b();
                                ze.h hVar = bVar.f31788h;
                                if (hVar == null) {
                                    tf.c cVar3 = tf.c.f34435a;
                                } else {
                                    long timestamp = next.getTimestamp();
                                    Context context2 = bVar2.f28283a;
                                    String strA2 = jf.a.a();
                                    File fileB = nc.d.B(new File(context2.getCacheDir(), strA2.equals(context2.getPackageName()) ? "tracer" : "tracer-" + Uri.encode(strA2.replace(':', '-'))), "main_snapshots");
                                    boolean zExists = fileB.exists();
                                    List<b.a> listJ = u.f21755a;
                                    if (zExists && fileB.isDirectory()) {
                                        try {
                                            File[] fileArrListFiles = fileB.listFiles();
                                            if (fileArrListFiles == null) {
                                                file = fileB;
                                                strA = strA;
                                                it = it;
                                                throw new IllegalArgumentException("Required value was null.");
                                            }
                                            File[] fileArr = fileArrListFiles;
                                            if (fileArr.length > 1) {
                                                try {
                                                    Arrays.sort(fileArr);
                                                } catch (Throwable unused2) {
                                                    file = fileB;
                                                    strA = strA;
                                                    it = it;
                                                    if (!nc.d.w(file)) {
                                                        tf.c cVar4 = tf.c.f34435a;
                                                    }
                                                }
                                            }
                                            int length = (fileArrListFiles.length / 2) - 1;
                                            if (length >= 0) {
                                                int length2 = fileArrListFiles.length - 1;
                                                if (length >= 0) {
                                                    int i10 = 0;
                                                    while (true) {
                                                        File file2 = fileArrListFiles[i10];
                                                        fileArrListFiles[i10] = fileArrListFiles[length2];
                                                        fileArrListFiles[length2] = file2;
                                                        length2--;
                                                        if (i10 == length) {
                                                            break;
                                                        } else {
                                                            i10++;
                                                        }
                                                    }
                                                }
                                            }
                                            ec.b bVarL = h0.l();
                                            int length3 = fileArrListFiles.length;
                                            int i11 = 0;
                                            while (i11 < length3) {
                                                File file3 = fileArrListFiles[i11];
                                                String name = file3.getName();
                                                file = fileB;
                                                try {
                                                    Matcher matcher = b.f28282b.f36837a.matcher(name);
                                                    xc.f fVar = !matcher.matches() ? null : new xc.f(matcher, name);
                                                    if (fVar != null) {
                                                        try {
                                                            bVarL.add(new b.a(Long.parseLong((String) ((xc.f.a) fVar.a()).get(1)), nc.d.A(file3)));
                                                        } catch (Throwable unused3) {
                                                            it = it;
                                                            if (!nc.d.w(file)) {
                                                                tf.c cVar5 = tf.c.f34435a;
                                                            }
                                                            if (listJ.isEmpty()) {
                                                                tf.c cVar6 = tf.c.f34435a;
                                                            } else {
                                                                iH = xc.n.H(string, "\nDALVIK THREADS", 0, false, 6);
                                                                iH2 = -1;
                                                                if (iH >= 0) {
                                                                    iH3 = xc.n.H(string, "\n\"main\"", iH, false, 4);
                                                                    if (iH3 < 0) {
                                                                        iH4 = xc.n.H(string, "\n", iH + 1, false, 4);
                                                                        if (iH4 >= 0) {
                                                                            iH2 = iH4 + 1;
                                                                        }
                                                                    } else {
                                                                        iH2 = xc.n.H(string, "\n\n\"", iH3 + 1, false, 4) + 2;
                                                                    }
                                                                }
                                                                if (iH2 < 0) {
                                                                    tf.c cVar7 = tf.c.f34435a;
                                                                } else {
                                                                    sb2 = new StringBuilder();
                                                                    sb2.append((CharSequence) string, 0, iH2);
                                                                    for (b.a aVar : listJ) {
                                                                        sb2.append("\"SNAPSHOT main\" tid=1 (");
                                                                        sb2.append(timestamp - aVar.f28284a);
                                                                        sb2.append("ms before)\n");
                                                                        sb2.append(aVar.f28285b);
                                                                        sb2.append('\n');
                                                                    }
                                                                    sb2.append('\n');
                                                                    sb2.append((CharSequence) string, iH2, string.length());
                                                                    string = sb2.toString();
                                                                }
                                                            }
                                                            bytes = string.getBytes(xc.a.f36811b);
                                                            lVar.a(l.c.f28329c);
                                                            iVar = lVar.f28317d;
                                                            if (iVar == null) {
                                                                throw new IllegalStateException("Cannot get prev logs after clear");
                                                            }
                                                            gVar.c(10, bytes, hVar, cVar.b(), v.f21756a, iVar);
                                                            bVar.f(qf.a.EnumC0319a.f31778c);
                                                            strA = strA;
                                                            it = it;
                                                            str = null;
                                                        }
                                                    }
                                                    try {
                                                        i11++;
                                                        fileB = file;
                                                        strA = strA;
                                                        it = it;
                                                    } catch (Throwable unused4) {
                                                    }
                                                } catch (Throwable unused5) {
                                                    strA = strA;
                                                    it = it;
                                                    if (!nc.d.w(file)) {
                                                        tf.c cVar8 = tf.c.f34435a;
                                                    }
                                                    if (listJ.isEmpty()) {
                                                        tf.c cVar9 = tf.c.f34435a;
                                                    } else {
                                                        iH = xc.n.H(string, "\nDALVIK THREADS", 0, false, 6);
                                                        iH2 = -1;
                                                        if (iH >= 0) {
                                                            iH3 = xc.n.H(string, "\n\"main\"", iH, false, 4);
                                                            if (iH3 < 0) {
                                                                iH4 = xc.n.H(string, "\n", iH + 1, false, 4);
                                                                if (iH4 >= 0) {
                                                                    iH2 = iH4 + 1;
                                                                }
                                                            } else {
                                                                iH2 = xc.n.H(string, "\n\n\"", iH3 + 1, false, 4) + 2;
                                                            }
                                                        }
                                                        if (iH2 < 0) {
                                                            tf.c cVar10 = tf.c.f34435a;
                                                        } else {
                                                            sb2 = new StringBuilder();
                                                            sb2.append((CharSequence) string, 0, iH2);
                                                            while (r6.hasNext()) {
                                                                sb2.append("\"SNAPSHOT main\" tid=1 (");
                                                                sb2.append(timestamp - aVar.f28284a);
                                                                sb2.append("ms before)\n");
                                                                sb2.append(aVar.f28285b);
                                                                sb2.append('\n');
                                                            }
                                                            sb2.append('\n');
                                                            sb2.append((CharSequence) string, iH2, string.length());
                                                            string = sb2.toString();
                                                        }
                                                    }
                                                    bytes = string.getBytes(xc.a.f36811b);
                                                    lVar.a(l.c.f28329c);
                                                    iVar = lVar.f28317d;
                                                    if (iVar == null) {
                                                        throw new IllegalStateException("Cannot get prev logs after clear");
                                                    }
                                                    gVar.c(10, bytes, hVar, cVar.b(), v.f21756a, iVar);
                                                    bVar.f(qf.a.EnumC0319a.f31778c);
                                                    strA = strA;
                                                    it = it;
                                                    str = null;
                                                }
                                            }
                                            strA = strA;
                                            it = it;
                                            listJ = h0.j(bVarL);
                                        } catch (Throwable unused6) {
                                            file = fileB;
                                        }
                                        if (!nc.d.w(file)) {
                                            tf.c cVar11 = tf.c.f34435a;
                                        }
                                    } else {
                                        strA = strA;
                                        it = it;
                                    }
                                    if (listJ.isEmpty()) {
                                        tf.c cVar12 = tf.c.f34435a;
                                    } else {
                                        iH = xc.n.H(string, "\nDALVIK THREADS", 0, false, 6);
                                        iH2 = -1;
                                        if (iH >= 0) {
                                            iH3 = xc.n.H(string, "\n\"main\"", iH, false, 4);
                                            if (iH3 < 0) {
                                                iH4 = xc.n.H(string, "\n", iH + 1, false, 4);
                                                if (iH4 >= 0) {
                                                    iH2 = iH4 + 1;
                                                }
                                            } else {
                                                iH2 = xc.n.H(string, "\n\n\"", iH3 + 1, false, 4) + 2;
                                            }
                                        }
                                        if (iH2 < 0) {
                                            tf.c cVar13 = tf.c.f34435a;
                                        } else {
                                            sb2 = new StringBuilder();
                                            sb2.append((CharSequence) string, 0, iH2);
                                            while (r6.hasNext()) {
                                                sb2.append("\"SNAPSHOT main\" tid=1 (");
                                                sb2.append(timestamp - aVar.f28284a);
                                                sb2.append("ms before)\n");
                                                sb2.append(aVar.f28285b);
                                                sb2.append('\n');
                                            }
                                            sb2.append('\n');
                                            sb2.append((CharSequence) string, iH2, string.length());
                                            string = sb2.toString();
                                        }
                                    }
                                    bytes = string.getBytes(xc.a.f36811b);
                                    lVar.a(l.c.f28329c);
                                    iVar = lVar.f28317d;
                                    if (iVar == null) {
                                        throw new IllegalStateException("Cannot get prev logs after clear");
                                    }
                                    gVar.c(10, bytes, hVar, cVar.b(), v.f21756a, iVar);
                                    bVar.f(qf.a.EnumC0319a.f31778c);
                                    strA = strA;
                                    it = it;
                                    str = null;
                                }
                            }
                        }
                    } else {
                        next.getProcessName();
                    }
                }
            }
        } catch (Exception unused7) {
        }
    }

    public static void b(Window window, boolean z10) {
        View decorView = window.getDecorView();
        int systemUiVisibility = decorView.getSystemUiVisibility();
        decorView.setSystemUiVisibility(z10 ? systemUiVisibility & (-257) : systemUiVisibility | 256);
        window.setDecorFitsSystemWindows(z10);
    }
}
