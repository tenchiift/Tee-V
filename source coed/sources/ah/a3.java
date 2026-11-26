package ah;

import j$.util.DesugarTimeZone;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f642a;

    public /* synthetic */ a3(int i10) {
        this.f642a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f642a;
        int i11 = 27;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                cg.z zVar = kg.f3.R;
                zVar.e(Boolean.valueOf(!zVar.a()));
                return cc.r.f5602a;
            case 1:
                return new bh.e();
            case 2:
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyMMdd", Locale.ROOT);
                simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("GMT"));
                return simpleDateFormat;
            case 3:
                return new hh.y();
            case 4:
                int i12 = AppStd.j;
                String strC = og.h.f29949l.c();
                String[] strArr2 = xa.a.f36799a;
                return new ag.a0(kotlin.jvm.internal.l.a(strC, a.f(7135107725433376956L, strArr2)) ? ag.h0.r(2) : kotlin.jvm.internal.l.a(strC, a.f(7135107703958540476L, strArr2)) ? ag.h0.r(0) : ag.h0.r(14));
            case 5:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("live");
                return str == null ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live) : str;
            case 6:
                return 840;
            case 7:
                return Arrays.asList(" и ", " and ", " ");
            case 8:
                List listAsList = Arrays.asList(new kg.d3.a.C0266a(R.style.TextColorNormal_Red50, a.f(193277823287296L, strArr), R.style.TextColorHighlight_Red50, 16772078), new kg.d3.a.C0266a(R.style.TextColorNormal_Red100, a.f(193299298123776L, strArr), R.style.TextColorHighlight_Red100, 16764370), new kg.d3.a.C0266a(R.style.TextColorNormal_Red200, a.f(193320772960256L, strArr), R.style.TextColorHighlight_Red200, 15702682), new kg.d3.a.C0266a(R.style.TextColorNormal_RedA100, a.f(193342247796736L, strArr), R.style.TextColorHighlight_RedA100, 16747136), new kg.d3.a.C0266a(R.style.TextColorNormal_RedA200, a.f(193363722633216L, strArr), R.style.TextColorHighlight_RedA200, 16732754), new kg.d3.a.C0266a(R.style.TextColorNormal_Pink50, a.f(193385197469696L, strArr), R.style.TextColorHighlight_Pink50, 16573676), new kg.d3.a.C0266a(R.style.TextColorNormal_Pink100, a.f(193410967273472L, strArr), R.style.TextColorHighlight_Pink100, 16301008), new kg.d3.a.C0266a(R.style.TextColorNormal_Pink200, a.f(193436737077248L, strArr), R.style.TextColorHighlight_Pink200, 16027569), new kg.d3.a.C0266a(R.style.TextColorNormal_PinkA100, a.f(193462506881024L, strArr), R.style.TextColorHighlight_PinkA100, 16744619), new kg.d3.a.C0266a(R.style.TextColorNormal_PinkA200, a.f(193488276684800L, strArr), R.style.TextColorHighlight_PinkA200, 16728193), new kg.d3.a.C0266a(R.style.TextColorNormal_Purple50, a.f(193514046488576L, strArr), R.style.TextColorHighlight_Purple50, 15984117), new kg.d3.a.C0266a(R.style.TextColorNormal_Purple100, a.f(193548406226944L, strArr), R.style.TextColorHighlight_Purple100, 14794471), new kg.d3.a.C0266a(R.style.TextColorNormal_Purple200, a.f(193582765965312L, strArr), R.style.TextColorHighlight_Purple200, 13538264), new kg.d3.a.C0266a(R.style.TextColorNormal_PurpleA100, a.f(193617125703680L, strArr), R.style.TextColorHighlight_PurpleA100, 15368444), new kg.d3.a.C0266a(R.style.TextColorNormal_PurpleA200, a.f(193651485442048L, strArr), R.style.TextColorHighlight_PurpleA200, 14696699), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepPurple50, a.f(193685845180416L, strArr), R.style.TextColorHighlight_DeepPurple50, 15591414), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepPurple100, a.f(193737384787968L, strArr), R.style.TextColorHighlight_DeepPurple100, 13747433), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepPurple200, a.f(193788924395520L, strArr), R.style.TextColorHighlight_DeepPurple200, 11771355), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepPurpleA100, a.f(193840464003072L, strArr), R.style.TextColorHighlight_DeepPurpleA100, 11766015), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepPurpleA200, a.f(193892003610624L, strArr), R.style.TextColorHighlight_DeepPurpleA200, 8146431), new kg.d3.a.C0266a(R.style.TextColorNormal_Indigo50, a.f(193943543218176L, strArr), R.style.TextColorHighlight_Indigo50, 15264502), new kg.d3.a.C0266a(R.style.TextColorNormal_Indigo100, a.f(193977902956544L, strArr), R.style.TextColorHighlight_Indigo100, 12962537), new kg.d3.a.C0266a(R.style.TextColorNormal_Indigo200, a.f(194012262694912L, strArr), R.style.TextColorHighlight_Indigo200, 10463450), new kg.d3.a.C0266a(R.style.TextColorNormal_IndigoA100, a.f(194046622433280L, strArr), R.style.TextColorHighlight_IndigoA100, 9215743), new kg.d3.a.C0266a(R.style.TextColorNormal_IndigoA200, a.f(194080982171648L, strArr), R.style.TextColorHighlight_IndigoA200, 5467646), new kg.d3.a.C0266a(R.style.TextColorNormal_Blue50, a.f(194115341910016L, strArr), R.style.TextColorHighlight_Blue50, 14938877), new kg.d3.a.C0266a(R.style.TextColorNormal_Blue100, a.f(194141111713792L, strArr), R.style.TextColorHighlight_Blue100, 12312315), new kg.d3.a.C0266a(R.style.TextColorNormal_Blue200, a.f(194166881517568L, strArr), R.style.TextColorHighlight_Blue200, 9489145), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueA100, a.f(194192651321344L, strArr), R.style.TextColorHighlight_BlueA100, 8565247), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueA200, a.f(194218421125120L, strArr), R.style.TextColorHighlight_BlueA200, 4492031), new kg.d3.a.C0266a(R.style.TextColorNormal_LightBlue50, a.f(194244190928896L, strArr), R.style.TextColorHighlight_LightBlue50, 14808574), new kg.d3.a.C0266a(R.style.TextColorNormal_LightBlue100, a.f(194291435569152L, strArr), R.style.TextColorHighlight_LightBlue100, 11789820), new kg.d3.a.C0266a(R.style.TextColorNormal_LightBlue200, a.f(194338680209408L, strArr), R.style.TextColorHighlight_LightBlue200, 8508666), new kg.d3.a.C0266a(R.style.TextColorNormal_LightBlueA100, a.f(194385924849664L, strArr), R.style.TextColorHighlight_LightBlueA100, 8444159), new kg.d3.a.C0266a(R.style.TextColorNormal_LightBlueA200, a.f(194433169489920L, strArr), R.style.TextColorHighlight_LightBlueA200, 4244735), new kg.d3.a.C0266a(R.style.TextColorNormal_Cyan50, a.f(194480414130176L, strArr), R.style.TextColorHighlight_Cyan50, 14743546), new kg.d3.a.C0266a(R.style.TextColorNormal_Cyan100, a.f(194506183933952L, strArr), R.style.TextColorHighlight_Cyan100, 11725810), new kg.d3.a.C0266a(R.style.TextColorNormal_Cyan200, a.f(194531953737728L, strArr), R.style.TextColorHighlight_Cyan200, 8445674), new kg.d3.a.C0266a(R.style.TextColorNormal_CyanA100, a.f(194557723541504L, strArr), R.style.TextColorHighlight_CyanA100, 8716287), new kg.d3.a.C0266a(R.style.TextColorNormal_CyanA200, a.f(194583493345280L, strArr), R.style.TextColorHighlight_CyanA200, 1638399), new kg.d3.a.C0266a(R.style.TextColorNormal_Teal50, a.f(194609263149056L, strArr), R.style.TextColorHighlight_Teal50, 14742257), new kg.d3.a.C0266a(R.style.TextColorNormal_Teal100, a.f(194635032952832L, strArr), R.style.TextColorHighlight_Teal100, 11722715), new kg.d3.a.C0266a(R.style.TextColorNormal_Teal200, a.f(194660802756608L, strArr), R.style.TextColorHighlight_Teal200, 8440772), new kg.d3.a.C0266a(R.style.TextColorNormal_TealA100, a.f(194686572560384L, strArr), R.style.TextColorHighlight_TealA100, 11010027), new kg.d3.a.C0266a(R.style.TextColorNormal_TealA200, a.f(194712342364160L, strArr), R.style.TextColorHighlight_TealA200, 6619098), new kg.d3.a.C0266a(R.style.TextColorNormal_Green50, a.f(194738112167936L, strArr), R.style.TextColorHighlight_Green50, 15267305), new kg.d3.a.C0266a(R.style.TextColorNormal_Green100, a.f(194768176939008L, strArr), R.style.TextColorHighlight_Green100, 13166281), new kg.d3.a.C0266a(R.style.TextColorNormal_Green200, a.f(194798241710080L, strArr), R.style.TextColorHighlight_Green200, 10868391), new kg.d3.a.C0266a(R.style.TextColorNormal_GreenA100, a.f(194828306481152L, strArr), R.style.TextColorHighlight_GreenA100, 12187338), new kg.d3.a.C0266a(R.style.TextColorNormal_GreenA200, a.f(194858371252224L, strArr), R.style.TextColorHighlight_GreenA200, 6942894), new kg.d3.a.C0266a(R.style.TextColorNormal_LightGreen50, a.f(194888436023296L, strArr), R.style.TextColorHighlight_LightGreen50, 15857897), new kg.d3.a.C0266a(R.style.TextColorNormal_LightGreen100, a.f(194939975630848L, strArr), R.style.TextColorHighlight_LightGreen100, 14478792), new kg.d3.a.C0266a(R.style.TextColorNormal_LightGreen200, a.f(194991515238400L, strArr), R.style.TextColorHighlight_LightGreen200, 12968357), new kg.d3.a.C0266a(R.style.TextColorNormal_LightGreenA100, a.f(195043054845952L, strArr), R.style.TextColorHighlight_LightGreenA100, 13434768), new kg.d3.a.C0266a(R.style.TextColorNormal_LightGreenA200, a.f(195094594453504L, strArr), R.style.TextColorHighlight_LightGreenA200, 11730777), new kg.d3.a.C0266a(R.style.TextColorNormal_Lime50, a.f(195146134061056L, strArr), R.style.TextColorHighlight_Lime50, 16382951), new kg.d3.a.C0266a(R.style.TextColorNormal_Lime100, a.f(195171903864832L, strArr), R.style.TextColorHighlight_Lime100, 15791299), new kg.d3.a.C0266a(R.style.TextColorNormal_Lime200, a.f(195197673668608L, strArr), R.style.TextColorHighlight_Lime200, 15134364), new kg.d3.a.C0266a(R.style.TextColorNormal_LimeA100, a.f(195223443472384L, strArr), R.style.TextColorHighlight_LimeA100, 16056193), new kg.d3.a.C0266a(R.style.TextColorNormal_LimeA200, a.f(195249213276160L, strArr), R.style.TextColorHighlight_LimeA200, 15662913), new kg.d3.a.C0266a(R.style.TextColorNormal_Yellow50, a.f(195274983079936L, strArr), R.style.TextColorHighlight_Yellow50, 16776679), new kg.d3.a.C0266a(R.style.TextColorNormal_Yellow100, a.f(195309342818304L, strArr), R.style.TextColorHighlight_Yellow100, 16775620), new kg.d3.a.C0266a(R.style.TextColorNormal_Yellow200, a.f(195343702556672L, strArr), R.style.TextColorHighlight_Yellow200, 16774557), new kg.d3.a.C0266a(R.style.TextColorNormal_YellowA100, a.f(195378062295040L, strArr), R.style.TextColorHighlight_YellowA100, 16777101), new kg.d3.a.C0266a(R.style.TextColorNormal_YellowA200, a.f(195412422033408L, strArr), R.style.TextColorHighlight_YellowA200, 16776960), new kg.d3.a.C0266a(R.style.TextColorNormal_Amber50, a.f(195446781771776L, strArr), R.style.TextColorHighlight_Amber50, 16775393), new kg.d3.a.C0266a(R.style.TextColorNormal_Amber100, a.f(195476846542848L, strArr), R.style.TextColorHighlight_Amber100, 16772275), new kg.d3.a.C0266a(R.style.TextColorNormal_Amber200, a.f(195506911313920L, strArr), R.style.TextColorHighlight_Amber200, 16769154), new kg.d3.a.C0266a(R.style.TextColorNormal_AmberA100, a.f(195536976084992L, strArr), R.style.TextColorHighlight_AmberA100, 16770431), new kg.d3.a.C0266a(R.style.TextColorNormal_AmberA200, a.f(195567040856064L, strArr), R.style.TextColorHighlight_AmberA200, 16766784), new kg.d3.a.C0266a(R.style.TextColorNormal_Orange50, a.f(195597105627136L, strArr), R.style.TextColorHighlight_Orange50, 16774112), new kg.d3.a.C0266a(R.style.TextColorNormal_Orange100, a.f(195631465365504L, strArr), R.style.TextColorHighlight_Orange100, 16769202), new kg.d3.a.C0266a(R.style.TextColorNormal_Orange200, a.f(195665825103872L, strArr), R.style.TextColorHighlight_Orange200, 16764032), new kg.d3.a.C0266a(R.style.TextColorNormal_OrangeA100, a.f(195700184842240L, strArr), R.style.TextColorHighlight_OrangeA100, 16765312), new kg.d3.a.C0266a(R.style.TextColorNormal_OrangeA200, a.f(195734544580608L, strArr), R.style.TextColorHighlight_OrangeA200, 16755520), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepOrange50, a.f(195768904318976L, strArr), R.style.TextColorHighlight_DeepOrange50, 16509415), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepOrange100, a.f(195820443926528L, strArr), R.style.TextColorHighlight_DeepOrange100, 16764092), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepOrange200, a.f(195871983534080L, strArr), R.style.TextColorHighlight_DeepOrange200, 16755601), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepOrangeA100, a.f(195923523141632L, strArr), R.style.TextColorHighlight_DeepOrangeA100, 16752256), new kg.d3.a.C0266a(R.style.TextColorNormal_DeepOrangeA200, a.f(195975062749184L, strArr), R.style.TextColorHighlight_DeepOrangeA200, 16739904), new kg.d3.a.C0266a(R.style.TextColorNormal_Brown50, a.f(196026602356736L, strArr), R.style.TextColorHighlight_Brown50, 15723497), new kg.d3.a.C0266a(R.style.TextColorNormal_Brown100, a.f(196056667127808L, strArr), R.style.TextColorHighlight_Brown100, 14142664), new kg.d3.a.C0266a(R.style.TextColorNormal_Brown200, a.f(196086731898880L, strArr), R.style.TextColorHighlight_Brown200, 12364452), new kg.d3.a.C0266a(R.style.TextColorNormal_Brown300, a.f(196116796669952L, strArr), R.style.TextColorHighlight_Brown300, 10586239), new kg.d3.a.C0266a(R.style.TextColorNormal_Gray50, a.f(196146861441024L, strArr), R.style.TextColorHighlight_Gray50, 16448250), new kg.d3.a.C0266a(R.style.TextColorNormal_Gray100, a.f(196172631244800L, strArr), R.style.TextColorHighlight_Gray100, 16119285), new kg.d3.a.C0266a(R.style.TextColorNormal_Gray200, a.f(196198401048576L, strArr), R.style.TextColorHighlight_Gray200, 15658734), new kg.d3.a.C0266a(R.style.TextColorNormal_Gray300, a.f(196224170852352L, strArr), R.style.TextColorHighlight_Gray300, 14737632), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueGray50, a.f(196249940656128L, strArr), R.style.TextColorHighlight_BlueGray50, 15527921), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueGray100, a.f(196292890329088L, strArr), R.style.TextColorHighlight_BlueGray100, 13621468), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueGray200, a.f(196335840002048L, strArr), R.style.TextColorHighlight_BlueGray200, 11583173), new kg.d3.a.C0266a(R.style.TextColorNormal_BlueGray300, a.f(196378789675008L, strArr), R.style.TextColorHighlight_BlueGray300, 9479342), new kg.d3.a.C0266a(R.style.TextColorNormal_Black50, a.f(196421739347968L, strArr), R.style.TextColorHighlight_Black50, 2105376), new kg.d3.a.C0266a(R.style.TextColorNormal_Black100, a.f(196451804119040L, strArr), R.style.TextColorHighlight_Black100, 0), new kg.d3.a.C0266a(R.style.TextColorNormal_White, a.f(196481868890112L, strArr), R.style.TextColorHighlight_White, 16777215));
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                for (Object obj : listAsList) {
                    linkedHashMap.put(((kg.d3.a.C0266a) obj).f26541a, obj);
                }
                return linkedHashMap;
            case 9:
                return a.f(153012504887296L, strArr);
            case 10:
                return a.f(152767691751424L, strArr);
            case 11:
                return a.f(159777078378496L, strArr);
            case 12:
                String str2 = studio.scillarium.ottnavigator.b.f33463h.get("vod");
                if (str2 != null) {
                    return str2;
                }
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                if (string.length() <= 0) {
                    return string;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            case 13:
                og.v.a aVar = og.v.f30088p;
                return dc.v.f21756a;
            case 14:
                e2.f761a.getClass();
                e2.f768h.I(new kg.c2(i11));
                return cc.r.f5602a;
            case 15:
                kg.g3.a aVar2 = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.o0;
                kg.g3.a.c(aVar2, g3Var, Boolean.valueOf(!g3Var.l(true)));
                return cc.r.f5602a;
            case 16:
                cg.z zVar2 = kg.f3.f26606d;
                zVar2.e(Boolean.valueOf(!zVar2.a()));
                return cc.r.f5602a;
            case 17:
                return new ag.y();
            case 18:
                return a.f(45427869089792L, strArr);
            case 19:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(vh.p.d().hasSystemFeature("amazon.hardware.fire_tv"));
            case 20:
                return a.f(17463337025536L, strArr);
            case 21:
                return a.f(16681652977664L, strArr);
            default:
                return cc.r.f5602a;
        }
    }
}
