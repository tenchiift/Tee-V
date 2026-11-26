package df;

import android.content.Context;
import android.content.SharedPreferences;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.UUID;
import nc.d;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Object f21821a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile String f21822b;

    public static final String a(Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences("tracer", 0);
        String str = null;
        String string = sharedPreferences.getString("device_id", null);
        String str2 = string == null ? aw.ex : string;
        try {
            File fileB = d.B(context.getFilesDir(), "tracer");
            gf.a.b(fileB);
            File fileB2 = d.B(fileB, "device_id.txt");
            if (fileB2.exists()) {
                try {
                    String string2 = n.l0(d.A(fileB2)).toString();
                    if (string2.length() > 0) {
                        str = string2;
                    }
                } catch (IOException unused) {
                }
            }
            if (str != null) {
                return str;
            }
            String string3 = string == null ? UUID.randomUUID().toString() : string;
            FileOutputStream fileOutputStream = new FileOutputStream(fileB2);
            try {
                fileOutputStream.write(string3.getBytes(xc.a.f36811b));
                fileOutputStream.getFD().sync();
                r rVar = r.f5602a;
                fileOutputStream.close();
                if (string != null) {
                    sharedPreferences.edit().remove("device_id").apply();
                }
                return string3;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException unused2) {
            return str2;
        }
    }
}
