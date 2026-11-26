package jg;

import android.text.Html;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class n1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25735a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f25736b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f25737c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Serializable f25738d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Serializable f25739e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ Serializable f25740f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ Serializable f25741g;

    public /* synthetic */ n1(ArrayList arrayList, xg.g gVar, xg.a aVar, kotlin.jvm.internal.z zVar, kotlin.jvm.internal.z zVar2, kotlin.jvm.internal.w wVar, kotlin.jvm.internal.w wVar2) {
        this.f25736b = arrayList;
        this.f25737c = aVar;
        this.f25738d = zVar;
        this.f25739e = zVar2;
        this.f25740f = wVar;
        this.f25741g = wVar2;
    }

    public /* synthetic */ n1(studio.scillarium.ottnavigator.f.a aVar, String str, Integer num, Integer num2, String str2, Integer num3) {
        this.f25736b = aVar;
        this.f25737c = str;
        this.f25739e = num;
        this.f25740f = num2;
        this.f25738d = str2;
        this.f25741g = num3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        Integer numN;
        String string;
        Object objFromHtml;
        int i10 = this.f25735a;
        Serializable serializable = this.f25741g;
        Serializable serializable2 = this.f25740f;
        Serializable serializable3 = this.f25739e;
        Serializable serializable4 = this.f25738d;
        Object obj2 = this.f25737c;
        Object obj3 = this.f25736b;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.f.a aVar = (studio.scillarium.ottnavigator.f.a) obj3;
                String str = (String) obj2;
                Integer num = (Integer) serializable3;
                Integer num2 = (Integer) serializable2;
                String str2 = (String) serializable4;
                Integer num3 = (Integer) serializable;
                jh.j jVar = (jh.j) obj;
                if (aVar.f33567f == null && kotlin.jvm.internal.l.a(str, jVar.f25967c.f22868a)) {
                    int i11 = jVar.f25967c.j;
                    if (num != null && num.intValue() == i11) {
                        int i12 = jVar.f25967c.f22877k;
                        if (num2 != null && num2.intValue() == i12 && kotlin.jvm.internal.l.a(str2, jVar.f25967c.f22878l)) {
                            int i13 = jVar.f25967c.f22879m;
                            if (num3 != null && num3.intValue() == i13) {
                                cc.n nVar = ag.g0.f588c;
                                aVar.f33567f = jVar;
                            }
                        }
                    }
                }
                break;
            default:
                ArrayList arrayList = (ArrayList) obj3;
                xg.a aVar2 = (xg.a) obj2;
                kotlin.jvm.internal.z zVar = (kotlin.jvm.internal.z) serializable4;
                kotlin.jvm.internal.z zVar2 = (kotlin.jvm.internal.z) serializable3;
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) serializable2;
                kotlin.jvm.internal.w wVar2 = (kotlin.jvm.internal.w) serializable;
                String str3 = (String) obj;
                if (xc.n.J(str3)) {
                    if (!arrayList.isEmpty()) {
                        aVar2.invoke(Long.valueOf(zVar.f27030a), Long.valueOf(zVar2.f27030a), xg.g.d(arrayList));
                    }
                    wVar.f27027a = true;
                    arrayList.clear();
                    zVar.f27030a = 0L;
                    zVar2.f27030a = 0L;
                } else if (wVar.f27027a) {
                    wVar.f27027a = false;
                    wVar2.f27027a = true;
                } else if (wVar2.f27027a) {
                    wVar2.f27027a = false;
                    List listX = xc.n.X(str3, new String[]{"-->"}, 0, 6);
                    ArrayList arrayList2 = new ArrayList(dc.m.O(listX));
                    Iterator it = listX.iterator();
                    while (it.hasNext()) {
                        arrayList2.add(xc.n.l0((String) it.next()).toString());
                    }
                    String str4 = (String) arrayList2.get(0);
                    String str5 = (String) arrayList2.get(1);
                    zVar.f27030a = xg.g.c(str4);
                    zVar2.f27030a = xg.g.c(str5);
                } else {
                    String string2 = xc.n.l0(str3).toString();
                    if (xc.l.w(string2, "{\\a", false)) {
                        numN = xc.k.n(10, xc.n.h0(xc.n.d0(string2, "{\\a"), '}'));
                        if (numN != null) {
                            string = string2;
                            string = xc.n.l0(xc.n.c0('}', string2, string2)).toString();
                        }
                    } else {
                        numN = null;
                        string = string2;
                    }
                    string = string2;
                    if (xc.n.z(string, '<') || xc.n.z(string, '&')) {
                        objFromHtml = string;
                        objFromHtml = Html.fromHtml(string);
                    }
                    objFromHtml = string;
                    arrayList.add(new cc.j(objFromHtml, numN));
                }
                break;
        }
        return cc.r.f5602a;
    }
}
