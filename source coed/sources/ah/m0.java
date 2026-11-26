package ah;

import android.net.ConnectivityManager;
import android.util.SparseArray;
import defpackage.nl;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class m0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f891a;

    public /* synthetic */ m0(int i10) {
        this.f891a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:105:0x0ee2 A[Catch: Exception -> 0x0f63, TRY_LEAVE, TryCatch #0 {Exception -> 0x0f63, blocks: (B:102:0x0eb8, B:103:0x0edc, B:105:0x0ee2, B:106:0x0ee8, B:108:0x0ef7, B:110:0x0eff, B:112:0x0f1d, B:114:0x0f38, B:117:0x0f55, B:118:0x0f58), top: B:139:0x0eb8 }] */
    /* JADX WARN: Code duplicated, block: B:110:0x0eff A[Catch: Exception -> 0x0f63, TryCatch #0 {Exception -> 0x0f63, blocks: (B:102:0x0eb8, B:103:0x0edc, B:105:0x0ee2, B:106:0x0ee8, B:108:0x0ef7, B:110:0x0eff, B:112:0x0f1d, B:114:0x0f38, B:117:0x0f55, B:118:0x0f58), top: B:139:0x0eb8 }] */
    /* JADX WARN: Code duplicated, block: B:112:0x0f1d A[Catch: Exception -> 0x0f63, TryCatch #0 {Exception -> 0x0f63, blocks: (B:102:0x0eb8, B:103:0x0edc, B:105:0x0ee2, B:106:0x0ee8, B:108:0x0ef7, B:110:0x0eff, B:112:0x0f1d, B:114:0x0f38, B:117:0x0f55, B:118:0x0f58), top: B:139:0x0eb8 }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0f38 A[Catch: Exception -> 0x0f63, TryCatch #0 {Exception -> 0x0f63, blocks: (B:102:0x0eb8, B:103:0x0edc, B:105:0x0ee2, B:106:0x0ee8, B:108:0x0ef7, B:110:0x0eff, B:112:0x0f1d, B:114:0x0f38, B:117:0x0f55, B:118:0x0f58), top: B:139:0x0eb8 }] */
    /* JADX WARN: Code duplicated, block: B:117:0x0f55 A[Catch: Exception -> 0x0f63, LOOP:4: B:109:0x0efd->B:117:0x0f55, LOOP_END, TryCatch #0 {Exception -> 0x0f63, blocks: (B:102:0x0eb8, B:103:0x0edc, B:105:0x0ee2, B:106:0x0ee8, B:108:0x0ef7, B:110:0x0eff, B:112:0x0f1d, B:114:0x0f38, B:117:0x0f55, B:118:0x0f58), top: B:139:0x0eb8 }] */
    /* JADX WARN: Code duplicated, block: B:149:0x0e3d A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:151:0x0e54 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:? A[LOOP:2: B:84:0x0e41->B:163:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:164:0x0ef7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:166:0x0f58 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:167:0x0f54 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:168:0x0f6d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:169:0x0f58 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x0e32  */
    /* JADX WARN: Code duplicated, block: B:86:0x0e47  */
    /* JADX WARN: Failed to find 'out' block for switch in B:65:0x0db8. Please report as an issue. */
    @Override // pc.a
    public final Object invoke() {
        Iterator it;
        Method[] declaredMethods;
        int length;
        int i10;
        Method method;
        String name;
        String name2;
        String name3;
        String lowerCase;
        List listAsList;
        Iterator it2;
        og.v vVar;
        int i11 = this.f891a;
        int i12 = 26;
        int i13 = 27;
        int i14 = 10;
        int i15 = 29;
        int i16 = 28;
        int i17 = 16;
        int i18 = 3;
        int i19 = 0;
        String[] strArr = xa.k.f36809a;
        switch (i11) {
            case 0:
                return Arrays.asList("18+", "(18+)", "+18");
            case 1:
                return new fh.j();
            case 2:
                return new bh.c();
            case 3:
                return new ag.x(new a3(2));
            case 4:
                String[] strArr2 = xa.h.f36806a;
                return Arrays.asList(a.f(2409476653056L, strArr2), a.f(2456721293312L, strArr2), a.f(2473901162496L, strArr2));
            case 5:
                return new HashMap(200);
            case 6:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                ClassLoader classLoader = a.class.getClassLoader();
                while (true) {
                    if (classLoader != null) {
                        String name4 = classLoader.getClass().getName();
                        classLoader = classLoader.getParent();
                        switch (name4.hashCode()) {
                            case -2041564466:
                                if (name4.equals(a.f(21620865368064L, strArr))) {
                                    continue;
                                } else {
                                    lowerCase = name4.toLowerCase(Locale.ROOT);
                                    a.f(21857088569344L, strArr);
                                    listAsList = Arrays.asList(a.f(21930103013376L, strArr), a.f(21960167784448L, strArr), a.f(22016002359296L, strArr));
                                    if ((listAsList instanceof Collection) || !listAsList.isEmpty()) {
                                        it2 = listAsList.iterator();
                                        while (it2.hasNext()) {
                                            if (xc.n.y(lowerCase, (String) it2.next(), false)) {
                                                cc.n nVar = ag.g0.f588c;
                                                xa.k.a(22046067130368L);
                                                break;
                                            }
                                        }
                                    }
                                }
                                break;
                            case -1352644364:
                                if (name4.equals(a.f(21461951578112L, strArr))) {
                                    continue;
                                } else {
                                    lowerCase = name4.toLowerCase(Locale.ROOT);
                                    a.f(21857088569344L, strArr);
                                    listAsList = Arrays.asList(a.f(21930103013376L, strArr), a.f(21960167784448L, strArr), a.f(22016002359296L, strArr));
                                    if (listAsList instanceof Collection) {
                                    }
                                    it2 = listAsList.iterator();
                                    while (it2.hasNext()) {
                                        if (xc.n.y(lowerCase, (String) it2.next(), false)) {
                                            cc.n nVar2 = ag.g0.f588c;
                                            xa.k.a(22046067130368L);
                                            break;
                                        }
                                    }
                                }
                                break;
                            case -334801531:
                                if (name4.equals(a.f(21745419419648L, strArr))) {
                                    continue;
                                } else {
                                    lowerCase = name4.toLowerCase(Locale.ROOT);
                                    a.f(21857088569344L, strArr);
                                    listAsList = Arrays.asList(a.f(21930103013376L, strArr), a.f(21960167784448L, strArr), a.f(22016002359296L, strArr));
                                    if (listAsList instanceof Collection) {
                                    }
                                    it2 = listAsList.iterator();
                                    while (it2.hasNext()) {
                                        if (xc.n.y(lowerCase, (String) it2.next(), false)) {
                                            cc.n nVar3 = ag.g0.f588c;
                                            xa.k.a(22046067130368L);
                                            break;
                                        }
                                    }
                                }
                                break;
                            case 1660782028:
                                if (name4.equals(a.f(21333102559232L, strArr))) {
                                    continue;
                                } else {
                                    lowerCase = name4.toLowerCase(Locale.ROOT);
                                    a.f(21857088569344L, strArr);
                                    listAsList = Arrays.asList(a.f(21930103013376L, strArr), a.f(21960167784448L, strArr), a.f(22016002359296L, strArr));
                                    if (listAsList instanceof Collection) {
                                    }
                                    it2 = listAsList.iterator();
                                    while (it2.hasNext()) {
                                        if (xc.n.y(lowerCase, (String) it2.next(), false)) {
                                            cc.n nVar4 = ag.g0.f588c;
                                            xa.k.a(22046067130368L);
                                            break;
                                        }
                                    }
                                }
                                break;
                            default:
                                lowerCase = name4.toLowerCase(Locale.ROOT);
                                a.f(21857088569344L, strArr);
                                listAsList = Arrays.asList(a.f(21930103013376L, strArr), a.f(21960167784448L, strArr), a.f(22016002359296L, strArr));
                                if (listAsList instanceof Collection) {
                                }
                                it2 = listAsList.iterator();
                                while (it2.hasNext()) {
                                    if (xc.n.y(lowerCase, (String) it2.next(), false)) {
                                        cc.n nVar5 = ag.g0.f588c;
                                        xa.k.a(22046067130368L);
                                        break;
                                    }
                                }
                                break;
                        }
                        return cc.r.f5602a;
                    }
                    List listAsList2 = Arrays.asList(studio.scillarium.ottnavigator.b.class, e2.class, vh.h1.class);
                    ClassLoader classLoader2 = ((Class) listAsList2.get(0)).getClassLoader();
                    List list = listAsList2;
                    if ((list instanceof Collection) && list.isEmpty()) {
                        it = Arrays.asList(a.f(22140556410880L, strArr), a.f(22295175233536L, strArr), a.f(22398254448640L, strArr)).iterator();
                        while (true) {
                            if (it.hasNext()) {
                                declaredMethods = studio.scillarium.ottnavigator.b.class.getDeclaredMethods();
                                length = declaredMethods.length;
                                i10 = 0;
                                while (true) {
                                    if (i10 < length) {
                                        ag.x<SparseArray<String>> xVar = lg.a.f27900a;
                                        if (nl.f29247a.f()) {
                                            break;
                                        }
                                    } else {
                                        method = declaredMethods[i10];
                                        name = method.getName();
                                        a.f(22604412878848L, strArr);
                                        if (!xc.l.w(name, a.f(22660247453696L, strArr), false)) {
                                            name2 = method.getName();
                                            a.f(22686017257472L, strArr);
                                            if (!xc.l.w(name2, a.f(22741851832320L, strArr), false)) {
                                                name3 = method.getName();
                                                a.f(22767621636096L, strArr);
                                                if (xc.n.y(name3, a.f(22823456210944L, strArr), true)) {
                                                    i10++;
                                                }
                                            }
                                        }
                                        cc.n nVar6 = ag.g0.f588c;
                                        xa.k.a(22844931047424L);
                                        break;
                                    }
                                }
                            } else {
                                Class.forName((String) it.next());
                                cc.n nVar7 = ag.g0.f588c;
                                xa.k.a(22557168238592L);
                                break;
                                break;
                            }
                        }
                    } else {
                        Iterator it3 = list.iterator();
                        while (true) {
                            if (!it3.hasNext()) {
                                try {
                                    it = Arrays.asList(a.f(22140556410880L, strArr), a.f(22295175233536L, strArr), a.f(22398254448640L, strArr)).iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            declaredMethods = studio.scillarium.ottnavigator.b.class.getDeclaredMethods();
                                            length = declaredMethods.length;
                                            i10 = 0;
                                            while (true) {
                                                if (i10 < length) {
                                                    ag.x<SparseArray<String>> xVar2 = lg.a.f27900a;
                                                    if (nl.f29247a.f()) {
                                                        break;
                                                    }
                                                } else {
                                                    method = declaredMethods[i10];
                                                    name = method.getName();
                                                    a.f(22604412878848L, strArr);
                                                    if (!xc.l.w(name, a.f(22660247453696L, strArr), false)) {
                                                        name2 = method.getName();
                                                        a.f(22686017257472L, strArr);
                                                        if (!xc.l.w(name2, a.f(22741851832320L, strArr), false)) {
                                                            name3 = method.getName();
                                                            a.f(22767621636096L, strArr);
                                                            if (xc.n.y(name3, a.f(22823456210944L, strArr), true)) {
                                                                i10++;
                                                            }
                                                        }
                                                    }
                                                    cc.n nVar8 = ag.g0.f588c;
                                                    xa.k.a(22844931047424L);
                                                    break;
                                                }
                                            }
                                        } else {
                                            try {
                                                Class.forName((String) it.next());
                                                cc.n nVar9 = ag.g0.f588c;
                                                xa.k.a(22557168238592L);
                                                break;
                                            } catch (ClassNotFoundException unused) {
                                            }
                                        }
                                    }
                                } catch (Exception unused2) {
                                    cc.n nVar10 = ag.g0.f588c;
                                    xa.k.a(22892175687680L);
                                }
                            } else if (((Class) it3.next()).getClassLoader() != classLoader2) {
                                cc.n nVar11 = ag.g0.f588c;
                                xa.k.a(22093311770624L);
                                break;
                            }
                        }
                    }
                    return cc.r.f5602a;
                }
                cc.n nVar12 = ag.g0.f588c;
                xa.k.a(28016071671808L);
                e2.f761a.getClass();
                e2.g();
                return cc.r.f5602a;
            case 7:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_exit);
            case 8:
                return 528;
            case 9:
                return Arrays.asList(new kg.d3(R.style.Palette_BlueGray, a.f(187183264694272L, strArr), -1, a.f(187196149596160L, strArr)), new kg.d3(R.style.Palette_BlueGrayGlass, a.f(187239099269120L, strArr), 0, a.f(187247689203712L, strArr)), new kg.d3(R.style.Palette_BlueGrayTransparent, a.f(187290638876672L, strArr), 1, a.f(187307818745856L, strArr)), new kg.d3(R.style.Palette_Purple, a.f(187350768418816L, strArr), -1, a.f(187359358353408L, strArr)), new kg.d3(R.style.Palette_DeepPurple, a.f(187389423124480L, strArr), -1, a.f(187398013059072L, strArr)), new kg.d3(R.style.Palette_LightBlue, a.f(187449552666624L, strArr), -1, a.f(187458142601216L, strArr)), new kg.d3(R.style.Palette_Cyan, a.f(187505387241472L, strArr), -1, a.f(187513977176064L, strArr)), new kg.d3(R.style.Palette_Teal, a.f(187535452012544L, strArr), -1, a.f(187544041947136L, strArr)), new kg.d3(R.style.Palette_Green, a.f(187565516783616L, strArr), -1, a.f(187574106718208L, strArr)), new kg.d3(R.style.Palette_Dark, a.f(187599876521984L, strArr), -1, a.f(187621351358464L, strArr)), new kg.d3(R.style.Palette_Brown, a.f(187642826194944L, strArr), -1, a.f(187651416129536L, strArr)), new kg.d3(R.style.Palette_Gray, a.f(187677185933312L, strArr), -1, a.f(187690070835200L, strArr)), new kg.d3(R.style.Palette_Pink, a.f(187711545671680L, strArr), -1, a.f(187733020508160L, strArr)), new kg.d3(R.style.Palette_Red, a.f(187754495344640L, strArr), -1, a.f(187771675213824L, strArr)), new kg.d3(R.style.Palette_Lime, a.f(187788855083008L, strArr), -1, a.f(187810329919488L, strArr)), new kg.d3(R.style.Palette_TealGlass, a.f(187831804755968L, strArr), 0, a.f(187861869527040L, strArr)), new kg.d3(R.style.Palette_DarkGlass, a.f(187883344363520L, strArr), 0, a.f(187913409134592L, strArr)), new kg.d3(R.style.Palette_SoilCarmineGlass, a.f(187934883971072L, strArr), 0, a.f(187973538676736L, strArr)), new kg.d3(R.style.Palette_BlueMintGlass, a.f(188029373251584L, strArr), 0, a.f(188068027957248L, strArr)), new kg.d3(R.style.Palette_Contrast, a.f(188110977630208L, strArr), -1, a.f(188149632335872L, strArr)), new kg.d3(R.style.Palette_NavyGlass, a.f(188188287041536L, strArr), 0, a.f(188218351812608L, strArr)), new kg.d3(R.style.Palette_ForestGreenGlass, a.f(188239826649088L, strArr), 0, a.f(188274186387456L, strArr)), new kg.d3(R.style.Palette_TealTransparent, a.f(188330020962304L, strArr), 1, a.f(188364380700672L, strArr)), new kg.d3(R.style.Palette_DarkTransparent, a.f(188385855537152L, strArr), 1, a.f(188420215275520L, strArr)), new kg.d3(R.style.Palette_MilkChoko, a.f(188441690112000L, strArr), -1, a.f(188476049850368L, strArr)), new kg.d3(R.style.Palette_MilkChokoGlass, a.f(188540474359808L, strArr), 0, a.f(188574834098176L, strArr)), new kg.d3(R.style.Palette_MilkChokoTransparent, a.f(188639258607616L, strArr), 1, a.f(188673618345984L, strArr)), new kg.d3(R.style.Palette_SolarinHas, a.f(188738042855424L, strArr), -1, a.f(188772402593792L, strArr)), new kg.d3(R.style.Palette_SolarinHasGlass, a.f(188823942201344L, strArr), 0, a.f(188858301939712L, strArr)), new kg.d3(R.style.Palette_SolarinHasTransparent, a.f(188909841547264L, strArr), 1, a.f(188944201285632L, strArr)), new kg.d3(R.style.Palette_CharcoalSienna, a.f(188995740893184L, strArr), -1, a.f(189030100631552L, strArr)), new kg.d3(R.style.Palette_CharcoalSiennaGlass, a.f(189098820108288L, strArr), 0, a.f(189133179846656L, strArr)), new kg.d3(R.style.Palette_CharcoalSiennaTransparent, a.f(189201899323392L, strArr), 1, a.f(189236259061760L, strArr)), new kg.d3(R.style.Palette_MyrtleGreen, a.f(189304978538496L, strArr), -1, a.f(189339338276864L, strArr)), new kg.d3(R.style.Palette_MyrtleGreenGlass, a.f(189395172851712L, strArr), 0, a.f(189429532590080L, strArr)), new kg.d3(R.style.Palette_MyrtleGreenTransparent, a.f(189485367164928L, strArr), 1, a.f(189519726903296L, strArr)), new kg.d3(R.style.Palette_VividBlues, a.f(189575561478144L, strArr), -1, a.f(189609921216512L, strArr)), new kg.d3(R.style.Palette_VividBluesGlass, a.f(189661460824064L, strArr), 0, a.f(189695820562432L, strArr)), new kg.d3(R.style.Palette_VividBluesTransparent, a.f(189747360169984L, strArr), 1, a.f(189781719908352L, strArr)), new kg.d3(R.style.Palette_ModernContrast, a.f(189833259515904L, strArr), -1, a.f(189867619254272L, strArr)), new kg.d3(R.style.Palette_ModernContrastGlass, a.f(189936338731008L, strArr), 0, a.f(189970698469376L, strArr)), new kg.d3(R.style.Palette_ModernContrastTransparent, a.f(190039417946112L, strArr), 1, a.f(190073777684480L, strArr)), new kg.d3(R.style.Palette_PaleNature, a.f(190142497161216L, strArr), -1, a.f(190176856899584L, strArr)), new kg.d3(R.style.Palette_PaleNatureGlass, a.f(190228396507136L, strArr), 0, a.f(190262756245504L, strArr)), new kg.d3(R.style.Palette_PaleNatureTransparent, a.f(190314295853056L, strArr), 1, a.f(190348655591424L, strArr)), new kg.d3(R.style.Palette_EclecticShades, a.f(190400195198976L, strArr), -1, a.f(190434554937344L, strArr)), new kg.d3(R.style.Palette_EclecticShadesGlass, a.f(190503274414080L, strArr), 0, a.f(190537634152448L, strArr)), new kg.d3(R.style.Palette_EclecticShadesTransparent, a.f(190606353629184L, strArr), 1, a.f(190640713367552L, strArr)), new kg.d3(R.style.Palette_Brilax, a.f(190709432844288L, strArr), -1, a.f(190743792582656L, strArr)), new kg.d3(R.style.Palette_BrilaxGlass, a.f(190773857353728L, strArr), 0, a.f(190808217092096L, strArr)), new kg.d3(R.style.Palette_BrilaxTransparent, a.f(190838281863168L, strArr), 1, a.f(190872641601536L, strArr)), new kg.d3(R.style.Palette_RedClay, a.f(190902706372608L, strArr), -1, a.f(190937066110976L, strArr)), new kg.d3(R.style.Palette_RedClayGlass, a.f(190975720816640L, strArr), 0, a.f(191010080555008L, strArr)), new kg.d3(R.style.Palette_RedClayTransparent, a.f(191048735260672L, strArr), 1, a.f(191083094999040L, strArr)), new kg.d3(R.style.Palette_IcelandBeauty, a.f(191121749704704L, strArr), -1, a.f(191156109443072L, strArr)), new kg.d3(R.style.Palette_IcelandBeautyGlass, a.f(191220533952512L, strArr), 0, a.f(191254893690880L, strArr)), new kg.d3(R.style.Palette_IcelandBeautyTransparent, a.f(191319318200320L, strArr), 1, a.f(191353677938688L, strArr)), new kg.d3(R.style.Palette_WateryGreen, a.f(191418102448128L, strArr), -1, a.f(191452462186496L, strArr)), new kg.d3(R.style.Palette_WateryGreenGlass, a.f(191508296761344L, strArr), 0, a.f(191542656499712L, strArr)), new kg.d3(R.style.Palette_WateryGreenTransparent, a.f(191598491074560L, strArr), 1, a.f(191632850812928L, strArr)), new kg.d3(R.style.Palette_Vermautumn, a.f(191688685387776L, strArr), -1, a.f(191723045126144L, strArr)), new kg.d3(R.style.Palette_VermautumnGlass, a.f(191770289766400L, strArr), 0, a.f(191804649504768L, strArr)), new kg.d3(R.style.Palette_VermautumnTransparent, a.f(191851894145024L, strArr), 1, a.f(191886253883392L, strArr)), new kg.d3(R.style.Palette_Latte, a.f(191933498523648L, strArr), -1, a.f(191963563294720L, strArr)), new kg.d3(R.style.Palette_LatteGlass, a.f(191989333098496L, strArr), 0, a.f(192019397869568L, strArr)), new kg.d3(R.style.Palette_LatteTransparent, a.f(192045167673344L, strArr), 1, a.f(192075232444416L, strArr)), new kg.d3(R.style.Palette_BerryBlues, a.f(192101002248192L, strArr), -1, a.f(192135361986560L, strArr)), new kg.d3(R.style.Palette_BerryBluesGlass, a.f(192186901594112L, strArr), 0, a.f(192221261332480L, strArr)), new kg.d3(R.style.Palette_BerryBluesTransparent, a.f(192272800940032L, strArr), 1, a.f(192307160678400L, strArr)), new kg.d3(R.style.Palette_SpaSerene, a.f(192358700285952L, strArr), -1, a.f(192393060024320L, strArr)), new kg.d3(R.style.Palette_SpaSereneGlass, a.f(192440304664576L, strArr), 0, a.f(192474664402944L, strArr)), new kg.d3(R.style.Palette_SpaSereneTransparent, a.f(192521909043200L, strArr), 1, a.f(192556268781568L, strArr)), new kg.d3(R.style.Palette_Browny, a.f(192603513421824L, strArr), -1, a.f(192637873160192L, strArr)), new kg.d3(R.style.Palette_BrownyGlass, a.f(192667937931264L, strArr), 0, a.f(192702297669632L, strArr)), new kg.d3(R.style.Palette_BrownyTransparent, a.f(192732362440704L, strArr), 1, a.f(192766722179072L, strArr)), new kg.d3(R.style.Palette_FruitGarden, a.f(192796786950144L, strArr), -1, a.f(192831146688512L, strArr)), new kg.d3(R.style.Palette_FruitGardenGlass, a.f(192886981263360L, strArr), 0, a.f(192921341001728L, strArr)), new kg.d3(R.style.Palette_FruitGardenTransparent, a.f(192977175576576L, strArr), 1, a.f(193011535314944L, strArr)), new kg.d3(R.style.Palette_Jhabby, a.f(193067369889792L, strArr), -1, a.f(193101729628160L, strArr)), new kg.d3(R.style.Palette_JhabbyGlass, a.f(193131794399232L, strArr), 0, a.f(193166154137600L, strArr)), new kg.d3(R.style.Palette_JhabbyTransparent, a.f(193196218908672L, strArr), 1, a.f(193230578647040L, strArr)));
            case 10:
                return a.f(152986735083520L, strArr);
            case 11:
                cc.n nVar13 = vh.p.f35950a;
                if (vh.p.j()) {
                    return a.f(152703267241984L, strArr);
                }
                return vh.p.k() ? a.f(152720447111168L, strArr) : a.f(152737626980352L, strArr);
            case 12:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                a.f(159643934392320L, strArr);
                return string;
            case 13:
                String str = studio.scillarium.ottnavigator.b.f33463h.get(a.f(113550345371648L, strArr));
                if (str != null) {
                    return str;
                }
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
                a.f(113576115175424L, strArr);
                return string2;
            case 14:
                return studio.scillarium.ottnavigator.c.b.f33495n.f33498a.invoke();
            case 15:
                sc.d.f32657a.getClass();
                return new ag.a0(ag.h0.r(Integer.valueOf(sc.d.f32658b.t(7, 21))));
            case 16:
                return dc.s.A0(((Map) og.k.f30046a.getValue()).keySet());
            case 17:
                og.v vVar2 = new og.v("_playlist", null, 0, new kg.a2(i16), 1, null, null, null, null, null, null, 131018);
                if (kg.a.f26494a) {
                    og.a0 a0Var = og.a0.f29882a;
                    vVar = new og.v(lg.a.a(82), null, 0, new og.p(i18), 16, null, null, null, null, null, null, 131018);
                } else {
                    vVar = null;
                }
                og.v vVar3 = new og.v("_ottporg", null, 0, new og.y(i19), 5, null, null, null, null, null, null, 131018);
                cc.n nVar14 = vh.f1.f35850e;
                String str2 = (String) nVar14.getValue();
                cc.n nVar15 = vh.f1.f35853h;
                ArrayList arrayListV = dc.k.v(new og.v[]{vVar2, vVar, vVar3, new og.v("_xc", str2, 0, new kg.f2(i15), 11, new String[]{"v2", "v1"}, new String[]{"2", "1"}, Collections.singletonMap("server", nVar15.getValue()), null, null, null, 128780), new og.v("_stalker", (String) vh.f1.f35865v.getValue(), 0, new og.z(i19), 35, null, null, null, null, null, new bg.c(i14), 65484), new og.v("_stalkermac", (String) vh.f1.f35852g.getValue(), 0, new kg.h2(i13), 33, null, null, null, null, null, new q0(i17), 65484), new og.v("_xc1", nVar14.getValue() + " v1", 0, new og.w(i19), 11, new String[]{"v2", "v1"}, new String[]{"2", "1"}, Collections.singletonMap("server", nVar15.getValue()), null, null, null, 128780), new og.v("vportal", "vportal", 32768, new kg.j2(i12), 1, null, null, null, null, null, null, 131012), new og.v("_ms", (String) vh.f1.f35851f.getValue(), 0, new og.q(2), 3, null, null, null, null, null, null, 131020)});
                int iC = dc.a0.c(dc.m.O(arrayListV));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                int size = arrayListV.size();
                while (i19 < size) {
                    Object obj = arrayListV.get(i19);
                    i19++;
                    linkedHashMap.put(((og.v) obj).f30092a, obj);
                }
                return linkedHashMap;
            case 18:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_playback_parameters_title);
            case 19:
                String strF = a.f(83180631621632L, strArr);
                int iCurrentTimeMillis = (int) ((System.currentTimeMillis() - 1733097600000L) / 2592000000L);
                return Collections.singletonMap(strF, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/" + ((iCurrentTimeMillis >= 0 ? iCurrentTimeMillis : 0) + 143) + ".0.0.0 Safari/537.36");
            case 20:
                return a.f(45165876084736L, strArr);
            case 21:
                cc.n nVar16 = vh.p.f35950a;
                return (ConnectivityManager) vh.p.b().getSystemService("connectivity");
            case 22:
                return a.f(17368847745024L, strArr);
            case 23:
                return a.f(16819091931136L, strArr);
            default:
                return cc.r.f5602a;
        }
    }
}
