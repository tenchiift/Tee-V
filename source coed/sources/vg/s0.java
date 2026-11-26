package vg;

import android.util.JsonReader;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35709a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.a0 f35710b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ JsonReader f35711c;

    public /* synthetic */ s0(kotlin.jvm.internal.a0 a0Var, JsonReader jsonReader, String str, int i10) {
        this.f35709a = i10;
        this.f35710b = a0Var;
        this.f35711c = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:29:0x0083  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v4, types: [T, java.lang.String] */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f35709a;
        JsonReader jsonReader = this.f35711c;
        kotlin.jvm.internal.a0 a0Var = this.f35710b;
        String str = (String) obj;
        switch (i10) {
            case 0:
                String[] strArr = xa.k.f36809a;
                ah.a.f(80333068304384L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(80354543140864L, strArr))) {
                    a0Var.f27018a = jsonReader.nextString();
                } else {
                    jsonReader.skipValue();
                }
                break;
            default:
                switch (str) {
                    case "timezone":
                        ((a1.a) a0Var.f27018a).f35522l = jsonReader.nextString();
                        break;
                    case "server_protocol":
                        ((a1.a) a0Var.f27018a).f35521k = jsonReader.nextString();
                        break;
                    case "url":
                        ((a1.a) a0Var.f27018a).f35519h = jsonReader.nextString();
                        break;
                    case "xui":
                        a1.a aVar = (a1.a) a0Var.f27018a;
                        cc.n nVar = ag.k.f605a;
                        ag.k.h(jsonReader);
                        aVar.getClass();
                        break;
                    case "port":
                        ((a1.a) a0Var.f27018a).f35520i = jsonReader.nextString();
                        break;
                    case "https_port":
                        ((a1.a) a0Var.f27018a).j = jsonReader.nextString();
                        break;
                    default:
                        jsonReader.skipValue();
                        break;
                }
                break;
        }
        return cc.r.f5602a;
    }
}
