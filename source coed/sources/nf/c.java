package nf;

import android.content.Context;
import android.net.Uri;
import android.os.Debug;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import java.io.File;
import org.json.JSONObject;
import ze.i;
import ze.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements Thread.UncaughtExceptionHandler {
    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th2) {
        String str;
        while (!(th2 instanceof OutOfMemoryError)) {
            Throwable cause = th2.getCause();
            if (cause == null || cause == th2) {
                return;
            } else {
                th2 = cause;
            }
        }
        d dVar = d.f29007a;
        if (i.f37619b) {
            tf.c cVar = tf.c.f34435a;
            return;
        }
        Context context = d.f29009c;
        if (context == null) {
            tf.c cVar2 = tf.c.f34435a;
            return;
        }
        if (!d.f29008b.getAndSet(false)) {
            tf.c cVar3 = tf.c.f34435a;
            return;
        }
        k kVar = i.f37620c;
        if (kVar == null) {
            kVar = null;
        }
        String str2 = kVar.f37634d;
        String strA = jf.a.a();
        if (strA.equals(context.getPackageName())) {
            str = "tracer";
        } else {
            str = "tracer-" + Uri.encode(strA.replace(':', '-'));
        }
        File file = new File(context.getCacheDir(), str);
        File fileB = nc.d.B(file, "dump-tmp.hprof");
        File fileB2 = nc.d.B(file, "dump-tmp-meta.json");
        try {
            gf.a.b(file);
            Debug.dumpHprofData(fileB.getAbsolutePath());
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("buildUuid", str2);
            jSONObject.put(TemplateStyleRecord.TAG, (Object) null);
            nc.d.D(fileB2, jSONObject.toString());
        } catch (Exception unused) {
            d.a(fileB);
            d.a(fileB2);
        }
        File fileB3 = nc.d.B(file, "dump.hprof");
        File fileB4 = nc.d.B(file, "dump-meta.json");
        try {
            if (fileB3.exists()) {
                gf.a.a(fileB3);
            }
            if (fileB4.exists()) {
                gf.a.a(fileB4);
            }
            gf.a.c(fileB, fileB3);
            gf.a.c(fileB2, fileB4);
        } catch (Exception unused2) {
            d.a(fileB3);
            d.a(fileB4);
        }
    }
}
