package ru.ok.tracer.upload;

import ag.h0;
import android.content.Context;
import android.net.Uri;
import android.util.Log;
import androidx.work.ListenableWorker;
import androidx.work.Worker;
import androidx.work.WorkerParameters;
import cc.r;
import cd.f;
import cf.a;
import cf.b;
import com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord;
import dc.b0;
import ff.e;
import ff.j;
import java.io.File;
import java.io.IOException;
import nc.d;
import org.json.JSONException;
import org.json.JSONObject;
import tf.c;
import xc.l;
import ze.h;
import ze.i;

/* JADX INFO: loaded from: classes.dex */
public final class SampleUploadWorker extends Worker {
    public SampleUploadWorker(Context context, WorkerParameters workerParameters) {
        super(context, workerParameters);
    }

    @Override // androidx.work.Worker
    public final ListenableWorker.a a() {
        File file = null;
        try {
            File file2 = new File(getInputData().c("tracer_sample_file_path"));
            try {
                if (!file2.exists()) {
                    file2.getPath();
                    c cVar = c.f34435a;
                    return new ListenableWorker.a.c();
                }
                long jB = getInputData().b("tracer_sample_file_size", -1L);
                Long lValueOf = jB > 0 ? Long.valueOf(jB) : null;
                String strC = getInputData().c("tracer_sample_file_name");
                if (a.a(b.c(getApplicationContext().getPackageManager(), getApplicationContext().getPackageName())) != getInputData().b("tracer_version_code", 0L)) {
                    file2.delete();
                    return new ListenableWorker.a.c();
                }
                String strC2 = c(lValueOf, strC);
                if (strC2 != null) {
                    d(file2, strC2);
                }
                return new ListenableWorker.a.c();
            } catch (Exception unused) {
                file = file2;
                if (file != null && file.exists()) {
                    file.delete();
                }
            }
        } catch (Exception unused2) {
        }
    }

    public final String c(Long l10, String str) throws JSONException, IOException {
        i iVar = i.f37618a;
        String strA = i.a();
        if (strA == null) {
            c cVar = c.f34435a;
            return null;
        }
        ec.c cVar2 = new ec.c();
        Object obj = getInputData().f4274a.get("tracer_custom_properties_keys");
        String[] strArr = obj instanceof String[] ? (String[]) obj : null;
        if (strArr == null) {
            strArr = new String[0];
        }
        for (String str2 : strArr) {
            String strC = getInputData().c(str2);
            if (strC != null) {
                cVar2.put(str2, strC);
            }
        }
        ec.c cVarK = cVar2.k();
        i iVar2 = i.f37618a;
        qf.b bVar = i.f37622e;
        if (bVar == null) {
            bVar = null;
        }
        h hVarC = bVar.c();
        if (!cVarK.isEmpty()) {
            hVarC = h.a(hVarC, false, b0.i(cVarK, hVarC.f37616m), 12287);
        }
        JSONObject jSONObjectT = f.t(hVarC);
        jSONObjectT.put("feature", getInputData().c("tracer_feature_name"));
        jSONObjectT.put("sampleSize", l10);
        jSONObjectT.put("sampleFileName", str);
        Object obj2 = getInputData().f4274a.get("tracer_has_attr1");
        if (obj2 instanceof Boolean ? ((Boolean) obj2).booleanValue() : false) {
            jSONObjectT.put("attr1", getInputData().b("tracer_attr1", 0L));
        }
        Object obj3 = getInputData().f4274a.get("tracer_has_attr2");
        if (obj3 instanceof Boolean ? ((Boolean) obj3).booleanValue() : false) {
            jSONObjectT.put("attr2", getInputData().b("tracer_attr2", 0L));
        }
        if (getInputData().c("tracer_feature_tag") != null) {
            jSONObjectT.put(TemplateStyleRecord.TAG, getInputData().c("tracer_feature_tag"));
        }
        Object obj4 = i.c().get(ze.b.f37592a);
        if ((obj4 instanceof ze.a ? (ze.a) obj4 : null) == null) {
            new ze.a.C0406a().a();
        }
        ff.h hVar = new ff.h(Uri.parse("https://sdk-api.apptracer.ru").buildUpon().appendEncodedPath("api/sample/initUpload").appendQueryParameter("sampleToken", strA).toString(), ff.i.a.a("application/json; charset=utf-8", jSONObjectT.toString()));
        jSONObjectT.toString();
        j jVarA = ((ff.b) i.f37625h.getValue()).a(hVar);
        try {
            JSONObject jSONObject = new JSONObject(new String(jVarA.f22854c.f22838b, xc.a.f36811b));
            sf.a.a(jSONObject, getInputData().c("tracer_feature_name"), getInputData().c("tracer_feature_tag"));
            if (jVarA.f22852a != 200) {
                return null;
            }
            return jSONObject.getString("uploadToken");
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(jVarA, th2);
                throw th3;
            }
        }
    }

    public final void d(File file, String str) throws IOException {
        String str2;
        Object obj = getInputData().f4274a.get("tracer_feature_uze_gzip");
        if (obj instanceof Boolean ? ((Boolean) obj).booleanValue() : true) {
            Context applicationContext = getApplicationContext();
            String string = getId().toString();
            String strA = jf.a.a();
            if (strA.equals(applicationContext.getPackageName())) {
                str2 = "tracer";
            } else {
                str2 = "tracer-" + Uri.encode(strA.replace(':', '-'));
            }
            File file2 = new File(applicationContext.getCacheDir(), str2);
            gf.a.b(file2);
            File fileB = d.B(file2, string.concat(".tmp"));
            try {
                h0.u(file, fileB);
                file.length();
                fileB.length();
                file.delete();
                file = fileB;
            } catch (IOException e10) {
                fileB.delete();
                throw e10;
            }
        } else {
            file.length();
        }
        i iVar = i.f37618a;
        Object obj2 = i.c().get(ze.b.f37592a);
        if ((obj2 instanceof ze.a ? (ze.a) obj2 : null) == null) {
            new ze.a.C0406a().a();
        }
        String string2 = Uri.parse("https://sdk-api.apptracer.ru").buildUpon().appendEncodedPath("api/sample/upload").appendQueryParameter("uploadToken", str).toString();
        e eVar = new e();
        eVar.a("file", "sample", new ff.c(file));
        try {
            j jVarA = ((ff.b) i.f37625h.getValue()).a(new ff.h(string2, eVar.c()));
            try {
                int i10 = jVarA.f22852a;
                ff.a aVar = jVarA.f22854c;
                String str3 = jVarA.f22853b;
                byte[] bArr = aVar.f22838b;
                String str4 = bArr != null ? new String(bArr, xc.a.f36811b) : null;
                String strC = getInputData().c("tracer_feature_name");
                String strC2 = getInputData().c("tracer_feature_tag");
                if (str4 != null && l.w(str4, "{", false)) {
                    try {
                        sf.a.a(new JSONObject(str4), strC, strC2);
                    } catch (JSONException unused) {
                    }
                } else {
                    c cVar = c.f34435a;
                }
                if (i10 != 200) {
                    Log.e("Tracer", str3 + " , " + str4);
                } else {
                    r rVar = r.f5602a;
                }
                file.delete();
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(jVarA, th2);
                    throw th3;
                }
            }
        } catch (Exception unused2) {
            file.delete();
        } catch (Throwable th4) {
            file.delete();
            throw th4;
        }
    }
}
