package vg;

import ah.z3;
import android.util.JsonReader;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class d0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35585a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ JsonReader f35586b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h0 f35587c;

    public /* synthetic */ d0(JsonReader jsonReader, h0 h0Var, int i10) {
        this.f35585a = i10;
        this.f35586b = jsonReader;
        this.f35587c = h0Var;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f35585a;
        String[] strArr = xa.k.f36809a;
        h0 h0Var = this.f35587c;
        JsonReader jsonReader = this.f35586b;
        String str = (String) obj;
        switch (i10) {
            case 0:
                ah.a.f(67607080206336L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(67628555042816L, strArr))) {
                    cc.n nVar = ag.k.f605a;
                    ag.k.g(jsonReader, new z3(12, jsonReader, h0Var));
                } else {
                    jsonReader.skipValue();
                }
                break;
            default:
                ah.a.f(67650029879296L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(67671504715776L, strArr))) {
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.d(jsonReader, new d0(jsonReader, h0Var, 0));
                } else {
                    jsonReader.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
