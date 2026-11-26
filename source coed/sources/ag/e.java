package ag;

import ah.e2;
import ah.i0;
import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.util.JsonReader;
import android.util.JsonToken;
import android.util.LruCache;
import androidx.fragment.app.FragmentActivity;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.HashMap;
import java.util.LinkedHashMap;
import oh.n2;
import oh.s2;
import sh.a3;
import sh.p3;
import studio.scillarium.ottnavigator.R;
import vg.e1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f574a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f576c;

    public /* synthetic */ e(int i10, Object obj, Object obj2) {
        this.f574a = i10;
        this.f575b = obj;
        this.f576c = obj2;
    }

    public /* synthetic */ e(JsonReader jsonReader, HashMap map) {
        this.f574a = 5;
        this.f576c = jsonReader;
        this.f575b = map;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:49:0x010b  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f574a;
        String strNextString = "1";
        boolean z10 = true;
        s2.a aVar = null;
        String[] strArr = xa.k.f36809a;
        int i11 = 0;
        Object obj2 = this.f576c;
        Object obj3 = this.f575b;
        switch (i10) {
            case 0:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj3;
                JsonReader jsonReader = (JsonReader) obj2;
                String str = (String) obj;
                JsonToken jsonTokenPeek = jsonReader.peek();
                if ((jsonTokenPeek != null ? k.a.f606a[jsonTokenPeek.ordinal()] : -1) != 1) {
                    strNextString = jsonReader.nextString();
                } else if (!jsonReader.nextBoolean()) {
                    strNextString = "0";
                }
                linkedHashMap.put(str, strNextString);
                return cc.r.f5602a;
            case 1:
                kg.k kVar = (kg.k) obj2;
                String str2 = (String) obj;
                ah.a.f(148781962100736L, strArr);
                if (kotlin.jvm.internal.l.a(str2, (String) obj3)) {
                    new kg.l().a(kVar.f26826a, null);
                } else {
                    z10 = false;
                }
                return Boolean.valueOf(z10);
            case 2:
                s2 s2Var = (s2) obj3;
                String str3 = (String) obj2;
                String strE = (String) obj;
                ah.a.f(121500329836544L, strArr);
                ah.a.f(11901354377216L, strArr);
                if (!xc.n.y(strE, ah.a.f(11918534246400L, strArr), false)) {
                    strE = androidx.appcompat.widget.y.e(et.f14871a, strE);
                }
                Uri uri = Uri.parse(strE);
                s2.a aVar2 = s2Var.V;
                if (aVar2 == null) {
                    ah.a.f(121508919771136L, strArr);
                    aVar2 = null;
                }
                aVar2.f30605b.setText(xc.n.l0(xc.n.i0(str3, ah.a.f(121517509705728L, strArr))).toString());
                s2.a aVar3 = s2Var.V;
                if (aVar3 == null) {
                    ah.a.f(121560459378688L, strArr);
                } else {
                    aVar = aVar3;
                }
                aVar.f30611h.setText(uri.getQueryParameter(ah.a.f(121569049313280L, strArr)));
                return cc.r.f5602a;
            case 3:
                s2 s2Var2 = (s2) obj3;
                s2.a aVar4 = (s2.a) obj2;
                ah.a.f(135725261520896L, strArr);
                og.v vVar = s2Var2.W;
                if (vVar == null) {
                    ah.a.f(135738146422784L, strArr);
                    vVar = null;
                }
                String string = vVar.f30100i.get(ah.a.f(135755326291968L, strArr));
                if (string == null) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_pass);
                    ah.a.f(135781096095744L, strArr);
                }
                a3 a3Var = new a3(string, false, null, 6);
                a3.p(a3Var, aVar4.f30609f.getText(), 2);
                FragmentActivity fragmentActivityK = s2Var2.K();
                ah.a.f(135845520605184L, strArr);
                a3Var.q(fragmentActivityK, null, new n2(i11, aVar4, s2Var2));
                return cc.r.f5602a;
            case 4:
                ng.c cVar = (ng.c) obj2;
                ng.e eVar = (ng.e) obj;
                LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
                p3.a.a();
                pc.p<ng.c, ng.e, cc.r> pVar = ((p3) obj3).f33089d;
                e2.f761a.getClass();
                pVar.invoke(i0.l(e2.f765e, cVar, false, 54).contains(eVar) ? cVar : null, eVar);
                return cc.r.f5602a;
            case 5:
                JsonReader jsonReader2 = (JsonReader) obj2;
                HashMap map = (HashMap) obj3;
                String str4 = (String) obj;
                ah.a.f(67817533603840L, strArr);
                JsonToken jsonTokenPeek2 = jsonReader2.peek();
                int i12 = jsonTokenPeek2 != null ? vg.g0.a.f35656a[jsonTokenPeek2.ordinal()] : -1;
                if (i12 == 1 || i12 == 2) {
                    map.put(str4, jsonReader2.nextString());
                } else {
                    cc.n nVar = g0.f588c;
                    xa.k.a(67839008440320L);
                    jsonReader2.skipValue();
                }
                return cc.r.f5602a;
            case 6:
                e1.a aVar5 = (e1.a) obj3;
                JsonReader jsonReader3 = (JsonReader) obj2;
                switch ((String) obj) {
                    case "direct_source":
                        aVar5.f35614i = h0.E(jsonReader3.nextString());
                        break;
                    case "stream_id":
                        aVar5.f35607b = jsonReader3.nextInt();
                        break;
                    case "name":
                        aVar5.f35606a = jsonReader3.nextString();
                        break;
                    case "is_adult":
                        aVar5.f35613h = kotlin.jvm.internal.l.a(jsonReader3.nextString(), "1");
                        break;
                    case "tv_archive_duration":
                        aVar5.f35612g = jsonReader3.nextInt();
                        break;
                    case "category_id":
                        aVar5.f35610e = jsonReader3.nextString();
                        break;
                    case "epg_channel_id":
                        aVar5.f35609d = jsonReader3.nextString();
                        break;
                    case "stream_icon":
                        aVar5.f35608c = jsonReader3.nextString();
                        break;
                    case "stream_type":
                        aVar5.j = h0.E(jsonReader3.nextString());
                        break;
                    case "tv_archive":
                        aVar5.f35611f = jsonReader3.nextInt();
                        break;
                    default:
                        jsonReader3.skipValue();
                        break;
                }
                return cc.r.f5602a;
            default:
                Activity activity = (Activity) obj2;
                Intent intent = new Intent("android.intent.action.SENDTO");
                intent.setData(Uri.parse("mailto:"));
                intent.putExtra("android.intent.extra.EMAIL", new String[]{kg.a.f26495b});
                intent.putExtra("android.intent.extra.SUBJECT", (String) obj3);
                intent.putExtra("android.intent.extra.TEXT", (String) obj);
                try {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    activity.startActivity(Intent.createChooser(intent, studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_help_contact_via_email)));
                    break;
                } catch (Exception unused) {
                }
                return cc.r.f5602a;
        }
    }
}
