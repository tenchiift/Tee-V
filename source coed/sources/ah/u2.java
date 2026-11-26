package ah;

import android.os.Handler;
import android.util.JsonReader;
import androidx.fragment.app.FragmentActivity;
import java.io.IOException;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1038a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1039b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1040c;

    public /* synthetic */ u2(int i10, Object obj, Object obj2) {
        this.f1038a = i10;
        this.f1039b = obj;
        this.f1040c = obj2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:101:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:92:0x0195  */
    /* JADX WARN: Code duplicated, block: B:94:0x019f  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int iIntValue;
        int i10 = this.f1038a;
        String[] strArr = xa.k.f36809a;
        String str = null;
        int i11 = 2;
        Object obj2 = this.f1040c;
        Object obj3 = this.f1039b;
        switch (i10) {
            case 0:
                dg.a aVar = (dg.a) obj3;
                FragmentActivity fragmentActivity = (FragmentActivity) obj2;
                String str2 = (String) obj;
                if (kotlin.jvm.internal.l.a(str2, aVar.f21827e)) {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = 50;
                    long jLongValue = num.longValue();
                    l3 l3Var = new l3(aVar, fragmentActivity);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(l3Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(l3Var, jLongValue);
                    }
                }
                return Boolean.valueOf(kotlin.jvm.internal.l.a(str2, aVar.f21827e));
            case 1:
                oh.s2 s2Var = (oh.s2) obj3;
                oh.s2.a aVar2 = (oh.s2.a) obj2;
                a.f(135497628254208L, strArr);
                og.v vVar = s2Var.W;
                if (vVar == null) {
                    a.f(135510513156096L, strArr);
                    vVar = null;
                }
                String string = vVar.f30100i.get(a.f(135527693025280L, strArr));
                if (string == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
                    a.f(135557757796352L, strArr);
                }
                sh.a3 a3Var = new sh.a3(string, false, null, 6);
                sh.a3.p(a3Var, aVar2.f30607d.getText(), 2);
                FragmentActivity fragmentActivityK = s2Var.K();
                a.f(135622182305792L, strArr);
                a3Var.q(fragmentActivityK, null, new cg.a(i11, aVar2, s2Var));
                return cc.r.f5602a;
            case 2:
                JsonReader jsonReader = (JsonReader) obj3;
                wg.d dVar = (wg.d) obj2;
                a.f(67916317851648L, strArr);
                if (kotlin.jvm.internal.l.a((String) obj, a.f(67937792688128L, strArr))) {
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.d(jsonReader, new ch.e(i11, jsonReader, dVar));
                }
                return cc.r.f5602a;
            default:
                vg.a1.f fVar = (vg.a1.f) obj3;
                JsonReader jsonReader2 = (JsonReader) obj2;
                switch ((String) obj) {
                    case "release_date":
                        fVar.f35564m = jsonReader2.nextString();
                        break;
                    case "container_extension":
                        fVar.f35558f = jsonReader2.nextString();
                        break;
                    case "trailer":
                        String strE = ag.h0.E(jsonReader2.nextString());
                        if (strE != null) {
                            fVar.f35566o = strE;
                            break;
                        }
                    case "rating":
                        String strE2 = ag.h0.E(jsonReader2.nextString());
                        if (strE2 != null) {
                            char cCharAt = strE2.charAt(0);
                            if ('0' <= cCharAt && cCharAt < ':' && strE2.length() < 10) {
                                str = strE2;
                            }
                            if (str != null) {
                                fVar.f35560h = xc.k.l(str.replace(',', '.'));
                                break;
                            }
                        }
                    case "direct_source":
                        fVar.f35567p = ag.h0.E(jsonReader2.nextString());
                        break;
                    case "stream_id":
                        fVar.f35554b = jsonReader2.nextInt();
                        break;
                    case "cast":
                        fVar.j = jsonReader2.nextString();
                        break;
                    case "name":
                        fVar.f35553a = jsonReader2.nextString();
                        break;
                    case "plot":
                        fVar.f35561i = ag.h0.E(jsonReader2.nextString());
                        break;
                    case "tmdb":
                        fVar.f35568q = ag.h0.E(ag.k.b(jsonReader2, null, null));
                        break;
                    case "year":
                        Integer numN = xc.k.n(10, jsonReader2.nextString());
                        if (numN != null && (iIntValue = numN.intValue()) > 0) {
                            fVar.f35565n = Integer.valueOf(iIntValue);
                            break;
                        }
                    case "added":
                        fVar.f35556d = jsonReader2.nextInt();
                        break;
                    case "genre":
                        String strE3 = ag.h0.E(ag.k.b(jsonReader2, null, null));
                        if (strE3 != null) {
                            fVar.f35563l = strE3;
                            break;
                        }
                    case "is_adult":
                        fVar.f35559g = kotlin.jvm.internal.l.a(jsonReader2.nextString(), "1");
                        break;
                    case "title":
                        String strE4 = ag.h0.E(jsonReader2.nextString());
                        if (strE4 == null) {
                            strE4 = fVar.f35553a;
                        }
                        fVar.f35553a = strE4;
                        break;
                    case "director":
                        fVar.f35562k = jsonReader2.nextString();
                        break;
                    case "youtube_trailer":
                        String strE5 = ag.h0.E(jsonReader2.nextString());
                        if (strE5 != null) {
                            fVar.f35566o = strE5;
                            break;
                        }
                    case "category_id":
                        fVar.f35557e = jsonReader2.nextString();
                        break;
                    case "stream_icon":
                        fVar.f35555c = jsonReader2.nextString();
                        break;
                    default:
                        jsonReader2.skipValue();
                        break;
                }
                return cc.r.f5602a;
        }
    }
}
