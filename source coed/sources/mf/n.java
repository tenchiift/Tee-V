package mf;

import ag.h0;
import android.net.Uri;
import android.os.ConditionVariable;
import android.util.Log;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.Collection;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile ConditionVariable f28337a;

    public final void a(ze.h hVar, List<qf.a> list, final qf.b bVar) throws JSONException {
        tf.c cVar = tf.c.f34435a;
        ze.i iVar = ze.i.f37618a;
        String strA = ze.i.a();
        if (strA == null) {
            return;
        }
        final Collection<ef.b> collectionD = ze.i.b().d();
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("buildUuid", hVar.f37609e);
        jSONObject.put("deviceId", hVar.f37612h);
        jSONObject.put("sessions", h0.D(list));
        if (!collectionD.isEmpty()) {
            JSONArray jSONArray = new JSONArray();
            for (ef.b bVar2 : collectionD) {
                JSONObject jSONObject2 = new JSONObject();
                jSONObject2.put(fv.j, bVar2.f22592a);
                jSONObject2.put("reason", bVar2.f22593b);
                jSONObject2.put("count", bVar2.f22594c);
                jSONArray.put(jSONObject2);
            }
            jSONObject.put("drops", jSONArray);
        }
        ze.i iVar2 = ze.i.f37618a;
        Object obj = ze.i.c().get(ze.b.f37592a);
        if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
            new ze.a.C0406a().a();
        }
        final ff.h hVar2 = new ff.h(Uri.parse("https://sdk-api.apptracer.ru").buildUpon().appendEncodedPath("api/crash/trackSession").appendQueryParameter("crashToken", strA).toString(), ff.i.a.a("application/json; charset=utf-8", jSONObject.toString()));
        final ConditionVariable conditionVariable = new ConditionVariable();
        this.f28337a = conditionVariable;
        tf.h.b(new Runnable(this, collectionD, conditionVariable, bVar) { // from class: mf.m

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ Collection f28334b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ ConditionVariable f28335c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ qf.b f28336d;

            {
                this.f28334b = collectionD;
                this.f28335c = conditionVariable;
                this.f28336d = bVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                ff.h hVar3 = this.f28333a;
                Collection<ef.b> collection = this.f28334b;
                ConditionVariable conditionVariable2 = this.f28335c;
                qf.b bVar3 = this.f28336d;
                try {
                    try {
                        ze.i iVar3 = ze.i.f37618a;
                        ff.j jVarA = ((ff.b) ze.i.f37625h.getValue()).a(hVar3);
                        try {
                            int i10 = jVarA.f22852a;
                            byte[] bArr = jVarA.f22854c.f22838b;
                            String str = bArr != null ? new String(bArr, xc.a.f36811b) : null;
                            if (str != null && xc.l.w(str, "{", false)) {
                                try {
                                    sf.a.a(new JSONObject(str), "CRASH_FREE", null);
                                } catch (JSONException unused) {
                                }
                            } else {
                                tf.c cVar2 = tf.c.f34435a;
                            }
                            if (i10 != 200) {
                                Log.e("Tracer", "HTTP " + i10 + ", " + str);
                            } else {
                                bVar3.a();
                                cc.r rVar = cc.r.f5602a;
                            }
                            conditionVariable2.open();
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                jd.a.c(jVarA, th2);
                                throw th3;
                            }
                        }
                    } catch (Exception unused2) {
                        ze.i iVar4 = ze.i.f37618a;
                        ze.i.b().a(collection);
                        conditionVariable2.open();
                    }
                } catch (Throwable th4) {
                    conditionVariable2.open();
                    throw th4;
                }
            }
        });
    }
}
