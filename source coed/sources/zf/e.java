package zf;

import ag.c0;
import ah.g1;
import cc.j;
import cc.r;
import dc.b0;
import java.util.Map;
import okhttp3.MultipartBody;
import okhttp3.Request;
import pc.l;
import pc.p;

/* JADX INFO: loaded from: classes.dex */
public abstract class e {
    /* JADX WARN: Type inference failed for: r0v1, types: [zf.b] */
    public static Request c(c0 c0Var, final boolean z10, final a aVar) {
        if (!z10) {
            for (Map.Entry<String, String> entry : aVar.f37639d.entrySet()) {
                c0Var.a(entry.getValue(), entry.getKey());
            }
        }
        bg.f fVar = bg.f.f4679a;
        return bg.f.m(c0Var.f570a.toString(), null, new l() { // from class: zf.b
            /* JADX WARN: Multi-variable type inference failed */
            @Override // pc.l
            public final Object invoke(Object obj) {
                Request.Builder builder = (Request.Builder) obj;
                if (z10) {
                    MultipartBody.Builder type = new MultipartBody.Builder(null, 1, 0 == true ? 1 : 0).setType(MultipartBody.FORM);
                    for (Map.Entry<String, String> entry2 : aVar.f37639d.entrySet()) {
                        type.addFormDataPart(entry2.getKey(), entry2.getValue());
                    }
                    builder.post(type.build());
                } else {
                    builder.get();
                }
                return r.f5602a;
            }
        }, 2);
    }

    public abstract void a(a aVar, p<? super Integer, ? super String, r> pVar, l<? super String, r> lVar);

    public void b(g gVar) {
        a(new a((String) null, "hello", 5, b0.g(new j("version", "0"), new j("token", "n"), new j("flavor", "n"))), new g1(gVar, 2), new jh.e(gVar, 9));
    }
}
