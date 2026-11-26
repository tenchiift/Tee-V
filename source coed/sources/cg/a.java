package cg;

import ag.g0;
import ag.h0;
import android.widget.TextView;
import oh.p1;
import oh.s2;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5842a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5843b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5844c;

    public /* synthetic */ a(int i10, Object obj, Object obj2) {
        this.f5842a = i10;
        this.f5843b = obj;
        this.f5844c = obj2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        switch (this.f5842a) {
            case 0:
                JSONObject jSONObject = (JSONObject) this.f5843b;
                z zVar = (z) this.f5844c;
                String str = (String) obj;
                try {
                    String strE = h0.E(jSONObject.optString(kotlin.jvm.internal.l.a(str, "<none>") ? zVar.f5926a : "PS" + str + "/" + zVar.f5926a));
                    if (strE != null) {
                        k.k(zVar, strE, str);
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
                break;
            case 1:
                p1 p1Var = (p1) this.f5843b;
                p1.c cVar = (p1.c) this.f5844c;
                jh.j jVar = (jh.j) obj;
                p1.c cVar2 = p1Var.V;
                if (cVar2 == null) {
                    cVar2 = null;
                }
                cVar2.j.f(jVar, null);
                cVar.f30504i.requestFocus();
                break;
            default:
                s2.a aVar = (s2.a) this.f5843b;
                s2 s2Var = (s2) this.f5844c;
                ah.a.f(135484743352320L, xa.k.f36809a);
                TextView textView = aVar.f30607d;
                textView.setText((String) obj);
                aVar.a(textView);
                s2Var.Y(true);
                break;
        }
        return cc.r.f5602a;
    }
}
