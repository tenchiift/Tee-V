package mf;

import android.content.Context;
import android.net.Uri;
import java.io.BufferedOutputStream;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.util.Comparator;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f28304b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final d f28305c = new d(new c(new fc.a(new b())));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28306a;

    public static final class a implements Comparator<Thread> {
        @Override // java.util.Comparator
        public final int compare(Thread thread, Thread thread2) {
            Thread thread3 = thread;
            Thread thread4 = thread2;
            if (kotlin.jvm.internal.l.a(thread3 != null ? thread3.getName() : null, "main")) {
                return -1;
            }
            if (kotlin.jvm.internal.l.a(thread4 != null ? thread4.getName() : null, "main")) {
                return 1;
            }
            return g.f28305c.compare(thread3, thread4);
        }
    }

    public static final class b<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            return com.google.android.gms.common.api.internal.n.b(((Thread) t10).getName(), ((Thread) t11).getName());
        }
    }

    public static final class c<T> implements Comparator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ fc.a f28307a;

        public c(fc.a aVar) {
            this.f28307a = aVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            Comparable comparable = 0;
            int iCompare = this.f28307a.compare(t10, t11);
            if (iCompare != 0) {
                return iCompare;
            }
            Thread thread = (Thread) t10;
            Thread thread2 = (Thread) t11;
            return com.google.android.gms.common.api.internal.n.b(thread != null ? Long.valueOf(thread.getId()) : comparable, thread2 != null ? Long.valueOf(thread2.getId()) : 0);
        }
    }

    public static final class d<T> implements Comparator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ c f28308a;

        public d(c cVar) {
            this.f28308a = cVar;
        }

        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            int iCompare = this.f28308a.compare(t10, t11);
            return iCompare != 0 ? iCompare : com.google.android.gms.common.api.internal.n.b(Integer.valueOf(System.identityHashCode(t10)), Integer.valueOf(System.identityHashCode(t11)));
        }
    }

    public g(Context context) {
        this.f28306a = context;
    }

    public static mf.c a(File file) throws Exception {
        try {
            String name = file.getName();
            int iL = xc.n.L(name, '_', 0, 6);
            if (iL < 0) {
                throw new IllegalStateException("Malformed directory name ".concat(name).toString());
            }
            int iF = androidx.appcompat.widget.q.f(name.substring(0, iL));
            long j = Long.parseLong(name.substring(iL + 1));
            File fileB = nc.d.B(file, "system_info");
            if (!fileB.exists()) {
                throw new IllegalStateException("No system info file");
            }
            File fileB2 = nc.d.B(file, "stacktrace");
            if (!fileB2.exists()) {
                throw new IllegalStateException("No stacktrace file");
            }
            return new mf.c(j, iF, file.getPath(), fileB.getPath(), nc.d.B(file, "tags").getPath(), fileB2.getPath(), nc.d.B(file, "all_stacktraces").getPath(), nc.d.B(file, "all_logs").getPath());
        } catch (Exception e10) {
            nc.d.w(file);
            throw e10;
        }
    }

    /* JADX WARN: Incorrect types in method signature: (Ljava/lang/Object;Ljava/lang/Throwable;Lze/h;Ljava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/Thread;[Ljava/lang/StackTraceElement;>;Ljava/util/List<Lmf/k;>;)Lmf/c; */
    public final mf.c b(int i10, Throwable th2, ze.h hVar, List list, Map map, List list2) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        BufferedWriter bufferedWriter = new BufferedWriter(new OutputStreamWriter(byteArrayOutputStream, xc.a.f36811b), 8192);
        try {
            androidx.appcompat.widget.i.d(th2, bufferedWriter, 0, "", th2.getStackTrace(), 0, new IdentityHashMap());
            cc.r rVar = cc.r.f5602a;
            bufferedWriter.close();
            return c(i10, byteArrayOutputStream.toByteArray(), hVar, list, map, list2);
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                jd.a.c(bufferedWriter, th3);
                throw th4;
            }
        }
    }

    /* JADX WARN: Incorrect types in method signature: (Ljava/lang/Object;[BLze/h;Ljava/util/List<Ljava/lang/String;>;Ljava/util/Map<Ljava/lang/Thread;[Ljava/lang/StackTraceElement;>;Ljava/util/List<Lmf/k;>;)Lmf/c; */
    public final mf.c c(int i10, byte[] bArr, ze.h hVar, List list, Map map, List list2) {
        String str;
        mf.c cVar;
        long jCurrentTimeMillis = System.currentTimeMillis();
        String strA = jf.a.a();
        Context context = this.f28306a;
        File fileB = nc.d.B(new File(context.getCacheDir(), strA.equals(context.getPackageName()) ? "tracer" : "tracer-" + Uri.encode(strA.replace(':', '-'))), "crashes");
        StringBuilder sb2 = new StringBuilder();
        mf.c cVar2 = null;
        switch (i10) {
            case 1:
                str = "CRASH";
                break;
            case 2:
                str = "NON_FATAL";
                break;
            case 3:
                str = "FATAL";
                break;
            case 4:
                str = "ERROR";
                break;
            case 5:
                str = "WARNING";
                break;
            case 6:
                str = "NOTICE";
                break;
            case 7:
                str = "INFO";
                break;
            case 8:
                str = "DEBUG";
                break;
            case 9:
                str = "MINIDUMP";
                break;
            case 10:
                str = "ANR";
                break;
            default:
                throw null;
        }
        sb2.append(str);
        sb2.append('_');
        sb2.append(jCurrentTimeMillis);
        File fileB2 = nc.d.B(fileB, sb2.toString());
        if (fileB2.exists()) {
            fileB2.getName();
            tf.c cVar3 = tf.c.f34435a;
            return null;
        }
        try {
            gf.a.b(fileB2);
            File fileB3 = nc.d.B(fileB2, "stacktrace");
            nc.d.C(fileB3, bArr);
            File fileB4 = nc.d.B(fileB2, "system_info");
            nc.d.D(fileB4, cd.f.t(hVar).toString());
            File fileB5 = nc.d.B(fileB2, "tags");
            if (!list.isEmpty()) {
                JSONArray jSONArray = new JSONArray();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    jSONArray.put((String) it.next());
                }
                nc.d.D(fileB5, jSONArray.toString());
            }
            File fileB6 = nc.d.B(fileB2, "all_stacktraces");
            int i11 = 0;
            try {
                if (map.isEmpty()) {
                    cVar = null;
                } else {
                    TreeMap treeMap = new TreeMap(f28304b);
                    treeMap.putAll(map);
                    PrintWriter printWriter = new PrintWriter(new BufferedWriter(new OutputStreamWriter(new FileOutputStream(fileB6), xc.a.f36811b), 8192));
                    try {
                        for (Map.Entry entry : treeMap.entrySet()) {
                            Thread thread = (Thread) entry.getKey();
                            StackTraceElement[] stackTraceElementArr = (StackTraceElement[]) entry.getValue();
                            cVar = cVar2;
                            try {
                                printWriter.append((CharSequence) "Thread: ").append((CharSequence) thread.getName()).append((CharSequence) " (").append((CharSequence) thread.getState().toString()).append((CharSequence) ")");
                                printWriter.append('\n');
                                for (StackTraceElement stackTraceElement : stackTraceElementArr) {
                                    androidx.appcompat.widget.i.e(stackTraceElement, printWriter, 0, 6);
                                }
                                cVar2 = cVar;
                            } catch (Throwable th2) {
                                th = th2;
                                Throwable th3 = th;
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    jd.a.c(printWriter, th3);
                                    throw th4;
                                }
                            }
                        }
                        cVar = cVar2;
                        cc.r rVar = cc.r.f5602a;
                        printWriter.close();
                    } catch (Throwable th5) {
                        th = th5;
                        cVar = cVar2;
                    }
                }
                File fileB7 = nc.d.B(fileB2, "all_logs");
                if (!list2.isEmpty()) {
                    BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(fileB7), 8192);
                    try {
                        Iterator it2 = list2.iterator();
                        while (it2.hasNext()) {
                            ((k) it2.next()).a(bufferedOutputStream, i11);
                            i11++;
                        }
                        cc.r rVar2 = cc.r.f5602a;
                        bufferedOutputStream.close();
                    } catch (Throwable th6) {
                        try {
                            throw th6;
                        } catch (Throwable th7) {
                            jd.a.c(bufferedOutputStream, th6);
                            throw th7;
                        }
                    }
                }
                tf.c cVar4 = tf.c.f34435a;
                return new mf.c(jCurrentTimeMillis, i10, fileB2.getPath(), fileB4.getPath(), fileB5.getPath(), fileB3.getPath(), fileB6.getPath(), fileB7.getPath());
            } catch (IOException unused) {
                nc.d.w(fileB2);
                return cVar;
            }
        } catch (IOException unused2) {
            cVar = null;
        }
    }
}
