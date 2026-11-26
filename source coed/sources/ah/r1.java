package ah;

import android.text.format.DateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class r1 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1000a;

    public /* synthetic */ r1(int i10) {
        this.f1000a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f1000a;
        int i11 = 25;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                e2.f761a.getClass();
                return i0.l(e2.f765e, null, false, 63);
            case 1:
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (fh.g.b bVar : fh.g.b.W) {
                    String str = bVar.f22945a;
                    if (str != null) {
                        Object arrayList = linkedHashMap.get(str);
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                            linkedHashMap.put(str, arrayList);
                        }
                        ((ArrayList) arrayList).add(bVar);
                    }
                    String str2 = bVar.f22946b;
                    if (str2 != null) {
                        Object arrayList2 = linkedHashMap.get(str2);
                        if (arrayList2 == null) {
                            arrayList2 = new ArrayList();
                            linkedHashMap.put(str2, arrayList2);
                        }
                        ((ArrayList) arrayList2).add(bVar);
                    }
                }
                return linkedHashMap;
            case 2:
                return dc.b0.g(new cc.j(a.f(32590211842048L, strArr), new String[]{a.f(32654636351488L, strArr)}), new cc.j(a.f(32719060860928L, strArr), new String[]{a.f(32753420599296L, strArr)}), new cc.j(a.f(32787780337664L, strArr), new String[]{a.f(32813550141440L, strArr)}), new cc.j(a.f(32847909879808L, strArr), new String[]{a.f(32912334389248L, strArr)}), new cc.j(a.f(32976758898688L, strArr), new String[]{a.f(33041183408128L, strArr)}), new cc.j(a.f(33105607917568L, strArr), new String[]{a.f(33174327394304L, strArr)}), new cc.j(a.f(33225867001856L, strArr), new String[]{a.f(33316061315072L, strArr)}), new cc.j(a.f(33341831118848L, strArr), new String[]{a.f(33436320399360L, strArr)}), new cc.j(a.f(33466385170432L, strArr), new String[]{a.f(33513629810688L, strArr)}), new cc.j(a.f(33543694581760L, strArr), new String[]{a.f(33569464385536L, strArr)}), new cc.j(a.f(33603824123904L, strArr), new String[]{a.f(33633888894976L, strArr)}), new cc.j(a.f(33659658698752L, strArr), new String[]{a.f(33694018437120L, strArr)}), new cc.j(a.f(33724083208192L, strArr), new String[]{a.f(33818572488704L, strArr)}), new cc.j(a.f(33848637259776L, strArr), new String[]{a.f(33938831572992L, strArr), a.f(33968896344064L, strArr)}), new cc.j(a.f(33994666147840L, strArr), new String[]{a.f(34080565493760L, strArr), a.f(34110630264832L, strArr)}), new cc.j(a.f(34149284970496L, strArr), new String[]{a.f(34243774251008L, strArr), a.f(34291018891264L, strArr)}), new cc.j(a.f(34321083662336L, strArr), new String[]{a.f(34376918237184L, strArr)}), new cc.j(a.f(34402688040960L, strArr), new String[]{a.f(34432752812032L, strArr)}), new cc.j(a.f(34458522615808L, strArr), new String[]{a.f(34475702484992L, strArr)}), new cc.j(a.f(34505767256064L, strArr), new String[]{a.f(34522947125248L, strArr), a.f(34587371634688L, strArr)}), new cc.j(a.f(34617436405760L, strArr), new String[]{a.f(34711925686272L, strArr), a.f(34776350195712L, strArr)}), new cc.j(a.f(34806414966784L, strArr), new String[]{a.f(34823594835968L, strArr)}));
            case 3:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                new fh.k().run();
                return cc.r.f5602a;
            case 4:
                return 840;
            case 5:
                return Boolean.FALSE;
            case 6:
                return 1876;
            case 7:
                return kg.e3.values();
            case 8:
                return a.f(153033979723776L, strArr);
            case 9:
                List listAsList = Arrays.asList(50, 45, 40, 35, 30, 25, 20, 15, 10);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap2 = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap2.put(String.valueOf(iIntValue), iIntValue + "%");
                }
                return linkedHashMap2;
            case 10:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return String.valueOf(!DateFormat.is24HourFormat(studio.scillarium.ottnavigator.b.a.a()));
            case 11:
                return new gg.a(92);
            case 12:
                return Arrays.asList(new og.v(a.f(103633265885184L, strArr), a.f(103659035688960L, strArr), 2, new kg.i2(26), 5, null, null, null, null, null, null, 131012), new og.v(a.f(103710575296512L, strArr), a.f(103723460198400L, strArr), 2, new kg.z1(i11), 3, null, null, null, null, null, null, 131012));
            case 13:
                boolean z10 = vh.m1.f35931a;
                return Integer.valueOf(vh.m1.m(170));
            case 14:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_2live);
            case 15:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.column_1_view);
            case 16:
                kg.g3.a aVar = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.S2;
                kg.g3.a.c(aVar, g3Var, Boolean.valueOf(true ^ g3Var.l(true)));
                return cc.r.f5602a;
            case 17:
                boolean z11 = vh.m1.f35931a;
                return Integer.valueOf(vh.m1.m(150));
            case 18:
                return a.f(45603962748928L, strArr);
            case 19:
                return a.f(17583596109824L, strArr);
            default:
                return a.f(16973710753792L, strArr);
        }
    }
}
