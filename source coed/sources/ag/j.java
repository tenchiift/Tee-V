package ag;

import android.app.Activity;
import android.os.Handler;
import android.util.Base64;
import android.util.JsonReader;
import android.util.JsonToken;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import kg.t2;
import kg.w0;
import kg.x0;
import kg.z0;
import org.json.JSONException;
import org.json.JSONObject;
import sh.p3;
import sh.r2;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;
import vg.s0;
import vh.m1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f602a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f603b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f604c;

    public /* synthetic */ j(int i10, Object obj, Object obj2) {
        this.f602a = i10;
        this.f603b = obj;
        this.f604c = obj2;
    }

    public /* synthetic */ j(fg.c cVar, JsonReader jsonReader) {
        this.f602a = 4;
        this.f604c = cVar;
        this.f603b = jsonReader;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:52:0x0104  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws JSONException, IOException {
        cc.j jVar;
        String str;
        String strE;
        int i10 = this.f602a;
        long j = 0;
        boolean z10 = true;
        Object obj2 = this.f604c;
        Object obj3 = this.f603b;
        switch (i10) {
            case 0:
                JsonReader jsonReader = (JsonReader) obj3;
                JSONObject jSONObject = (JSONObject) obj2;
                String str2 = (String) obj;
                JsonToken jsonTokenPeek = jsonReader.peek();
                int i11 = jsonTokenPeek != null ? k.a.f606a[jsonTokenPeek.ordinal()] : -1;
                if (i11 == 1) {
                    jSONObject.put(str2, jsonReader.nextBoolean());
                } else if (i11 != 2) {
                    jSONObject.put(str2, jsonReader.nextString());
                } else {
                    jSONObject.put(str2, jsonReader.nextDouble());
                }
                break;
            case 1:
                z0 z0Var = (z0) obj3;
                kg.k kVar = (kg.k) obj2;
                String strE2 = h0.E((String) obj);
                if (strE2 == null) {
                    cc.n nVar = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    w0 w0Var = new w0(kVar, z0Var);
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(w0Var);
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(w0Var, jLongValue);
                    }
                } else {
                    ArrayList arrayList = new ArrayList();
                    HashSet hashSet = new HashSet();
                    LinkedList linkedList = new LinkedList();
                    List<z0> list = z0Var.f26999n;
                    if (list != null) {
                        Iterator<T> it = list.iterator();
                        while (it.hasNext()) {
                            linkedList.add(new cc.j((z0) it.next(), Collections.singletonList(z0Var)));
                            j = j;
                        }
                    }
                    long j10 = j;
                    while (!linkedList.isEmpty() && (jVar = (cc.j) linkedList.poll()) != null) {
                        z0 z0Var2 = (z0) jVar.f5588a;
                        List list2 = (List) jVar.f5589b;
                        boolean z11 = z0Var2.f27006v;
                        List<z0> list3 = z0Var2.f26999n;
                        if (z11 && hashSet.add(z0Var2) && !(z0Var2 instanceof t2) && ((Boolean) z0Var2.f26998m.invoke(kVar)).booleanValue()) {
                            List<z0> list4 = list3;
                            if (list4 != null && !list4.isEmpty()) {
                                Iterator<T> it2 = list3.iterator();
                                while (it2.hasNext()) {
                                    linkedList.add(new cc.j((z0) it2.next(), dc.s.m0(list2, z0Var2)));
                                }
                            }
                            pc.l<kg.k, String> lVar = z0Var2.f26988b;
                            if (lVar != null && (str = (String) lVar.invoke(kVar)) != null && (strE = h0.E(str)) != null && xc.n.y(strE, strE2, z10) == z10) {
                                arrayList.add(new z0(z0Var2.f26987a, z0Var2.f26988b, z0Var2.f26989c, new jh.f(z0Var2, kVar, list2, z10 ? 1 : 0), z0Var2.f26991e, z0Var2.f26992f, z0Var2.f26993g, z0Var2.f26994h, z0Var2.f26995i, z0Var2.j, z0Var2.f26996k, z0Var2.f26997l, z0Var2.f26998m, z0Var2.f26999n, z0Var2.f27000o, z0Var2.f27001p, z0Var2.f27002q, z0Var2.f27003r, z0Var2.f27004s, z0Var2.f27005t, z0Var2.u, z0Var2.f27006v, InputConfigFlags.CFG_XMLID_UNIQ_CHECKS));
                            }
                            z10 = true;
                        }
                    }
                    if (arrayList.isEmpty()) {
                        boolean z12 = m1.f35931a;
                        Activity activity = kVar.f26826a;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        a3.c.e(R.string.error_search_nothing_found, activity, null);
                        cc.n nVar2 = g0.f588c;
                        Integer num2 = 1;
                        long jDoubleValue = (long) (num2.doubleValue() * 1000);
                        x0 x0Var = new x0(kVar, z0Var);
                        if (jDoubleValue <= j10) {
                            ((Handler) g0.f588c.getValue()).post(x0Var);
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(x0Var, jDoubleValue);
                        }
                    } else {
                        new z0(false, new cg.g(13), null, new jg.b(strE2, 1), null, null, null, null, null, null, null, null, null, arrayList, null, null, false, null, false, false, false, false, 8380405).a(kVar.f26826a, z0Var);
                    }
                }
                break;
            case 2:
                r2.c cVar = (r2.c) obj3;
                String str3 = (String) obj;
                cVar.f33252x.incrementAndGet();
                cVar.f33234d = str3;
                cVar.f33235e.setText(str3);
                ((r2) obj2).d(xc.n.X(str3, new String[]{com.huawei.openalliance.ad.constant.w.aG}, 0, 6), false);
                break;
            case 3:
                p3 p3Var = (p3) obj3;
                cc.n nVar3 = g0.f588c;
                ListWDesc listWDesc = p3Var.f33087b;
                Integer num3 = -1;
                long jLongValue2 = num3.longValue();
                p3.o oVar = new p3.o(listWDesc != null ? new WeakReference(listWDesc) : null, p3Var, obj2);
                if (jLongValue2 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(oVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(oVar, jLongValue2);
                }
                break;
            case 4:
                fg.c cVar2 = (fg.c) obj2;
                JsonReader jsonReader2 = (JsonReader) obj3;
                switch ((String) obj) {
                    case "description":
                        String strE3 = h0.E(new String(Base64.decode(jsonReader2.nextString(), 0), xc.a.f36811b));
                        cVar2.f22869b = strE3 != null ? strE3 : "";
                        break;
                    case "stream_id":
                        cVar2.f22876i = jsonReader2.nextString();
                        break;
                    case "sub_title":
                        String strE4 = h0.E(new String(Base64.decode(jsonReader2.nextString(), 0), xc.a.f36811b));
                        cVar2.f22878l = strE4 != null ? strE4 : "";
                        break;
                    case "end":
                        cVar2.f22875h = ((long) jsonReader2.nextInt()) * 1000;
                        break;
                    case "start":
                        cVar2.f22874g = ((long) jsonReader2.nextInt()) * 1000;
                        break;
                    case "title":
                        String strE5 = h0.E(new String(Base64.decode(jsonReader2.nextString(), 0), xc.a.f36811b));
                        cVar2.f22868a = strE5 != null ? strE5 : "";
                        break;
                    default:
                        jsonReader2.skipValue();
                        break;
                }
                break;
            case 5:
                JsonReader jsonReader3 = (JsonReader) obj3;
                kotlin.jvm.internal.a0 a0Var = (kotlin.jvm.internal.a0) obj2;
                String str4 = (String) obj;
                if (kotlin.jvm.internal.l.a(str4, "user_info")) {
                    cc.n nVar4 = k.f605a;
                    k.d(jsonReader3, new ch.e(a0Var, jsonReader3, str4));
                } else if (kotlin.jvm.internal.l.a(str4, "server_info")) {
                    cc.n nVar5 = k.f605a;
                    k.d(jsonReader3, new s0(a0Var, jsonReader3, str4, 1));
                } else {
                    cc.n nVar6 = g0.f588c;
                    jsonReader3.skipValue();
                }
                break;
            default:
                JsonReader jsonReader4 = (JsonReader) obj3;
                ArrayList arrayList2 = (ArrayList) obj2;
                if (kotlin.jvm.internal.l.a((String) obj, "keys")) {
                    cc.n nVar7 = k.f605a;
                    k.g(jsonReader4, new ah.v(7, jsonReader4, arrayList2));
                } else {
                    jsonReader4.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
