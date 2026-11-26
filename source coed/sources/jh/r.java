package jh;

import ag.h0;
import ah.e2;
import ah.i0;
import ah.z0;
import android.util.JsonReader;
import com.applovin.impl.v8;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.Bread;
import vg.a1;
import vg.u0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26009a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f26010b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f26011c;

    public /* synthetic */ r(JsonReader jsonReader, String str, j jVar) {
        this.f26009a = 0;
        this.f26010b = jsonReader;
        this.f26011c = jVar;
    }

    public /* synthetic */ r(ng.c cVar, Object obj, int i10) {
        this.f26009a = i10;
        this.f26010b = cVar;
        this.f26011c = obj;
    }

    public /* synthetic */ r(a1.e eVar, JsonReader jsonReader, String str) {
        this.f26009a = 4;
        this.f26011c = eVar;
        this.f26010b = jsonReader;
    }

    public /* synthetic */ r(u0.c cVar, JsonReader jsonReader, String str, String str2) {
        this.f26009a = 3;
        this.f26011c = cVar;
        this.f26010b = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:125:0x034f  */
    /* JADX WARN: Code duplicated, block: B:26:0x00ad  */
    /* JADX WARN: Code duplicated, block: B:65:0x01ec  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f26009a;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f26010b;
        Object obj3 = this.f26011c;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj2;
                j jVar = (j) obj3;
                switch ((String) obj) {
                    case "poster":
                        fg.c cVar = jVar.f25967c;
                        String strE = h0.E(jsonReader.nextString());
                        if (strE == null) {
                            strE = jVar.f25967c.f22882p;
                        }
                        cVar.f22882p = strE;
                        break;
                    case "released":
                        fg.c cVar2 = jVar.f25967c;
                        String strNextString = jsonReader.nextString();
                        int i11 = jVar.f25967c.f22873f;
                        a4.c.e(i11);
                        cVar2.f22873f = Integer.parseInt(strNextString, i11);
                        break;
                    case "cast":
                        fg.c cVar3 = jVar.f25967c;
                        List listW = xc.n.W(jsonReader.nextString(), new char[]{','}, 6);
                        ArrayList arrayList = new ArrayList();
                        Iterator it = listW.iterator();
                        while (it.hasNext()) {
                            String strE2 = h0.E((String) it.next());
                            if (strE2 != null) {
                                arrayList.add(strE2);
                            }
                        }
                        cVar3.f22871d = arrayList;
                        break;
                    case "name":
                        List listX = xc.n.X(vh.k.b(jsonReader.nextString()), new String[]{"\n"}, 0, 6);
                        ArrayList arrayList2 = new ArrayList();
                        Iterator it2 = listX.iterator();
                        while (it2.hasNext()) {
                            String strE3 = h0.E((String) it2.next());
                            if (strE3 != null) {
                                arrayList2.add(strE3);
                            }
                        }
                        String strE4 = h0.E(dc.s.h0(arrayList2, " ", null, null, null, 62));
                        if (strE4 != null) {
                            String strE5 = h0.E(jVar.f25967c.f22868a);
                            if (strE5 != null) {
                                strE4 = strE5;
                            }
                            jVar.k(strE4);
                            break;
                        }
                    case "about":
                        fg.c cVar4 = jVar.f25967c;
                        String strE6 = h0.E(jsonReader.nextString());
                        if (strE6 == null) {
                            strE6 = jVar.f25967c.i();
                        }
                        cVar4.f22869b = strE6;
                        break;
                    case "genre":
                        fg.c cVar5 = jVar.f25967c;
                        List listW2 = xc.n.W(jsonReader.nextString(), new char[]{','}, 6);
                        ArrayList arrayList3 = new ArrayList();
                        Iterator it3 = listW2.iterator();
                        while (it3.hasNext()) {
                            String strE7 = h0.E((String) it3.next());
                            if (strE7 != null) {
                                arrayList3.add(strE7);
                            }
                        }
                        cVar5.f22870c = arrayList3;
                        break;
                    case "director":
                        fg.c cVar6 = jVar.f25967c;
                        List listW3 = xc.n.W(jsonReader.nextString(), new char[]{','}, 6);
                        ArrayList arrayList4 = new ArrayList();
                        Iterator it4 = listW3.iterator();
                        while (it4.hasNext()) {
                            String strE8 = h0.E((String) it4.next());
                            if (strE8 != null) {
                                arrayList4.add(strE8);
                            }
                        }
                        cVar6.f22872e = arrayList4;
                        break;
                    case "rating_kp":
                    case "rating_imdb":
                        jVar.f25967c.f22883q = jsonReader.nextDouble();
                        break;
                    case "country":
                        fg.c cVar7 = jVar.f25967c;
                        List listW4 = xc.n.W(jsonReader.nextString(), new char[]{','}, 6);
                        ArrayList arrayList5 = new ArrayList();
                        Iterator it5 = listW4.iterator();
                        while (it5.hasNext()) {
                            String strE9 = h0.E((String) it5.next());
                            if (strE9 != null) {
                                arrayList5.add(strE9);
                            }
                        }
                        cVar7.f22880n = arrayList5;
                        break;
                    default:
                        jsonReader.skipValue();
                        break;
                }
                break;
            case 1:
                ng.c cVarG = (ng.c) obj2;
                nh.u uVar = ((nh.l) obj3).f29142b;
                ng.e eVar = (ng.e) obj;
                e2.f761a.getClass();
                String str = null;
                if (!i0.l(e2.f765e, cVarG, false, 54).contains(eVar)) {
                    cVarG = null;
                }
                if (cVarG == null) {
                    cVarG = Bread.b.a(eVar, uVar.f29193e).G();
                }
                PlayerActivity playerActivity = uVar.f29189a;
                if (cVarG != null) {
                    str = cVarG.f29019c;
                } else {
                    ng.c cVar8 = eVar.f29048f;
                    if (cVar8 != null) {
                        str = cVar8.f29019c;
                    }
                }
                PlayerActivity.B(playerActivity, 0, null, eVar, new Bread(str, eVar.f29043a), 0, 0L, false, 112);
                break;
            case 2:
                ng.c cVar9 = (ng.c) obj2;
                ah.a.f(125176821841920L, strArr);
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.undo);
                ah.a.f(125194001711104L, strArr);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_show);
                ah.a.f(125262721187840L, strArr);
                sh.h.d((sh.h) obj, v8.d(string, " (", string2, ")"), cVar9.f29018b, null, false, false, new gg.a(67), null, null, null, null, null, false, null, null, false, new z0(4, cVar9, (pc.a) obj3), 65500);
                break;
            case 3:
                u0.c cVar10 = (u0.c) obj3;
                JsonReader jsonReader2 = (JsonReader) obj2;
                String str2 = (String) obj;
                ah.a.f(80818399608832L, strArr);
                switch (str2.hashCode()) {
                    case -1724546052:
                        if (!str2.equals(ah.a.f(80874234183680L, strArr))) {
                            jsonReader2.skipValue();
                        } else {
                            String strNextString2 = jsonReader2.nextString();
                            ah.a.f(81033147973632L, strArr);
                            cVar10.getClass();
                            ah.a.f(88682484727808L, strArr);
                            cVar10.f35729d = strNextString2;
                        }
                        break;
                    case 100571:
                        if (!str2.equals(ah.a.f(80925773791232L, strArr))) {
                            jsonReader2.skipValue();
                        } else {
                            cVar10.f35728c = jsonReader2.nextInt();
                        }
                        break;
                    case 3556653:
                        if (!str2.equals(ah.a.f(80942953660416L, strArr))) {
                            jsonReader2.skipValue();
                        } else {
                            String strNextString3 = jsonReader2.nextString();
                            ah.a.f(80964428496896L, strArr);
                            cVar10.getClass();
                            ah.a.f(88648124989440L, strArr);
                            cVar10.f35726a = strNextString3;
                        }
                        break;
                    case 109757538:
                        if (!str2.equals(ah.a.f(80848464379904L, strArr))) {
                            jsonReader2.skipValue();
                        } else {
                            cVar10.f35727b = jsonReader2.nextInt();
                        }
                        break;
                    default:
                        jsonReader2.skipValue();
                        break;
                }
                break;
            default:
                a1.e eVar2 = (a1.e) obj3;
                JsonReader jsonReader3 = (JsonReader) obj2;
                if (kotlin.jvm.internal.l.a((String) obj, "direct_source")) {
                    eVar2.j = h0.E(jsonReader3.nextString());
                } else {
                    jsonReader3.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
