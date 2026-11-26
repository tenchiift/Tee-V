package sh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.os.Handler;
import android.util.LruCache;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.activity.ComponentActivity;
import androidx.recyclerview.widget.RecyclerView;
import com.applovin.impl.v8;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fp;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import studio.scillarium.ottnavigator.ui.views.ListWDesc;
import studio.scillarium.ottnavigator.ui.views.LiveProgressView;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;
import studio.scillarium.ottnavigator.ui.views.StackedIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class p3 implements View.OnKeyListener {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final LruCache<String, cc.j<Long, ng.h>> f33085v = new LruCache<>(150);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f33086a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ListWDesc f33087b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f33088c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final pc.p<ng.c, ng.e, cc.r> f33089d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.r<ng.c, ng.e, ng.h, Long, cc.r> f33090e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final pc.a<cc.r> f33091f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ShowDescriptionView f33092g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final cc.n f33093h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cc.n f33094i;
    public final cc.n j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final cc.n f33095k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final cc.n f33096l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ng.e f33097m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public cc.j<? extends ng.c, ng.e> f33098n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f33099o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f33100p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final k3 f33101q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public cc.j<? extends WeakReference<ng.e>, Integer> f33102r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    @SuppressLint({"ResourceType"})
    public final cc.n f33103s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f33104t;
    public long u;

    public static final class a {
        public static void a() {
            p3.f33085v.evictAll();
        }
    }

    public final class b extends mh.a<h, Object> {
        public b() {
            super(p3.this.f33101q.f32959p, new og.t(3));
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            String strE;
            h hVar = (h) d0Var;
            TextView textView = hVar.f33115b;
            p3 p3Var = p3.this;
            cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
            B b10 = jVar.f5589b;
            A a10 = jVar.f5588a;
            if (b10 != 0) {
                ng.c cVar = (ng.c) a10;
                strE = a9.a.e("/ ", cVar != null ? cVar.f29018b : null, " / ", ((ng.e) b10).displayName());
            } else {
                strE = a10 != 0 ? androidx.appcompat.widget.y.e("/ ", ((ng.c) a10).f29018b) : "";
            }
            textView.setText(".. " + strE);
            p3Var.f33101q.f(hVar.itemView, null, true);
            hVar.itemView.setOnClickListener(new oh.r2(p3Var, 5));
        }
    }

    public final class c extends mh.a<i, ng.c> {
        public c() {
            super(p3.this.f33101q.f32956m, new t1(3));
        }

        /* JADX WARN: Code duplicated, block: B:117:0x022a  */
        /* JADX WARN: Code duplicated, block: B:41:0x0120  */
        /* JADX WARN: Code duplicated, block: B:425:0x065e  */
        /* JADX WARN: Code duplicated, block: B:440:0x0692  */
        /* JADX WARN: Code duplicated, block: B:452:0x06bc  */
        /* JADX WARN: Code duplicated, block: B:456:0x06ca  */
        /* JADX WARN: Code duplicated, block: B:460:0x06d8  */
        /* JADX WARN: Code duplicated, block: B:464:0x06e6  */
        /* JADX WARN: Code duplicated, block: B:468:0x06f4  */
        /* JADX WARN: Code duplicated, block: B:472:0x0702  */
        /* JADX WARN: Code duplicated, block: B:476:0x0710  */
        /* JADX WARN: Code duplicated, block: B:480:0x071d  */
        /* JADX WARN: Code duplicated, block: B:61:0x0166  */
        /* JADX WARN: Code duplicated, block: B:890:0x0cd0  */
        /* JADX WARN: Code duplicated, block: B:89:0x01c8  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.Object, java.util.Map] */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            String str;
            String strF;
            i iVar = (i) d0Var;
            final ng.c cVar = (ng.c) obj;
            ChannelIconView channelIconView = iVar.f33116b;
            ImageView imageView = channelIconView.f33667a;
            int iHashCode = cVar.hashCode();
            int i10 = channelIconView.f33669c;
            if (i10 == 0 || i10 != iHashCode) {
                channelIconView.f33669c = iHashCode;
                channelIconView.e();
                if (cVar.f29020d != null) {
                    imageView.setVisibility(0);
                    String str2 = cVar.f29020d;
                    y2.d dVarA = y2.a.a(imageView.getContext());
                    h3.g.a aVar = new h3.g.a(imageView.getContext());
                    aVar.f23766c = str2;
                    aVar.d(imageView);
                    aVar.b(true);
                    aVar.f23768e = new rh.a(channelIconView, cVar);
                    dVarA.a(aVar.a());
                } else if (kg.f3.o0.a()) {
                    Object obj2 = vh.l.f35920a;
                    String str3 = cVar.f29018b;
                    ?? r10 = vh.l.f35920a;
                    ArrayList arrayListJ = dc.l.J(str3);
                    if (xc.n.z(str3, (char) 8226)) {
                        arrayListJ.addAll(xc.n.W(str3, new char[]{8226}, 6));
                    } else if (xc.n.z(str3, '|')) {
                        arrayListJ.addAll(xc.n.W(str3, new char[]{'|'}, 6));
                    } else if (xc.n.z(str3, ':')) {
                        arrayListJ.addAll(xc.n.W(str3, new char[]{':'}, 6));
                    }
                    int size = arrayListJ.size();
                    boolean z10 = false;
                    int i11 = 0;
                    while (true) {
                        str = null;
                        if (i11 >= size) {
                            if (!z10) {
                                break;
                            }
                            str = (String) r10.get(aw.hq);
                            break;
                        }
                        Object obj3 = arrayListJ.get(i11);
                        i11++;
                        String lowerCase = xc.n.l0((String) obj3).toString().toLowerCase(Locale.ROOT);
                        if (lowerCase.length() > 0) {
                            if (!lowerCase.equals(aw.hq)) {
                                String str4 = (String) r10.get(lowerCase);
                                if (str4 != null) {
                                    str = str4;
                                    break;
                                }
                            } else {
                                z10 = true;
                            }
                            switch (lowerCase.hashCode()) {
                                case -2138757239:
                                    if (lowerCase.equals("botswana")) {
                                        str = "BW";
                                    }
                                    break;
                                case -2119254905:
                                    if (lowerCase.equals("seychelles")) {
                                        str = "SC";
                                    }
                                    break;
                                case -2051732820:
                                    if (lowerCase.equals("madagascar")) {
                                        str = "MG";
                                    }
                                    break;
                                case -2029762668:
                                    if (lowerCase.equals("somalia")) {
                                        str = "SO";
                                    }
                                    break;
                                case -1986699778:
                                    if (lowerCase.equals("congo (democratic republic)")) {
                                        str = "CD";
                                    }
                                    break;
                                case -1915346017:
                                    if (lowerCase.equals("united states")) {
                                        str = "US";
                                    }
                                    break;
                                case -1906081443:
                                    if (lowerCase.equals("ecuador")) {
                                        str = "EC";
                                    }
                                    break;
                                case -1889915182:
                                    if (lowerCase.equals("kyrgyzstan")) {
                                        str = "KG";
                                    }
                                    break;
                                case -1881063704:
                                    if (lowerCase.equals("eswatini")) {
                                        str = "SZ";
                                    }
                                    break;
                                case -1850586520:
                                    if (lowerCase.equals("kazakhstan")) {
                                        str = "KZ";
                                    }
                                    break;
                                case -1828172388:
                                    if (lowerCase.equals("jamaica")) {
                                        str = "JM";
                                    }
                                    break;
                                case -1752517514:
                                    if (lowerCase.equals("barbados")) {
                                        str = "BB";
                                    }
                                    break;
                                case -1750779857:
                                    if (lowerCase.equals("cabo verde")) {
                                        str = "CV";
                                    }
                                    break;
                                case -1726755242:
                                    if (lowerCase.equals("mozambique")) {
                                        str = "MZ";
                                    }
                                    break;
                                case -1701021840:
                                    if (lowerCase.equals("montenegro")) {
                                        str = "ME";
                                    }
                                    break;
                                case -1612459484:
                                    if (lowerCase.equals("suriname")) {
                                        str = "SR";
                                    }
                                    break;
                                case -1504353500:
                                    if (lowerCase.equals("singapore")) {
                                        str = "SG";
                                    }
                                    break;
                                case -1487147274:
                                    if (lowerCase.equals("eritrea")) {
                                        str = "ER";
                                    }
                                    break;
                                case -1448512067:
                                    if (lowerCase.equals("estonia")) {
                                        str = "EE";
                                    }
                                    break;
                                case -1415751511:
                                    if (lowerCase.equals("ethiopia")) {
                                        str = "ET";
                                    }
                                    break;
                                case -1413173750:
                                    if (lowerCase.equals("angola")) {
                                        str = "AO";
                                    }
                                    break;
                                case -1396349523:
                                    if (lowerCase.equals("bangla")) {
                                        str = "BD";
                                    }
                                    break;
                                case -1392712661:
                                    if (lowerCase.equals("belize")) {
                                        str = "BZ";
                                    }
                                    break;
                                case -1389664174:
                                    if (lowerCase.equals("bhutan")) {
                                        str = "BT";
                                    }
                                    break;
                                case -1381018772:
                                    if (lowerCase.equals("brazil")) {
                                        str = "BR";
                                    }
                                    break;
                                case -1380434611:
                                    if (lowerCase.equals("brunei")) {
                                        str = "BN";
                                    }
                                    break;
                                case -1379247020:
                                    if (lowerCase.equals("uzbekistan")) {
                                        str = "UZ";
                                    }
                                    break;
                                case -1367726386:
                                    if (lowerCase.equals("canada")) {
                                        str = "CA";
                                    }
                                    break;
                                case -1360463074:
                                    if (lowerCase.equals("saint vincent and the grenadines")) {
                                        str = "VC";
                                    }
                                    break;
                                case -1349457129:
                                    if (lowerCase.equals("bulgaria")) {
                                        str = "BG";
                                    }
                                    break;
                                case -1345485418:
                                    if (lowerCase.equals("cyprus")) {
                                        str = "CY";
                                    }
                                    break;
                                case -1287649015:
                                    if (lowerCase.equals("gujarati")) {
                                        str = "IN";
                                    }
                                    break;
                                case -1266513893:
                                    if (lowerCase.equals("france")) {
                                        str = "FR";
                                    }
                                    break;
                                case -1253238457:
                                    if (lowerCase.equals("gambia")) {
                                        str = "GM";
                                    }
                                    break;
                                case -1237774227:
                                    if (lowerCase.equals("greece")) {
                                        str = "GR";
                                    }
                                    break;
                                case -1234875793:
                                    if (lowerCase.equals("guinea")) {
                                        str = "GN";
                                    }
                                    break;
                                case -1234411351:
                                    if (lowerCase.equals("guyana")) {
                                        str = "GY";
                                    }
                                    break;
                                case -1225251271:
                                    if (lowerCase.equals("timor-leste")) {
                                        str = "TL";
                                    }
                                    break;
                                case -1179208896:
                                    if (lowerCase.equals("israel")) {
                                        str = "IL";
                                    }
                                    break;
                                case -1154271068:
                                    if (lowerCase.equals("jordan")) {
                                        str = "JO";
                                    }
                                    break;
                                case -1119954465:
                                    if (lowerCase.equals("kuwait")) {
                                        str = "KW";
                                    }
                                    break;
                                case -1114144793:
                                    if (lowerCase.equals("burkina faso")) {
                                        str = "BF";
                                    }
                                    break;
                                case -1109864945:
                                    if (lowerCase.equals("latvia")) {
                                        str = "LV";
                                    }
                                    break;
                                case -1084317502:
                                    if (lowerCase.equals("slovakia")) {
                                        str = "SK";
                                    }
                                    break;
                                case -1084195455:
                                    if (lowerCase.equals("slovenia")) {
                                        str = "SI";
                                    }
                                    break;
                                case -1081493861:
                                    if (lowerCase.equals("malawi")) {
                                        str = "MW";
                                    }
                                    break;
                                case -1077435211:
                                    if (lowerCase.equals("mexico")) {
                                        str = "MX";
                                    }
                                    break;
                                case -1068505599:
                                    if (lowerCase.equals("monaco")) {
                                        str = "MC";
                                    }
                                    break;
                                case -1047087463:
                                    if (lowerCase.equals("venezuela")) {
                                        str = "VE";
                                    }
                                    break;
                                case -1046914645:
                                    if (lowerCase.equals("solomon islands")) {
                                        str = "SB";
                                    }
                                    break;
                                case -1039736194:
                                    if (lowerCase.equals("norway")) {
                                        str = "NO";
                                    }
                                    break;
                                case -995547144:
                                    if (lowerCase.equals("panama")) {
                                        str = fp.f14996d;
                                    }
                                    break;
                                case -982677398:
                                    if (lowerCase.equals("poland")) {
                                        str = "PL";
                                    }
                                    break;
                                case -977068446:
                                    if (lowerCase.equals("punjab")) {
                                        str = "IN";
                                    }
                                    break;
                                case -969315505:
                                    if (lowerCase.equals("tunisia")) {
                                        str = "TN";
                                    }
                                    break;
                                case -939365560:
                                    if (lowerCase.equals("kannada")) {
                                        str = "IN";
                                    }
                                    break;
                                case -921004004:
                                    if (lowerCase.equals("albania")) {
                                        str = "AL";
                                    }
                                    break;
                                case -919652293:
                                    if (lowerCase.equals("russia")) {
                                        str = "RU";
                                    }
                                    break;
                                case -918346449:
                                    if (lowerCase.equals("rwanda")) {
                                        str = "RW";
                                    }
                                    break;
                                case -916263391:
                                    if (lowerCase.equals("algeria")) {
                                        str = "DZ";
                                    }
                                    break;
                                case -905845606:
                                    if (lowerCase.equals("serbia")) {
                                        str = "RS";
                                    }
                                    break;
                                case -903900937:
                                    if (lowerCase.equals("el salvador")) {
                                        str = "SV";
                                    }
                                    break;
                                case -889607700:
                                    if (lowerCase.equals("sweden")) {
                                        str = "SE";
                                    }
                                    break;
                                case -881158712:
                                    if (lowerCase.equals("taiwan")) {
                                        str = "TW";
                                    }
                                    break;
                                case -877376984:
                                    if (lowerCase.equals("telugu")) {
                                        str = "IN";
                                    }
                                    break;
                                case -869472519:
                                    if (lowerCase.equals("sri lanka")) {
                                        str = "LK";
                                    }
                                    break;
                                case -862431570:
                                    if (lowerCase.equals("turkey")) {
                                        str = "TR";
                                    }
                                    break;
                                case -862321803:
                                    if (lowerCase.equals("tuvalu")) {
                                        str = "TV";
                                    }
                                    break;
                                case -861477463:
                                    if (lowerCase.equals("andorra")) {
                                        str = "AD";
                                    }
                                    break;
                                case -858005741:
                                    if (lowerCase.equals("central african republic")) {
                                        str = "CF";
                                    }
                                    break;
                                case -852942730:
                                    if (lowerCase.equals("finland")) {
                                        str = "FI";
                                    }
                                    break;
                                case -847235332:
                                    if (lowerCase.equals("uganda")) {
                                        str = "UG";
                                    }
                                    break;
                                case -738951203:
                                    if (lowerCase.equals("armenia")) {
                                        str = "AM";
                                    }
                                    break;
                                case -709284588:
                                    if (lowerCase.equals("zambia")) {
                                        str = "ZM";
                                    }
                                    break;
                                case -660367895:
                                    if (lowerCase.equals("lithuania")) {
                                        str = "LT";
                                    }
                                    break;
                                case -647071915:
                                    if (lowerCase.equals("austria")) {
                                        str = "AT";
                                    }
                                    break;
                                case -628971300:
                                    if (lowerCase.equals("colombia")) {
                                        str = "CO";
                                    }
                                    break;
                                case -539045250:
                                    if (lowerCase.equals("tanzania")) {
                                        str = "TZ";
                                    }
                                    break;
                                case -529948348:
                                    if (lowerCase.equals("indonesia")) {
                                        str = DTDParser.TYPE_ID;
                                    }
                                    break;
                                case -474291786:
                                    if (lowerCase.equals("saint kitts and nevis")) {
                                        str = "KN";
                                    }
                                    break;
                                case -457501172:
                                    if (lowerCase.equals("honduras")) {
                                        str = "HN";
                                    }
                                    break;
                                case -441488266:
                                    if (lowerCase.equals("korea (north)")) {
                                        str = "KP";
                                    }
                                    break;
                                case -435539831:
                                    if (lowerCase.equals("kiribati")) {
                                        str = "KI";
                                    }
                                    break;
                                case -387080950:
                                    if (lowerCase.equals("north macedonia")) {
                                        str = "MK";
                                    }
                                    break;
                                case -369025524:
                                    if (lowerCase.equals("san marino")) {
                                        str = "SM";
                                    }
                                    break;
                                case -364657029:
                                    if (lowerCase.equals("ukraine")) {
                                        str = "UA";
                                    }
                                    break;
                                case -342881049:
                                    if (lowerCase.equals("bahamas")) {
                                        str = "BS";
                                    }
                                    break;
                                case -342385891:
                                    if (lowerCase.equals("bahrain")) {
                                        str = "BH";
                                    }
                                    break;
                                case -330797808:
                                    if (lowerCase.equals("mongolia")) {
                                        str = "MN";
                                    }
                                    break;
                                case -324039623:
                                    if (lowerCase.equals("liechtenstein")) {
                                        str = "LI";
                                    }
                                    break;
                                case -298253138:
                                    if (lowerCase.equals("korea (south)")) {
                                        str = "KR";
                                    }
                                    break;
                                case -224664936:
                                    if (lowerCase.equals("belarus")) {
                                        str = "BY";
                                    }
                                    break;
                                case -224494845:
                                    if (lowerCase.equals("belgium")) {
                                        str = "BE";
                                    }
                                    break;
                                case -222655774:
                                    if (lowerCase.equals("bengali")) {
                                        str = "BD";
                                    }
                                    break;
                                case -212827725:
                                    if (lowerCase.equals("zimbabwe")) {
                                        str = "ZW";
                                    }
                                    break;
                                case -211787743:
                                    if (lowerCase.equals("mauritania")) {
                                        str = "MR";
                                    }
                                    break;
                                case -161292514:
                                    if (lowerCase.equals("uruguay")) {
                                        str = "UY";
                                    }
                                    break;
                                case -152436064:
                                    if (lowerCase.equals("cambodia")) {
                                        str = "KH";
                                    }
                                    break;
                                case -149565358:
                                    if (lowerCase.equals("cameroon")) {
                                        str = "CM";
                                    }
                                    break;
                                case -127724819:
                                    if (lowerCase.equals("guatemala")) {
                                        str = "GT";
                                    }
                                    break;
                                case -96081115:
                                    if (lowerCase.equals("bosnia and herzegovina")) {
                                        str = "BA";
                                    }
                                    break;
                                case -78847778:
                                    if (lowerCase.equals("georgia")) {
                                        str = "GE";
                                    }
                                    break;
                                case -76231757:
                                    if (lowerCase.equals("germany")) {
                                        str = "DE";
                                    }
                                    break;
                                case 3734:
                                    if (lowerCase.equals("uk")) {
                                        str = "GB";
                                    }
                                    break;
                                case 96482:
                                    if (lowerCase.equals("afg")) {
                                        str = "AF";
                                    }
                                    break;
                                case 96663:
                                    if (lowerCase.equals("alb")) {
                                        str = "AL";
                                    }
                                    break;
                                case 100742:
                                    if (lowerCase.equals("est")) {
                                        str = "EE";
                                    }
                                    break;
                                case 106911:
                                    if (lowerCase.equals("lat")) {
                                        str = "LV";
                                    }
                                    break;
                                case 107159:
                                    if (lowerCase.equals("lit")) {
                                        str = "LT";
                                    }
                                    break;
                                case 108166:
                                    if (lowerCase.equals("mkd")) {
                                        str = "MK";
                                    }
                                    break;
                                case 111181:
                                    if (lowerCase.equals("pol")) {
                                        str = "PL";
                                    }
                                    break;
                                case 113296:
                                    if (lowerCase.equals("rus")) {
                                        str = "RU";
                                    }
                                    break;
                                case 115868:
                                    if (lowerCase.equals("ukr")) {
                                        str = "UA";
                                    }
                                    break;
                                case 3052360:
                                    if (lowerCase.equals("chad")) {
                                        str = "TD";
                                    }
                                    break;
                                case 3064881:
                                    if (lowerCase.equals("cuba")) {
                                        str = "CU";
                                    }
                                    break;
                                case 3128079:
                                    if (lowerCase.equals("exyu")) {
                                        str = "RS";
                                    }
                                    break;
                                case 3142978:
                                    if (lowerCase.equals("fiji")) {
                                        str = "FJ";
                                    }
                                    break;
                                case 3240723:
                                    if (lowerCase.equals("irak")) {
                                        str = "IQ";
                                    }
                                    break;
                                case 3240726:
                                    if (lowerCase.equals("iran")) {
                                        str = "IR";
                                    }
                                    break;
                                case 3240729:
                                    if (lowerCase.equals("iraq")) {
                                        str = "IQ";
                                    }
                                    break;
                                case 3314201:
                                    if (lowerCase.equals("laos")) {
                                        str = "LA";
                                    }
                                    break;
                                case 3343889:
                                    if (lowerCase.equals("mali")) {
                                        str = "ML";
                                    }
                                    break;
                                case 3414667:
                                    if (lowerCase.equals("oman")) {
                                        str = "OM";
                                    }
                                    break;
                                case 3437304:
                                    if (lowerCase.equals("peru")) {
                                        str = "PE";
                                    }
                                    break;
                                case 3565731:
                                    if (lowerCase.equals("togo")) {
                                        str = "TG";
                                    }
                                    break;
                                case 51198037:
                                    if (lowerCase.equals("lebanon")) {
                                        str = "LB";
                                    }
                                    break;
                                case 61868356:
                                    if (lowerCase.equals("bolivia")) {
                                        str = "BO";
                                    }
                                    break;
                                case 66557755:
                                    if (lowerCase.equals("malaysia")) {
                                        str = "MY";
                                    }
                                    break;
                                case 67320518:
                                    if (lowerCase.equals("lesotho")) {
                                        str = "LS";
                                    }
                                    break;
                                case 68854439:
                                    if (lowerCase.equals("maldives")) {
                                        str = "MV";
                                    }
                                    break;
                                case 93623024:
                                    if (lowerCase.equals("benin")) {
                                        str = "BJ";
                                    }
                                    break;
                                case 94631197:
                                    if (lowerCase.equals("chile")) {
                                        str = "CL";
                                    }
                                    break;
                                case 94631255:
                                    if (lowerCase.equals("china")) {
                                        str = "CN";
                                    }
                                    break;
                                case 94844394:
                                    if (lowerCase.equals("congo")) {
                                        str = "CG";
                                    }
                                    break;
                                case 96463963:
                                    if (lowerCase.equals("egypt")) {
                                        str = "EG";
                                    }
                                    break;
                                case 98110119:
                                    if (lowerCase.equals("gabon")) {
                                        str = "GA";
                                    }
                                    break;
                                case 98317651:
                                    if (lowerCase.equals("ghana")) {
                                        str = "GH";
                                    }
                                    break;
                                case 99040517:
                                    if (lowerCase.equals("haiti")) {
                                        str = "HT";
                                    }
                                    break;
                                case 100346167:
                                    if (lowerCase.equals("india")) {
                                        str = "IN";
                                    }
                                    break;
                                case 100522147:
                                    if (lowerCase.equals("italy")) {
                                        str = "IT";
                                    }
                                    break;
                                case 100893702:
                                    if (lowerCase.equals("japan")) {
                                        str = "JP";
                                    }
                                    break;
                                case 101935196:
                                    if (lowerCase.equals("kenya")) {
                                        str = "KE";
                                    }
                                    break;
                                case 102966349:
                                    if (lowerCase.equals("libya")) {
                                        str = "LY";
                                    }
                                    break;
                                case 103660997:
                                    if (lowerCase.equals("malta")) {
                                        str = "MT";
                                    }
                                    break;
                                case 104593125:
                                    if (lowerCase.equals("nauru")) {
                                        str = "NR";
                                    }
                                    break;
                                case 104706948:
                                    if (lowerCase.equals("nepal")) {
                                        str = "NP";
                                    }
                                    break;
                                case 104817593:
                                    if (lowerCase.equals("niger")) {
                                        str = "NE";
                                    }
                                    break;
                                case 106430991:
                                    if (lowerCase.equals("palau")) {
                                        str = "PW";
                                    }
                                    break;
                                case 107362197:
                                    if (lowerCase.equals("qatar")) {
                                        str = "QA";
                                    }
                                    break;
                                case 109202929:
                                    if (lowerCase.equals("samoa")) {
                                        str = "WS";
                                    }
                                    break;
                                case 109638089:
                                    if (lowerCase.equals("spain")) {
                                        str = "ES";
                                    }
                                    break;
                                case 109789679:
                                    if (lowerCase.equals("sudan")) {
                                        str = "SD";
                                    }
                                    break;
                                case 109922532:
                                    if (lowerCase.equals("syria")) {
                                        str = "SY";
                                    }
                                    break;
                                case 110126275:
                                    if (lowerCase.equals("tamil")) {
                                        str = "IN";
                                    }
                                    break;
                                case 110544237:
                                    if (lowerCase.equals("tonga")) {
                                        str = "TO";
                                    }
                                    break;
                                case 114862922:
                                    if (lowerCase.equals("yemen")) {
                                        str = "YE";
                                    }
                                    break;
                                case 165837450:
                                    if (lowerCase.equals("liberia")) {
                                        str = "LR";
                                    }
                                    break;
                                case 202067777:
                                    if (lowerCase.equals("costa rica")) {
                                        str = "CR";
                                    }
                                    break;
                                case 233449392:
                                    if (lowerCase.equals("vanuatu")) {
                                        str = "VU";
                                    }
                                    break;
                                case 239534045:
                                    if (lowerCase.equals("burundi")) {
                                        str = "BI";
                                    }
                                    break;
                                case 283970890:
                                    if (lowerCase.equals("grenada")) {
                                        str = "GD";
                                    }
                                    break;
                                case 301661482:
                                    if (lowerCase.equals("trinidad and tobago")) {
                                        str = "TT";
                                    }
                                    break;
                                case 444170387:
                                    if (lowerCase.equals("saint lucia")) {
                                        str = "LC";
                                    }
                                    break;
                                case 454153016:
                                    if (lowerCase.equals("vietnam")) {
                                        str = "VN";
                                    }
                                    break;
                                case 574509926:
                                    if (lowerCase.equals("luxembourg")) {
                                        str = "LU";
                                    }
                                    break;
                                case 633053339:
                                    if (lowerCase.equals("turkmenistan")) {
                                        str = "TM";
                                    }
                                    break;
                                case 690714820:
                                    if (lowerCase.equals("papua new guinea")) {
                                        str = "PG";
                                    }
                                    break;
                                case 718197505:
                                    if (lowerCase.equals("new zealand")) {
                                        str = "NZ";
                                    }
                                    break;
                                case 729361982:
                                    if (lowerCase.equals("portugal")) {
                                        str = "PT";
                                    }
                                    break;
                                case 838966994:
                                    if (lowerCase.equals("marathi")) {
                                        str = "IN";
                                    }
                                    break;
                                case 873472890:
                                    if (lowerCase.equals("djibouti")) {
                                        str = "DJ";
                                    }
                                    break;
                                case 933923200:
                                    if (lowerCase.equals("australia")) {
                                        str = "AU";
                                    }
                                    break;
                                case 950470664:
                                    if (lowerCase.equals("comoros")) {
                                        str = "KM";
                                    }
                                    break;
                                case 978602461:
                                    if (lowerCase.equals("pakistan")) {
                                        str = "PK";
                                    }
                                    break;
                                case 990949767:
                                    if (lowerCase.equals("thailand")) {
                                        str = "TH";
                                    }
                                    break;
                                case 998538147:
                                    if (lowerCase.equals("switzerland")) {
                                        str = "CH";
                                    }
                                    break;
                                case 1015655299:
                                    if (lowerCase.equals("united arab emirates")) {
                                        str = "AE";
                                    }
                                    break;
                                case 1037789803:
                                    if (lowerCase.equals("croatia")) {
                                        str = "HR";
                                    }
                                    break;
                                case 1044900085:
                                    if (lowerCase.equals("palestine")) {
                                        str = "PS";
                                    }
                                    break;
                                case 1136963392:
                                    if (lowerCase.equals("dominica")) {
                                        str = "DM";
                                    }
                                    break;
                                case 1171261830:
                                    if (lowerCase.equals("paraguay")) {
                                        str = "PY";
                                    }
                                    break;
                                case 1211027738:
                                    if (lowerCase.equals("equatorial guinea")) {
                                        str = "GQ";
                                    }
                                    break;
                                case 1234318976:
                                    if (lowerCase.equals("moldova")) {
                                        str = "MD";
                                    }
                                    break;
                                case 1240175696:
                                    if (lowerCase.equals("morocco")) {
                                        str = "MA";
                                    }
                                    break;
                                case 1257285465:
                                    if (lowerCase.equals("sao tome and principe")) {
                                        str = "ST";
                                    }
                                    break;
                                case 1257635851:
                                    if (lowerCase.equals("czechia")) {
                                        str = "CZ";
                                    }
                                    break;
                                case 1265465634:
                                    if (lowerCase.equals("hungary")) {
                                        str = "HU";
                                    }
                                    break;
                                case 1323380864:
                                    if (lowerCase.equals("bangla/bengali")) {
                                        str = "BD";
                                    }
                                    break;
                                case 1354957600:
                                    if (lowerCase.equals("cote d'ivoire")) {
                                        str = "CI";
                                    }
                                    break;
                                case 1366583320:
                                    if (lowerCase.equals("tajikistan")) {
                                        str = "TJ";
                                    }
                                    break;
                                case 1368988528:
                                    if (lowerCase.equals("micronesia")) {
                                        str = "FM";
                                    }
                                    break;
                                case 1377702869:
                                    if (lowerCase.equals("romania")) {
                                        str = "RO";
                                    }
                                    break;
                                case 1407059102:
                                    if (lowerCase.equals("saudi arabia")) {
                                        str = "SA";
                                    }
                                    break;
                                case 1411663917:
                                    if (lowerCase.equals("south africa")) {
                                        str = "ZA";
                                    }
                                    break;
                                case 1427646734:
                                    if (lowerCase.equals("dominican republic")) {
                                        str = "DO";
                                    }
                                    break;
                                case 1497819257:
                                    if (lowerCase.equals("guinea-bissau")) {
                                        str = "GW";
                                    }
                                    break;
                                case 1510747109:
                                    if (lowerCase.equals("myanmar")) {
                                        str = "MM";
                                    }
                                    break;
                                case 1530906051:
                                    if (lowerCase.equals("bangladesh")) {
                                        str = "BD";
                                    }
                                    break;
                                case 1552530522:
                                    if (lowerCase.equals("denmark")) {
                                        str = "DK";
                                    }
                                    break;
                                case 1586614748:
                                    if (lowerCase.equals("south sudan")) {
                                        str = "SS";
                                    }
                                    break;
                                case 1629481718:
                                    if (lowerCase.equals("iceland")) {
                                        str = "IS";
                                    }
                                    break;
                                case 1656663627:
                                    if (lowerCase.equals("antigua and barbuda")) {
                                        str = "AG";
                                    }
                                    break;
                                case 1698200208:
                                    if (lowerCase.equals("netherlands")) {
                                        str = "NL";
                                    }
                                    break;
                                case 1722074123:
                                    if (lowerCase.equals("namibia")) {
                                        str = "NA";
                                    }
                                    break;
                                case 1742529444:
                                    if (lowerCase.equals("afghanistan")) {
                                        str = "AF";
                                    }
                                    break;
                                case 1802749159:
                                    if (lowerCase.equals("argentina")) {
                                        str = "AR";
                                    }
                                    break;
                                case 1826236955:
                                    if (lowerCase.equals("vatican city")) {
                                        str = "VA";
                                    }
                                    break;
                                case 1871774707:
                                    if (lowerCase.equals("azerbaijan")) {
                                        str = "AZ";
                                    }
                                    break;
                                case 1887226732:
                                    if (lowerCase.equals("marshall islands")) {
                                        str = "MH";
                                    }
                                    break;
                                case 1908816107:
                                    if (lowerCase.equals("nicaragua")) {
                                        str = "NI";
                                    }
                                    break;
                                case 1932838699:
                                    if (lowerCase.equals("mauritius")) {
                                        str = "MU";
                                    }
                                    break;
                                case 1940417614:
                                    if (lowerCase.equals("united kingdom")) {
                                        str = "GB";
                                    }
                                    break;
                                case 1945462417:
                                    if (lowerCase.equals("nigeria")) {
                                        str = "NG";
                                    }
                                    break;
                                case 1979950761:
                                    if (lowerCase.equals("senegal")) {
                                        str = "SN";
                                    }
                                    break;
                                case 2018291615:
                                    if (lowerCase.equals("sierra leone")) {
                                        str = "SL";
                                    }
                                    break;
                                case 2058918983:
                                    if (lowerCase.equals("ireland")) {
                                        str = "IE";
                                    }
                                    break;
                                case 2062757159:
                                    if (lowerCase.equals("malayalam")) {
                                        str = "IN";
                                    }
                                    break;
                                case 2094882497:
                                    if (lowerCase.equals("philippines")) {
                                        str = "PH";
                                    }
                                    break;
                            }
                            if (str != null) {
                            }
                        }
                    }
                    if (str != null) {
                        imageView.setVisibility(0);
                        String strB = a0.a.b("https://flagcdn.com/48x36/", str.toLowerCase(Locale.ROOT), ".png");
                        y2.d dVarA2 = y2.a.a(imageView.getContext());
                        h3.g.a aVar2 = new h3.g.a(imageView.getContext());
                        aVar2.f23766c = strB;
                        aVar2.d(imageView);
                        aVar2.b(true);
                        aVar2.f23768e = new rh.b(channelIconView, cVar);
                        dVarA2.a(aVar2.a());
                    } else {
                        channelIconView.f(cVar);
                    }
                } else {
                    channelIconView.f(cVar);
                }
            }
            TextView textView = iVar.f33117c;
            if (!jg.d.f25667a || cVar.f29017a.k()) {
                strF = cVar.f29018b;
            } else {
                ah.a.f(20736102105088L, xa.k.f36809a);
                strF = androidx.appcompat.view.menu.r.f(cVar.f29022f, "Sample Category ");
            }
            textView.setText(strF);
            final p3 p3Var = p3.this;
            p3Var.f33101q.f(iVar.itemView, cVar, true);
            iVar.itemView.setOnClickListener(new g0(2, p3Var, cVar));
            iVar.itemView.setOnLongClickListener(new View.OnLongClickListener() { // from class: sh.q3
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    cc.n nVar = ag.g0.f588c;
                    p3 p3Var2 = p3Var;
                    Integer num = 1;
                    if (p3Var2.f33100p + ((long) (num.doubleValue() * 1000)) < System.currentTimeMillis() + ag.g0.f586a) {
                        return p3Var2.i(cVar);
                    }
                    return true;
                }
            });
        }
    }

    public final class d extends mh.a<j, ng.e> {

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ WeakReference f33108a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f33109b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ ng.e f33110c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ d f33111d;

            public a(WeakReference weakReference, j jVar, ng.e eVar, d dVar) {
                this.f33108a = weakReference;
                this.f33109b = jVar;
                this.f33110c = eVar;
                this.f33111d = dVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                View view;
                ng.e eVar = this.f33110c;
                j jVar = this.f33109b;
                try {
                    WeakReference weakReference = this.f33108a;
                    if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                        if (kotlin.jvm.internal.l.a(jVar.f33126k, eVar.f29045c + eVar.f29054m)) {
                            d dVar = this.f33111d;
                            cc.n nVar = ag.g0.f588c;
                            ag.g0.d(new ah.n3(p3.this, eVar, jVar, dVar, 4));
                        }
                    }
                } catch (Exception e10) {
                    ag.g0.b(e10, null);
                }
            }
        }

        public d() {
            super(p3.this.f33101q.f32957n, new n3(p3.this, 1));
        }

        @Override // mh.a
        public final void f(RecyclerView.d0 d0Var) {
            j jVar = (j) d0Var;
            jVar.f33126k = null;
            jVar.f33127l = null;
        }

        public final void g(j jVar, ng.e eVar, ng.h hVar, ng.c cVar) {
            String strA;
            long jDoubleValue;
            TextView textView = jVar.f33121e;
            String strF = "";
            if (!((Boolean) p3.this.f33095k.getValue()).booleanValue()) {
                boolean z10 = vh.m1.f35931a;
                strA = vh.m1.g(cVar, eVar);
            } else if (hVar == null) {
                strA = "";
            } else if (((Number) p3.this.j.getValue()).intValue() >= 0 || !hVar.x()) {
                strA = jg.d.f25667a ? jg.d.a() : hVar.k();
            } else {
                boolean z11 = vh.m1.f35931a;
                strA = vh.m1.g(cVar, eVar);
            }
            textView.setText(strA);
            TextView textView2 = jVar.f33122f;
            if (textView2 != null) {
                textView2.setVisibility(0);
                if (((Boolean) p3.this.f33095k.getValue()).booleanValue() && hVar != null) {
                    int i10 = hVar.f29071h;
                    if (i10 != 0 && hVar.f29072i != 0 && hVar.j != null) {
                        TextView textView3 = jVar.f33122f;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        textView3.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29071h + "." + hVar.f29072i + " — " + hVar.j);
                    } else if (i10 == 0 || hVar.f29072i == 0) {
                        int i11 = hVar.f29072i;
                        if (i11 != 0 && hVar.j != null) {
                            TextView textView4 = jVar.f33122f;
                            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                            textView4.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i + " — " + hVar.j);
                        } else if (i11 != 0) {
                            TextView textView5 = jVar.f33122f;
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            textView5.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i);
                        } else {
                            String str = hVar.j;
                            if (str != null) {
                                jVar.f33122f.setText(str);
                            } else {
                                jVar.f33122f.setVisibility(p3.this.f33101q.f32955l ? 4 : 8);
                            }
                        }
                    } else {
                        TextView textView6 = jVar.f33122f;
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        textView6.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29071h + "." + hVar.f29072i);
                    }
                } else {
                    jVar.f33122f.setText("");
                }
            }
            TextView textView7 = jVar.f33123g;
            if (textView7 != null) {
                textView7.setText((hVar == null || hVar.x()) ? "" : a9.b.c(vh.j1.f(hVar.u(), vh.j1.f35898a), aw.ky, vh.j1.f(hVar.v(), vh.j1.f35898a)));
            }
            TextView textView8 = jVar.f33124h;
            if (textView8 != null) {
                if (hVar != null && !hVar.x()) {
                    strF = vh.j1.f(hVar.u(), vh.j1.f35898a);
                }
                textView8.setText(strF);
            }
            if (hVar == null || hVar.x()) {
                jVar.f33125i.setVisibility(4);
                return;
            }
            if (((Number) p3.this.f33093h.getValue()).intValue() == 0 || !eVar.f29052k) {
                jDoubleValue = 0;
            } else {
                cc.n nVar = ag.g0.f588c;
                jDoubleValue = (long) (((Number) p3.this.f33093h.getValue()).doubleValue() * 3600000);
            }
            jVar.f33125i.b(hVar, jDoubleValue);
            jVar.f33125i.setVisibility(0);
        }

        /* JADX WARN: Code duplicated, block: B:91:0x01cf  */
        /* JADX WARN: Code duplicated, block: B:94:0x01d8  */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v32 */
        /* JADX WARN: Type inference failed for: r0v33, types: [cc.j] */
        /* JADX WARN: Type inference failed for: r0v39, types: [nh.u] */
        /* JADX WARN: Type inference failed for: r0v50, types: [nh.u] */
        /* JADX WARN: Type inference failed for: r0v64 */
        /* JADX WARN: Type inference failed for: r0v65 */
        /* JADX WARN: Type inference failed for: r0v7 */
        /* JADX WARN: Type inference failed for: r0v75 */
        /* JADX WARN: Type inference failed for: r0v76 */
        /* JADX WARN: Type inference failed for: r0v77 */
        /* JADX WARN: Type inference failed for: r0v78 */
        /* JADX WARN: Type inference failed for: r0v8, types: [T] */
        /* JADX WARN: Type inference failed for: r15v0 */
        /* JADX WARN: Type inference failed for: r15v1, types: [java.lang.ref.WeakReference] */
        /* JADX WARN: Type inference failed for: r15v18 */
        @Override // mh.a
        /* JADX INFO: renamed from: h, reason: merged with bridge method [inline-methods] */
        public final void e(j jVar, ng.e eVar) {
            View view;
            ?? r10;
            final p3 p3Var;
            ?? r11;
            ?? r12;
            ?? r13;
            String strF;
            String string;
            d dVar = this;
            j jVar2 = jVar;
            final ng.e eVar2 = eVar;
            jVar2.f33126k = eVar2.f29045c + eVar2.f29054m;
            View view2 = jVar2.j;
            Integer num = jVar2.f33129n;
            TextView textView = jVar2.f33121e;
            TextView textView2 = jVar2.f33119c;
            p3 p3Var2 = p3.this;
            k3 k3Var = p3Var2.f33101q;
            cc.n nVar = p3Var2.f33103s;
            Activity activity = p3Var2.f33086a;
            cc.n nVar2 = p3Var2.f33095k;
            final ng.c cVar = (ng.c) p3Var2.f33098n.f5588a;
            if (cVar == null) {
                cVar = k3Var.u;
            }
            if (kotlin.jvm.internal.l.a(jVar2.f33127l, eVar2.f29043a)) {
                num = num;
                view = null;
            } else {
                jVar2.f33118b.c(eVar2);
                String str = "";
                view = null;
                if (textView2 != null) {
                    ah.e2.f761a.getClass();
                    int iJ = ah.v1.j(ah.e2.f769i, eVar2, cVar, 4);
                    Integer numValueOf = Integer.valueOf(iJ);
                    if (1 > iJ || iJ >= 10000) {
                        numValueOf = null;
                    }
                    if (numValueOf == null || (string = numValueOf.toString()) == null) {
                        string = "";
                    }
                    textView2.setText(string);
                }
                TextView textView3 = jVar2.f33120d;
                if (((Boolean) nVar2.getValue()).booleanValue() && ((Number) p3Var2.j.getValue()).intValue() >= 0) {
                    if ((cVar != null ? cVar.f29017a : null) == og.i.New) {
                        if (textView2 == null) {
                            boolean z10 = vh.m1.f35931a;
                            String strG = vh.m1.g(cVar, eVar2);
                            ng.c cVar2 = eVar2.f29048f;
                            strF = v8.d(strG, " [", cVar2 != null ? cVar2.f29018b : null, "]");
                        } else {
                            boolean z11 = vh.m1.f35931a;
                            String strF2 = vh.m1.f(eVar2);
                            ng.c cVar3 = eVar2.f29048f;
                            strF = v8.d(strF2, " [", cVar3 != null ? cVar3.f29018b : null, "]");
                        }
                    } else if (textView2 == null) {
                        boolean z12 = vh.m1.f35931a;
                        strF = vh.m1.g(cVar, eVar2);
                    } else {
                        boolean z13 = vh.m1.f35931a;
                        strF = vh.m1.f(eVar2);
                    }
                    str = strF;
                }
                textView3.setText(str);
                com.google.android.gms.common.api.internal.n.g(jVar2.f33128m, eVar2, activity);
                jVar2.f33127l = eVar2.f29043a;
                k3Var.f(jVar2.itemView, eVar2, p3Var2.f33092g == null);
                jVar2.itemView.setOnLongClickListener(new r3(0, p3Var2, eVar2));
            }
            if (activity instanceof PlayerActivity) {
                nh.u uVar = ((PlayerActivity) activity).f33401o;
                if (uVar == null) {
                    r12 = uVar;
                    r12 = view;
                }
                r12 = uVar;
                if (r12.f29190b.equals(eVar2)) {
                    nh.u uVar2 = ((PlayerActivity) activity).f33401o;
                    if (uVar2 == null) {
                        r13 = uVar2;
                        r13 = view;
                    }
                    r13 = uVar2;
                    if (r13.g()) {
                        textView.setTextColor(((Number) ((cc.j) nVar.getValue()).f5589b).intValue());
                    } else {
                        textView.setTextColor(num != null ? num.intValue() : ((Number) ((cc.j) nVar.getValue()).f5588a).intValue());
                    }
                } else {
                    textView.setTextColor(num != null ? num.intValue() : ((Number) ((cc.j) nVar.getValue()).f5588a).intValue());
                }
            }
            final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
            cc.j<Long, ng.h> jVar3 = p3.f33085v.get(eVar2.f29043a);
            if (jVar3 != null) {
                Object obj = jVar3.f5589b;
                if (((Boolean) nVar2.getValue()).booleanValue()) {
                    cc.n nVar3 = ag.g0.f588c;
                    if (ag.h0.t(10) + ((Number) jVar3.f5588a).longValue() < System.currentTimeMillis() + ag.g0.f586a) {
                        r11 = jVar3;
                        r11 = view;
                    } else {
                        ng.h hVar = (ng.h) obj;
                        long jU = hVar.u();
                        long jV = hVar.v();
                        long jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                        if (jU > jCurrentTimeMillis || jCurrentTimeMillis > jV) {
                            r11 = jVar3;
                            r11 = view;
                        }
                    }
                } else {
                    r11 = jVar3;
                    r11 = view;
                }
                if (r11 != 0) {
                    r10 = (ng.h) r11.f5589b;
                } else {
                    r10 = view;
                }
            } else {
                r10 = view;
            }
            a0Var.f27018a = r10;
            if (r10 != 0 || !((Boolean) nVar2.getValue()).booleanValue()) {
                p3Var = p3Var2;
            } else if (vh.m1.p(view)) {
                cc.n nVar4 = ag.g0.f588c;
                p3Var = p3Var2;
                ag.g0.d(new oh.g(p3Var, eVar2, jVar2, dVar, cVar));
                dVar = this;
                jVar2 = jVar;
                eVar2 = eVar;
            } else {
                p3Var = p3Var2;
                cc.n nVar5 = ag.g0.f588c;
                dVar = this;
                jVar2 = jVar;
                eVar2 = eVar;
                ag.g0.d(new ah.n3(p3Var, eVar2, jVar2, dVar, 4));
            }
            dVar.g(jVar2, eVar2, (ng.h) a0Var.f27018a, cVar);
            if (view2 != null) {
                view2.setVisibility(jVar2.itemView.isInTouchMode() ? 0 : 8);
                view2.setOnClickListener(new View.OnClickListener() { // from class: sh.s3
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view3) {
                        p3.h(p3Var, cVar, eVar2, a0Var.f27018a, null, 24);
                    }
                });
            }
            jVar2.itemView.setOnClickListener(new View.OnClickListener() { // from class: sh.t3
                /* JADX WARN: Multi-variable type inference failed */
                @Override // android.view.View.OnClickListener
                public final void onClick(View view3) {
                    cc.n nVar6 = ag.g0.f588c;
                    p3 p3Var3 = p3Var;
                    long j = p3Var3.f33099o;
                    cc.n nVar7 = p3Var3.f33093h;
                    ShowDescriptionView showDescriptionView = p3Var3.f33092g;
                    if (j + ((long) 1000) < System.currentTimeMillis() + ag.g0.f586a) {
                        p3Var3.f33100p = System.currentTimeMillis() + ag.g0.f586a;
                        boolean zBooleanValue = ((Boolean) p3Var3.f33096l.getValue()).booleanValue();
                        ng.e eVar3 = eVar2;
                        if (zBooleanValue && !kotlin.jvm.internal.l.a(p3Var3.f33097m, eVar3)) {
                            p3Var3.f33097m = eVar3;
                            if (showDescriptionView != null) {
                                ShowDescriptionView.i(showDescriptionView, eVar3);
                                return;
                            }
                            return;
                        }
                        LruCache<String, cc.j<Long, ng.h>> lruCache = p3.f33085v;
                        p3.a.a();
                        if (showDescriptionView != null) {
                            showDescriptionView.k();
                        }
                        int iIntValue = ((Number) nVar7.getValue()).intValue();
                        ng.c cVar4 = cVar;
                        if (iIntValue != 0 && eVar3.f29052k) {
                            kotlin.jvm.internal.a0 a0Var2 = a0Var;
                            if (a0Var2.f27018a != 0) {
                                og.b0.m("live_warp", eVar3.f29045c);
                                p3Var3.f33090e.a(cVar4, eVar3, a0Var2.f27018a, Long.valueOf(((System.currentTimeMillis() + ag.g0.f586a) - ((long) (((Number) nVar7.getValue()).doubleValue() * 3600000))) - ((ng.h) a0Var2.f27018a).u()));
                                return;
                            }
                        }
                        og.b0.m("live_channel", eVar3.f29045c);
                        p3Var3.f33089d.invoke(cVar4, eVar3);
                    }
                }
            });
            if (vh.m1.p(view) || !((Boolean) nVar2.getValue()).booleanValue()) {
                return;
            }
            cc.n nVar6 = ag.g0.f588c;
            Integer num2 = 60;
            long jDoubleValue = (long) (num2.doubleValue() * 1000);
            ListWDesc listWDesc = p3Var.f33087b;
            a aVar = new a(listWDesc != null ? new WeakReference(listWDesc) : view, jVar2, eVar2, dVar);
            if (jDoubleValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jDoubleValue);
            }
        }
    }

    public final class e extends mh.a<k, cc.j<? extends Long, ? extends String>> {
        public e() {
            super(p3.this.f33101q.f32960q, new s1(1));
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            String string;
            k kVar = (k) d0Var;
            final cc.j jVar = (cc.j) obj;
            TextView textView = kVar.f33130b;
            String str = (String) jVar.f5589b;
            cc.n nVar = ag.g0.f588c;
            if (kotlin.jvm.internal.l.a(str, vh.j1.l((System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(1)))) {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yesterday);
            } else if (kotlin.jvm.internal.l.a(str, vh.j1.l(System.currentTimeMillis() + ag.g0.f586a))) {
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.today);
            } else {
                if (kotlin.jvm.internal.l.a(str, vh.j1.l(ag.h0.r(1) + System.currentTimeMillis() + ag.g0.f586a))) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.tomorrow);
                } else {
                    string = (String) jVar.f5589b;
                }
            }
            if (string.length() > 0) {
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            }
            textView.setText(string);
            final p3 p3Var = p3.this;
            p3Var.f33101q.f(kVar.itemView, jVar, true);
            kVar.itemView.setOnClickListener(new View.OnClickListener() { // from class: sh.w3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    p3 p3Var2 = p3Var;
                    if (p3Var2.f33101q.j) {
                        return;
                    }
                    p3Var2.j(jVar);
                }
            });
        }
    }

    public final class f extends mh.a<k, cc.j<? extends Long, ? extends String>> {
        public f() {
            super(R.layout.cell_day_sbs_small, new og.q(5));
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            k kVar = (k) d0Var;
            cc.j jVar = (cc.j) obj;
            kVar.f33130b.setText(vh.j1.f35909m.get().format(Long.valueOf(vh.j1.k(((Number) jVar.f5588a).longValue()))));
            p3 p3Var = p3.this;
            p3Var.f33101q.f(kVar.itemView, jVar, true);
            kVar.itemView.setOnClickListener(new oh.q1(1, p3Var, jVar));
        }
    }

    public final class g extends mh.a<l, ng.h> {
        public g() {
            super(p3.this.f33101q.f32958o, new og.p(14));
        }

        /* JADX WARN: Code duplicated, block: B:58:0x01a2  */
        /* JADX WARN: Code duplicated, block: B:87:0x0254  */
        /* JADX WARN: Code duplicated, block: B:89:0x0267  */
        /* JADX WARN: Code duplicated, block: B:92:0x027e  */
        /* JADX WARN: Multi-variable type inference failed */
        @Override // mh.a
        public final void e(RecyclerView.d0 d0Var, Object obj) {
            boolean z10;
            String strR;
            long jU;
            long jCurrentTimeMillis;
            int iIntValue;
            l lVar = (l) d0Var;
            final ng.h hVar = (ng.h) obj;
            long jV = hVar.v();
            cc.n nVar = ag.g0.f588c;
            int i10 = 8;
            int i11 = 0;
            if (jV < System.currentTimeMillis() + ag.g0.f586a) {
                lVar.f33131b.setVisibility(0);
                ah.e2.f761a.getClass();
                ng.e eVarH = ah.i0.h(ah.e2.f765e, hVar.f29064a);
                if (eVarH == null || !eVarH.f29052k || eVarH.p() > hVar.u()) {
                    lVar.f33131b.setIcon(239);
                } else {
                    lVar.f33131b.setIcon(729);
                }
                TextView textView = lVar.f33133d;
                if (textView != null) {
                    textView.setText(androidx.appcompat.app.s.f(vh.j1.f(hVar.u(), vh.j1.f35898a), aw.ky, vh.j1.f(hVar.v(), vh.j1.f35898a), "   ", vh.j1.d(hVar.u(), p3.this.f33086a.getResources())));
                }
                TextView textView2 = lVar.f33134e;
                if (textView2 != null) {
                    textView2.setText(vh.j1.f(hVar.u(), vh.j1.f35898a));
                }
                LiveProgressView liveProgressView = lVar.f33132c;
                if (liveProgressView != null) {
                    liveProgressView.setVisibility(8);
                }
            } else if (hVar.u() < System.currentTimeMillis() + ag.g0.f586a) {
                lVar.f33131b.setVisibility(0);
                lVar.f33131b.setIcon(2034);
                TextView textView3 = lVar.f33133d;
                if (textView3 != null) {
                    textView3.setText(vh.j1.f(hVar.u(), vh.j1.f35898a) + aw.ky + vh.j1.f(hVar.v(), vh.j1.f35898a));
                }
                TextView textView4 = lVar.f33134e;
                if (textView4 != null) {
                    textView4.setText(vh.j1.f(hVar.u(), vh.j1.f35898a));
                }
                LiveProgressView liveProgressView2 = lVar.f33132c;
                if (liveProgressView2 != null) {
                    liveProgressView2.setVisibility(0);
                }
                LiveProgressView liveProgressView3 = lVar.f33132c;
                if (liveProgressView3 != null) {
                    int i12 = LiveProgressView.f33741e;
                    liveProgressView3.b(hVar, 0L);
                }
            } else {
                ah.e2.f761a.getClass();
                if (ah.e2.f767g.f(hVar.A())) {
                    lVar.f33131b.setVisibility(0);
                    lVar.f33131b.setIcon(31);
                } else {
                    lVar.f33131b.setVisibility(4);
                }
                TextView textView5 = lVar.f33133d;
                if (textView5 != null) {
                    textView5.setText(androidx.appcompat.app.s.f(vh.j1.f(hVar.u(), vh.j1.f35898a), aw.ky, vh.j1.f(hVar.v(), vh.j1.f35898a), "   ", vh.j1.d(hVar.u(), p3.this.f33086a.getResources())));
                }
                TextView textView6 = lVar.f33134e;
                if (textView6 != null) {
                    textView6.setText(vh.j1.f(hVar.u(), vh.j1.f35898a));
                }
                LiveProgressView liveProgressView4 = lVar.f33132c;
                if (liveProgressView4 != null) {
                    liveProgressView4.setVisibility(8);
                }
            }
            Activity activity = p3.this.f33086a;
            if (activity instanceof PlayerActivity) {
                nh.u uVar = ((PlayerActivity) activity).f33401o;
                if (uVar == null) {
                    uVar = null;
                }
                if (kotlin.jvm.internal.l.a(uVar.f29192d, hVar)) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            } else {
                z10 = false;
            }
            if (z10) {
                lVar.f33131b.setVisibility(0);
                lVar.f33131b.setIcon(1035);
                lVar.f33131b.setColor(((Number) ((cc.j) p3.this.f33103s.getValue()).f5589b).intValue());
            } else {
                p3 p3Var = p3.this;
                if (p3Var.f33086a instanceof PlayerActivity) {
                    lVar.f33131b.setColor(((Number) ((cc.j) p3Var.f33103s.getValue()).f5588a).intValue());
                }
            }
            TextView textView7 = lVar.f33135f;
            if (jg.d.f25667a) {
                strR = jg.d.a();
            } else {
                strR = lVar.f33136g == null ? hVar.r() : hVar.k();
            }
            textView7.setText(strR);
            TextView textView8 = lVar.f33135f;
            if (z10) {
                iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5589b).intValue();
            } else {
                Activity activity2 = p3.this.f33086a;
                if (activity2 instanceof PlayerActivity) {
                    nh.u uVar2 = ((PlayerActivity) activity2).f33401o;
                    if ((uVar2 != null ? uVar2 : null).f29192d == null) {
                        jU = hVar.u();
                        long jV2 = hVar.v();
                        jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                        if (jU <= jCurrentTimeMillis) {
                            iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                        } else {
                            iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                        }
                    } else {
                        if (kotlin.jvm.internal.l.a((uVar2 != null ? uVar2 : null).f29190b.f29043a, hVar.f29064a)) {
                            iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                        } else {
                            jU = hVar.u();
                            long jV3 = hVar.v();
                            jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                            if (jU <= jCurrentTimeMillis) {
                                iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                            } else {
                                iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                            }
                        }
                    }
                } else {
                    jU = hVar.u();
                    long jV4 = hVar.v();
                    jCurrentTimeMillis = System.currentTimeMillis() + ag.g0.f586a;
                    if (jU <= jCurrentTimeMillis || jCurrentTimeMillis > jV4) {
                        iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5588a).intValue();
                    } else {
                        iIntValue = ((Number) ((cc.j) p3.this.f33103s.getValue()).f5589b).intValue();
                    }
                }
            }
            textView8.setTextColor(iIntValue);
            TextView textView9 = lVar.f33136g;
            if (textView9 != null) {
                textView9.setVisibility(0);
                int i13 = hVar.f29071h;
                if (i13 != 0 && hVar.f29072i != 0 && hVar.j != null) {
                    TextView textView10 = lVar.f33136g;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    textView10.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29071h + "." + hVar.f29072i + " — " + hVar.j);
                } else if (i13 == 0 || hVar.f29072i == 0) {
                    int i14 = hVar.f29072i;
                    if (i14 != 0 && hVar.j != null) {
                        TextView textView11 = lVar.f33136g;
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        textView11.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i + " — " + hVar.j);
                    } else if (i14 != 0) {
                        TextView textView12 = lVar.f33136g;
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        textView12.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29072i);
                    } else {
                        String str = hVar.j;
                        if (str != null) {
                            lVar.f33136g.setText(str);
                        } else {
                            lVar.f33136g.setVisibility(p3.this.f33101q.f32955l ? 4 : 8);
                        }
                    }
                } else {
                    TextView textView13 = lVar.f33136g;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    textView13.setText(studio.scillarium.ottnavigator.b.a.a().getString(R.string.browse_description_series_number) + " " + hVar.f29071h + "." + hVar.f29072i);
                }
            }
            View view = lVar.f33137h;
            if (view != null) {
                if (lVar.itemView.isInTouchMode() && hVar.f29073k != null) {
                    i10 = 0;
                }
                view.setVisibility(i10);
                View view2 = lVar.f33137h;
                final p3 p3Var2 = p3.this;
                view2.setOnClickListener(new View.OnClickListener() { // from class: sh.x3
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view3) {
                        ng.h hVar2 = hVar;
                        new n(hVar2, hVar2.f29073k, false).m(p3Var2.f33086a);
                    }
                });
            }
            p3 p3Var3 = p3.this;
            p3Var3.f33101q.f(lVar.itemView, hVar, p3Var3.f33092g == null);
            lVar.itemView.setOnClickListener(new y3(i11, p3.this, hVar));
        }
    }

    public static final class h extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f33115b;

        public h(View view) {
            super(view);
            this.f33115b = (TextView) view.findViewById(R.id.back_title);
        }
    }

    public static final class i extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33116b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33117c;

        public i(View view) {
            super(view);
            this.f33116b = (ChannelIconView) view.findViewById(R.id.category_icon);
            this.f33117c = (TextView) view.findViewById(R.id.category_title);
        }
    }

    public final class j extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ChannelIconView f33118b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f33119c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33120d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33121e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f33122f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final TextView f33123g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f33124h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final LiveProgressView f33125i;
        public final View j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f33126k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public String f33127l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final StackedIconView f33128m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final Integer f33129n;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public j(p3 p3Var, View view) {
            super(view);
            Activity activity = p3Var.f33086a;
            this.f33118b = (ChannelIconView) view.findViewById(R.id.icon);
            this.f33119c = (TextView) view.findViewById(R.id.ch_number);
            TextView textView = (TextView) view.findViewById(R.id.channel_title);
            this.f33120d = textView;
            TextView textView2 = (TextView) view.findViewById(R.id.show_title);
            this.f33121e = textView2;
            this.f33122f = (TextView) view.findViewById(R.id.show_sub_title);
            this.f33123g = (TextView) view.findViewById(R.id.show_time_frame);
            this.f33124h = (TextView) view.findViewById(R.id.show_time_frame_short);
            this.f33125i = (LiveProgressView) view.findViewById(R.id.show_progress);
            this.j = view.findViewById(R.id.btn_go_deeper);
            StackedIconView stackedIconView = (StackedIconView) view.findViewById(R.id.indicators_channel);
            this.f33128m = stackedIconView;
            cc.n nVar = kg.d3.f26534e;
            Integer numB = kg.d3.a.b(kg.g3.f26687i0.y(true));
            if (numB != null) {
                textView.setTextColor(numB.intValue());
            }
            Integer numB2 = kg.d3.a.b(kg.g3.f26692j0.y(true));
            if (numB2 != null) {
                int iIntValue = numB2.intValue();
                textView2.setTextColor(iIntValue);
                this.f33129n = Integer.valueOf(iIntValue);
            }
            if (((Number) p3Var.j.getValue()).intValue() > 0) {
                boolean z10 = vh.m1.f35931a;
                textView.setTextSize(0, vh.m1.d(R.attr.font_large, activity));
                if (numB == null) {
                    textView.setTextColor(((Number) ((cc.j) p3Var.f33103s.getValue()).f5589b).intValue());
                }
                textView2.setTextSize(0, vh.m1.d(R.attr.font_normal, activity));
            }
            com.google.android.gms.common.api.internal.n.e(stackedIconView);
        }
    }

    public static final class k extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f33130b;

        public k(View view) {
            super(view);
            this.f33130b = (TextView) view.findViewById(R.id.day_heading);
        }
    }

    public static final class l extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MaterialIconView f33131b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final LiveProgressView f33132c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f33133d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33134e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f33135f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final TextView f33136g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final View f33137h;

        public l(View view) {
            super(view);
            this.f33131b = (MaterialIconView) view.findViewById(R.id.icon);
            this.f33132c = (LiveProgressView) view.findViewById(R.id.show_progress);
            this.f33133d = (TextView) view.findViewById(R.id.timeframe);
            this.f33134e = (TextView) view.findViewById(R.id.timeframe_short);
            this.f33135f = (TextView) view.findViewById(R.id.show_title);
            this.f33136g = (TextView) view.findViewById(R.id.show_sub_title);
            this.f33137h = view.findViewById(R.id.btn_go_deeper_info);
        }
    }

    public static final class m implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33138a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f33139b;

        public m(WeakReference weakReference, p3 p3Var) {
            this.f33138a = weakReference;
            this.f33139b = p3Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            androidx.lifecycle.k lifecycle;
            androidx.lifecycle.k.b bVarB;
            View view;
            p3 p3Var = this.f33139b;
            try {
                WeakReference weakReference = this.f33138a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    Activity activity = p3Var.f33086a;
                    ComponentActivity componentActivity = activity instanceof ComponentActivity ? (ComponentActivity) activity : null;
                    if (componentActivity != null && (lifecycle = componentActivity.getLifecycle()) != null && (bVarB = lifecycle.b()) != null && bVarB.a(androidx.lifecycle.k.b.f2960e)) {
                        Object objE = p3Var.f33101q.e();
                        if (objE instanceof ng.e) {
                            ShowDescriptionView.b(p3Var.f33092g, objE, null, 12);
                        }
                        p3.b(p3Var, objE);
                    }
                    p3Var.c();
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class n implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33140a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f33141b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f33142c;

        public n(WeakReference weakReference, p3 p3Var, Object obj) {
            this.f33140a = weakReference;
            this.f33141b = p3Var;
            this.f33142c = obj;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            View view;
            try {
                WeakReference weakReference = this.f33140a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    p3 p3Var = this.f33141b;
                    cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
                    p3.h(p3Var, (ng.c) jVar.f5588a, (ng.e) jVar.f5589b, this.f33142c, null, 24);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class o implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33143a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f33144b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f33145c;

        public o(WeakReference weakReference, p3 p3Var, Object obj) {
            this.f33143a = weakReference;
            this.f33144b = p3Var;
            this.f33145c = obj;
        }

        @Override // java.lang.Runnable
        public final void run() {
            View view;
            try {
                WeakReference weakReference = this.f33143a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    p3.a(this.f33144b, this.f33145c);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class p implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33146a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f33147b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f33148c;

        public p(WeakReference weakReference, p3 p3Var, Object obj) {
            this.f33146a = weakReference;
            this.f33147b = p3Var;
            this.f33148c = obj;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            View view;
            try {
                WeakReference weakReference = this.f33146a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    p3 p3Var = this.f33147b;
                    cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
                    p3.h(p3Var, (ng.c) jVar.f5588a, (ng.e) jVar.f5589b, this.f33148c, null, 24);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class q implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33149a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ p3 f33150b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f33151c;

        public q(WeakReference weakReference, p3 p3Var, Object obj) {
            this.f33149a = weakReference;
            this.f33150b = p3Var;
            this.f33151c = obj;
        }

        @Override // java.lang.Runnable
        public final void run() {
            View view;
            try {
                WeakReference weakReference = this.f33149a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    p3.a(this.f33150b, this.f33151c);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public p3(Activity activity, ListWDesc listWDesc, boolean z10, ng.c cVar, ng.e eVar, Object obj, pc.p pVar, pc.r rVar, ah.v2 v2Var, boolean z11) {
        this.f33086a = activity;
        this.f33087b = listWDesc;
        this.f33088c = z10;
        this.f33089d = pVar;
        this.f33090e = rVar;
        this.f33091f = v2Var;
        ShowDescriptionView showDescriptionView = listWDesc.f33733b;
        ShowDescriptionView showDescriptionView2 = listWDesc.f33732a;
        if (showDescriptionView2.getVisibility() == 0) {
            showDescriptionView = showDescriptionView2;
        } else if (showDescriptionView.getVisibility() != 0) {
            showDescriptionView = null;
        }
        this.f33092g = showDescriptionView;
        this.f33093h = new cc.n(new ah.z(16));
        this.f33094i = new cc.n(new ah.q2(15));
        this.j = new cc.n(new ah.x1(15));
        int i10 = 13;
        this.f33095k = new cc.n(new ah.s3(13));
        this.f33096l = new cc.n(new ah.e(17));
        this.f33098n = new cc.j(null, null);
        k3 k3Var = new k3(activity, this, listWDesc);
        this.f33101q = k3Var;
        if (showDescriptionView != null) {
            ShowDescriptionView.h(showDescriptionView, z10, 2);
        }
        if (showDescriptionView != null) {
            showDescriptionView.c(true);
        }
        if (!z11 && showDescriptionView != null) {
            showDescriptionView.setValidateNumOfConnectionsForPreview(false);
        }
        if (k3Var.j) {
            if (showDescriptionView != null) {
                showDescriptionView.setMaxNextShows(0);
            }
            if (showDescriptionView != null) {
                showDescriptionView.setMaxPrevShows(0);
            }
            if (showDescriptionView != null) {
                View view = showDescriptionView.f33817l;
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) (view != null ? view.getLayoutParams() : null);
                marginLayoutParams.setMargins(0, 0, 0, 0);
                marginLayoutParams.width = -1;
                marginLayoutParams.height = -1;
            }
            RecyclerView grid = listWDesc.getGrid();
            grid.addOnLayoutChangeListener(new l3(k3Var, grid));
        } else {
            mh.p<Object> pVarD = k3Var.d(listWDesc.getGrid(), -1);
            k3Var.f32950f = dc.b0.g(new cc.j(1, pVarD), new cc.j(2, pVarD), new cc.j(3, pVarD), new cc.j(4, pVarD));
        }
        h(this, cVar, eVar, obj, null, 24);
        c();
        this.f33103s = new cc.n(new ah.i4(this, i10));
    }

    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.Object, java.util.Map] */
    public static final void a(p3 p3Var, Object obj) {
        ArrayList arrayList = new ArrayList();
        k3 k3Var = p3Var.f33101q;
        mh.p pVar = (mh.p) k3Var.f32950f.get(Integer.valueOf(k3Var.f32951g));
        for (Object obj2 : pVar != null ? pVar.k() : dc.u.f21755a) {
            if (obj2 instanceof ng.e) {
                arrayList.add(obj2);
            } else if ((obj2 instanceof ng.c) && (vh.c0.f35794c || !((ng.c) obj2).f29017a.k())) {
                arrayList.add(obj2);
            }
        }
        new n2(arrayList, obj, new o3(arrayList, obj, p3Var)).m(p3Var.f33086a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final void b(p3 p3Var, Object obj) {
        WeakReference weakReference;
        if (kg.g3.f26743r4.l(true) && !p3Var.f33088c) {
            ng.e eVar = null;
            if (!(obj instanceof ng.e)) {
                p3Var.f33102r = null;
                return;
            }
            cc.j<? extends WeakReference<ng.e>, Integer> jVar = p3Var.f33102r;
            if (jVar != null && (weakReference = (WeakReference) jVar.f5588a) != null) {
                eVar = (ng.e) weakReference.get();
            }
            cc.j<? extends WeakReference<ng.e>, Integer> jVar2 = p3Var.f33102r;
            int iIntValue = jVar2 != null ? ((Number) jVar2.f5589b).intValue() : 0;
            if (!obj.equals(eVar)) {
                p3Var.f33102r = new cc.j(new WeakReference(obj), 1);
                return;
            }
            p3Var.f33102r = new cc.j(new WeakReference(obj), Integer.valueOf(iIntValue + 1));
            if (iIntValue == 3) {
                cc.n nVar = ag.g0.f588c;
                pc.p<ng.c, ng.e, cc.r> pVar = p3Var.f33089d;
                ng.c cVar = (ng.c) p3Var.f33098n.f5588a;
                if (cVar == null) {
                    cVar = p3Var.f33101q.u;
                }
                pVar.invoke(cVar, obj);
            }
        }
    }

    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public static boolean g(p3 p3Var, boolean z10, int i10) throws Throwable {
        char c10 = (i10 & 1) != 0 ? (char) 65535 : (char) 2;
        boolean z11 = (i10 & 2) != 0 ? false : z10;
        boolean z12 = (i10 & 4) == 0;
        k3 k3Var = p3Var.f33101q;
        p3 p3Var2 = k3Var.f32946b;
        int i11 = 13;
        int i12 = 17;
        if (k3Var.j) {
            int i13 = k3Var.f32951g;
            if (i13 != 1) {
                if (i13 == 2) {
                    ng.c cVar = (ng.c) p3Var2.f33098n.f5588a;
                    mh.p pVar = (mh.p) k3Var.f32950f.get(2);
                    Object objH = pVar != null ? pVar.h() : null;
                    if (cVar != null && (objH instanceof ng.e)) {
                        k3Var.f32953i.put(cVar, (ng.e) objH);
                    }
                } else if (i13 == 4) {
                    k3Var.f32951g = 3;
                    k3Var.a();
                    mh.p pVar2 = (mh.p) k3Var.f32950f.get(3);
                    if (pVar2 != null) {
                        List listK = pVar2.k();
                        Object objH2 = pVar2.h();
                        cc.n nVar = ag.g0.f588c;
                        k3Var.f32965w = System.currentTimeMillis() + ag.g0.f586a;
                        pVar2.i(listK);
                        pVar2.f(objH2, null);
                        ShowDescriptionView showDescriptionView = p3Var2.f33092g;
                        if (showDescriptionView != null) {
                            ShowDescriptionView.b(showDescriptionView, objH2, null, 14);
                        }
                        pVar2.e();
                    }
                    return true;
                }
            } else if (!z11 && (p3Var2.f33088c || !kg.g3.W0.l(true))) {
                f2.a(p3Var2.f33086a, new ah.f0(p3Var2, i12), new ah.u3(p3Var2, i11), true);
                return true;
            }
        }
        cc.j<? extends ng.c, ng.e> jVar = p3Var.f33098n;
        boolean z13 = z11;
        B b10 = jVar.f5589b;
        A a10 = jVar.f5588a;
        if (b10 != 0) {
            if (c10 >= 3) {
                h(p3Var, (ng.c) a10, null, b10, null, 26);
                return true;
            }
        } else {
            if (a10 != 0 && !((Boolean) p3Var.f33094i.getValue()).booleanValue()) {
                h(p3Var, null, null, p3Var.f33098n.f5588a, null, 27);
                return true;
            }
            if (!z13 && (p3Var.f33088c || (z12 && !kg.g3.W0.l(true)))) {
                f2.a(p3Var.f33086a, new ah.f0(p3Var, i12), new ah.u3(p3Var, i11), true);
                return true;
            }
        }
        return false;
    }

    public static void h(final p3 p3Var, ng.c cVar, ng.e eVar, Object obj, n3 n3Var, int i10) {
        final ng.c cVar2 = (i10 & 1) != 0 ? null : cVar;
        final ng.e eVar2 = (i10 & 2) != 0 ? null : eVar;
        final Object obj2 = (i10 & 4) != 0 ? null : obj;
        final boolean z10 = (i10 & 8) != 0;
        int i11 = 16;
        final n3 n3Var2 = (i10 & 16) != 0 ? null : n3Var;
        p3Var.getClass();
        Activity activity = p3Var.f33086a;
        cc.n nVar = ag.g0.f588c;
        if (p3Var.f33099o + ((long) 1000) < System.currentTimeMillis() + ag.g0.f586a) {
            cc.n nVar2 = ng.b.f29012a;
            if (ng.b.a(4, activity, cVar2, new dh.h(p3Var, i11), new jh.e(p3Var, 6))) {
                return;
            }
            final x xVar = new x(activity);
            ah.e2.f(ah.e2.f761a, new pc.a() { // from class: sh.m3
                /* JADX WARN: Multi-variable type inference failed */
                /* JADX WARN: Type inference failed for: r0v24, types: [T, cc.j] */
                /* JADX WARN: Type inference failed for: r1v2, types: [T, java.util.ArrayList] */
                /* JADX WARN: Type inference failed for: r4v6, types: [T, java.util.ArrayList] */
                @Override // pc.a
                public final Object invoke() {
                    List<Object> listE;
                    kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                    p3 p3Var2 = this.f33028a;
                    boolean zBooleanValue = ((Boolean) p3Var2.f33094i.getValue()).booleanValue();
                    ng.e eVar3 = eVar2;
                    a0Var.f27018a = zBooleanValue ? new cc.j(ng.b.f29013b.getValue(), eVar3) : new cc.j(cVar2, eVar3);
                    kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                    cc.j jVar = (cc.j) a0Var.f27018a;
                    B b10 = jVar.f5589b;
                    if (b10 != 0) {
                        listE = p3Var2.f((ng.e) b10);
                    } else {
                        A a10 = jVar.f5588a;
                        listE = a10 != 0 ? p3Var2.e((ng.c) a10) : p3Var2.d();
                    }
                    ?? arrayList = new ArrayList(listE);
                    a0Var2.f27018a = arrayList;
                    if (arrayList.isEmpty()) {
                        cc.j jVar2 = (cc.j) a0Var.f27018a;
                        if (jVar2.f5588a != 0 && jVar2.f5589b == 0 && z10) {
                            a0Var2.f27018a = new ArrayList(p3Var2.d());
                            a0Var.f27018a = new cc.j(null, null);
                        }
                    }
                    xVar.b();
                    cc.n nVar3 = ag.g0.f588c;
                    Activity activity2 = p3Var2.f33086a;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    z3 z3Var = new z3(activity2 != null ? new WeakReference(activity2) : null, p3Var2, a0Var, obj2, a0Var2, n3Var2);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(z3Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(z3Var, jLongValue);
                    }
                    return cc.r.f5602a;
                }
            });
        }
    }

    public final void c() {
        ShowDescriptionView showDescriptionView = this.f33092g;
        if (showDescriptionView == null) {
            return;
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = 60;
        long jDoubleValue = (long) (num.doubleValue() * 1000);
        m mVar = new m(new WeakReference(showDescriptionView), this);
        if (jDoubleValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(mVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(mVar, jDoubleValue);
        }
    }

    public final ArrayList d() {
        ah.e2.f761a.getClass();
        ArrayList arrayList = new ArrayList(ah.i0.j(ah.e2.f765e, 7));
        if (!this.f33088c && kg.g3.W0.l(true)) {
            return arrayList;
        }
        arrayList.add(0, null);
        return arrayList;
    }

    public final ArrayList e(ng.c cVar) {
        ArrayList arrayList = new ArrayList(100);
        if (!((Boolean) this.f33094i.getValue()).booleanValue()) {
            k3 k3Var = this.f33101q;
            if (!k3Var.j && !k3Var.f32954k) {
                arrayList.add(null);
            }
        }
        ah.e2.f761a.getClass();
        arrayList.addAll(ah.i0.l(ah.e2.f765e, cVar, false, 62));
        return arrayList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r0v6, types: [java.util.List] */
    public final List<Object> f(ng.e eVar) {
        ?? arrayList;
        ArrayList arrayList2;
        String string;
        dc.u uVar = dc.u.f21755a;
        k3 k3Var = this.f33101q;
        if (eVar == null) {
            return k3Var.j ? uVar : Collections.singletonList(null);
        }
        ArrayList arrayList3 = new ArrayList(100);
        if (!k3Var.j) {
            arrayList3.add(null);
        }
        ah.e2.f761a.getClass();
        ah.v0 v0Var = ah.e2.f766f;
        v0Var.getClass();
        if (eVar.a("ext") == null) {
            long jP = eVar.p();
            cc.n nVar = ag.g0.f588c;
            long jB = androidx.appcompat.app.q.b(7, System.currentTimeMillis() + ag.g0.f586a);
            List listJ = ah.v0.j(v0Var, eVar, jP, jB, 0, true, 8);
            ArrayList arrayList4 = new ArrayList(dc.m.O(listJ));
            Iterator it = listJ.iterator();
            while (it.hasNext()) {
                arrayList4.add(new ng.h((fg.c) it.next()));
            }
            long jS = ag.h0.s(1);
            arrayList = new ArrayList((int) ((jB - jP) / jS));
            ng.h hVar = (ng.h) dc.s.c0(arrayList4);
            Long lValueOf = hVar != null ? Long.valueOf(hVar.u()) : null;
            boolean zA = kg.f3.f26626n0.a();
            int i10 = R.string.no_teleguide;
            if (zA && lValueOf != null && lValueOf.longValue() > ag.h0.s(1) + jP && kg.g3.v3.l(true)) {
                long j10 = jP;
                while (j10 < lValueOf.longValue()) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    ArrayList arrayList5 = arrayList3;
                    int i11 = (int) (j10 / 1000);
                    j10 += jS;
                    ng.h hVar2 = new ng.h(i11, studio.scillarium.ottnavigator.b.a.a().getString(i10), (int) (j10 / 1000), eVar.f29043a);
                    hVar2.f29070g = 6;
                    arrayList.add(hVar2);
                    arrayList3 = arrayList5;
                    i10 = R.string.no_teleguide;
                }
            }
            arrayList2 = arrayList3;
            arrayList.addAll(arrayList4);
            if (arrayList.isEmpty()) {
                if (kg.f3.f26626n0.a() && kg.g3.v3.l(true)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no_teleguide);
                } else {
                    string = " ";
                }
                long j11 = 1000;
                int i12 = (int) (jS / j11);
                cc.n nVar2 = ag.g0.f588c;
                int i13 = (int) (jP / jS);
                int iCurrentTimeMillis = ((int) ((System.currentTimeMillis() + ag.g0.f586a) / jS)) + 1;
                if (i13 <= iCurrentTimeMillis) {
                    while (true) {
                        int i14 = i13 * i12;
                        cc.n nVar3 = ag.g0.f588c;
                        if (i14 <= ((int) ((System.currentTimeMillis() + ag.g0.f586a) / j11))) {
                            ng.h hVar3 = new ng.h(i14, string, i14 + i12, eVar.f29043a);
                            hVar3.f29070g = 6;
                            arrayList.add(hVar3);
                        }
                        if (i13 == iCurrentTimeMillis) {
                            break;
                        }
                        i13++;
                    }
                }
            }
        } else {
            arrayList = uVar;
            arrayList2 = arrayList3;
        }
        ArrayList arrayList6 = new ArrayList(arrayList.size());
        ArrayList arrayList7 = new ArrayList();
        cc.j jVar = null;
        for (ng.h hVar4 : arrayList) {
            String strL = vh.j1.l(hVar4.u());
            if (!kotlin.jvm.internal.l.a(strL, jVar != null ? (String) jVar.f5589b : null)) {
                jVar = new cc.j(Long.valueOf(hVar4.u()), strL);
                arrayList6.add(jVar);
                arrayList7.add(jVar);
            }
            arrayList6.add(hVar4);
        }
        boolean z10 = kg.a.f26494a;
        ArrayList arrayList8 = arrayList2;
        arrayList8.addAll(arrayList6);
        return arrayList8;
    }

    public final boolean i(Object obj) {
        if (obj instanceof ng.c) {
            oh.u.b((ng.c) obj, this.f33086a, new ah.z3(11, this, obj), new ag.j(3, this, obj));
            cc.n nVar = ag.g0.f588c;
            this.f33099o = System.currentTimeMillis() + ag.g0.f586a;
            return true;
        }
        if (!(obj instanceof ng.e)) {
            return false;
        }
        oh.c1.b((ng.e) obj, this.f33086a, new ah.v(6, this, obj), new mg.s(5, this, obj), null, 16);
        cc.n nVar2 = ag.g0.f588c;
        this.f33099o = System.currentTimeMillis() + ag.g0.f586a;
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.lang.Object, java.util.Map] */
    public final void j(cc.j<Long, String> jVar) {
        String string;
        String str;
        byte b10;
        int i10;
        k3 k3Var = this.f33101q;
        mh.p pVar = (mh.p) k3Var.f32950f.get(Integer.valueOf(k3Var.f32951g));
        Iterable iterableK = pVar != null ? pVar.k() : dc.u.f21755a;
        ArrayList arrayList = new ArrayList();
        for (Object obj : iterableK) {
            if (obj instanceof cc.j) {
                arrayList.add(obj);
            }
        }
        List<cc.j> listX0 = dc.s.x0(arrayList);
        if (listX0.size() > 1) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.press_to_quick_jump_day), (pc.a) null, 6);
            ng.e eVar = (ng.e) this.f33098n.f5589b;
            sh.h.h(hVar, eVar != null ? eVar.displayName() : null, null, 2);
            cc.n nVar = ag.g0.f588c;
            String strL = vh.j1.l((System.currentTimeMillis() + ag.g0.f586a) - ag.h0.r(1));
            String strL2 = vh.j1.l(System.currentTimeMillis() + ag.g0.f586a);
            String strL3 = vh.j1.l(ag.h0.r(1) + System.currentTimeMillis() + ag.g0.f586a);
            byte b11 = -1;
            for (cc.j jVar2 : listX0) {
                B b12 = jVar2.f5589b;
                String str2 = (String) b12;
                if (kotlin.jvm.internal.l.a(str2, strL)) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yesterday);
                } else if (kotlin.jvm.internal.l.a(str2, strL2)) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.today);
                } else if (kotlin.jvm.internal.l.a(str2, strL3)) {
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.tomorrow);
                } else {
                    string = (String) b12;
                }
                if (string.length() > 0) {
                    StringBuilder sb2 = new StringBuilder();
                    char cCharAt = string.charAt(0);
                    string = a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
                }
                if (jVar == null || (str = (String) jVar.f5589b) == null) {
                    str = strL2;
                }
                boolean zA = kotlin.jvm.internal.l.a(b12, str);
                if (b11 < 0 && kotlin.jvm.internal.l.a(strL2, b12)) {
                    i10 = 2034;
                    b10 = 1;
                } else if (b11 < 0) {
                    b10 = b11;
                    i10 = 729;
                } else {
                    b10 = b11;
                    i10 = 1676;
                }
                sh.h.d(hVar, string, null, null, false, false, null, Integer.valueOf(i10), null, null, null, null, zA, null, null, false, new ah.x0(4, this, jVar2), 63422);
                b11 = b10;
                strL2 = strL2;
            }
            hVar.g(this.f33086a);
        }
    }

    /* JADX WARN: Code duplicated, block: B:184:0x02a4 A[RETURN] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v4, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v49, types: [java.lang.Object, java.util.Map] */
    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
        boolean z10 = keyEvent.getRepeatCount() == 1;
        int action = keyEvent.getAction();
        int i11 = 4;
        Activity activity = this.f33086a;
        k3 k3Var = this.f33101q;
        cc.j jVar = null;
        if (action != 0) {
            if (action == 1) {
                if (7 > i10 || i10 >= 17) {
                    if (i10 == 21) {
                        if (k3Var.f32954k) {
                            cc.j<? extends ng.c, ng.e> jVar2 = this.f33098n;
                            if (jVar2.f5588a != 0 && jVar2.f5589b == 0) {
                                return true;
                            }
                        }
                    } else if (i10 == 22) {
                        cc.n nVar = ag.g0.f588c;
                        if (this.u + ((long) 1000) >= System.currentTimeMillis() + ag.g0.f586a) {
                            if (k3Var.f32954k) {
                                cc.j<? extends ng.c, ng.e> jVar3 = this.f33098n;
                                if (jVar3.f5588a == 0 || jVar3.f5589b != 0) {
                                }
                            }
                            if (this.f33104t + ((long) 100) < System.currentTimeMillis() + ag.g0.f586a && !k3Var.f32955l && !kg.g3.f26728p1.l(true)) {
                                Object objE = k3Var.e();
                                if (objE instanceof ng.c) {
                                    h(this, (ng.c) objE, null, null, null, 30);
                                    return true;
                                }
                                if (objE instanceof ng.e) {
                                    ng.c cVar = (ng.c) this.f33098n.f5588a;
                                    ng.e eVar = (ng.e) objE;
                                    ah.e2.f761a.getClass();
                                    h(this, cVar, eVar, ah.i0.u(ah.e2.f765e, eVar, false, 0L, 6), null, 24);
                                    return true;
                                }
                                if ((objE instanceof cc.j) || (objE instanceof ng.h)) {
                                    boolean z11 = k3Var.j;
                                    if (!z11) {
                                        j(null);
                                        return true;
                                    }
                                    if (z11 && k3Var.f32951g != 4) {
                                        k3Var.f32951g = 4;
                                        k3Var.a();
                                        mh.p pVar = (mh.p) k3Var.f32950f.get(4);
                                        if (pVar != null) {
                                            List listK = pVar.k();
                                            Object objH = pVar.h();
                                            k3Var.f32965w = System.currentTimeMillis() + ag.g0.f586a;
                                            pVar.i(listK);
                                            pVar.f(objH, null);
                                            ShowDescriptionView showDescriptionView = k3Var.f32946b.f33092g;
                                            if (showDescriptionView != null) {
                                                ShowDescriptionView.b(showDescriptionView, objH, null, 14);
                                            }
                                            pVar.e();
                                            return true;
                                        }
                                    }
                                }
                            }
                        }
                        return true;
                    }
                } else if (!kg.g3.P.l(true) && keyEvent.getRepeatCount() == 0) {
                    ng.c cVar2 = (ng.c) this.f33098n.f5588a;
                    if (cVar2 == null) {
                        cVar2 = k3Var.u;
                    }
                    new sh.m(activity, cVar2, i10 - 7, new ag.e(i11, this, cVar2));
                    return true;
                }
            }
            return false;
        }
        if (i10 == 21) {
            if (k3Var.f32954k) {
                cc.j<? extends ng.c, ng.e> jVar4 = this.f33098n;
                if (jVar4.f5588a != 0 && jVar4.f5589b == 0) {
                    k3Var.b(false);
                    return true;
                }
            }
            if (k3Var.f32955l || kg.g3.f26728p1.l(true) || !g(this, false, 1)) {
                return false;
            }
            return true;
        }
        if (i10 == 22) {
            cc.n nVar2 = ag.g0.f588c;
            this.u = System.currentTimeMillis() + ag.g0.f586a;
            if (z10) {
                Object objE2 = k3Var.e();
                if (objE2 instanceof ng.h) {
                    jVar = new cc.j(objE2, ((ng.h) objE2).A());
                } else if (objE2 instanceof fg.c) {
                    jVar = new cc.j(objE2, objE2);
                } else if (objE2 instanceof ng.e) {
                    ah.e2.f761a.getClass();
                    ng.h hVarU = ah.i0.u(ah.e2.f765e, (ng.e) objE2, false, 0L, 6);
                    if (hVarU.x()) {
                        hVarU = null;
                    }
                    jVar = new cc.j(objE2, hVarU != null ? hVarU.A() : null);
                } else if (objE2 instanceof jh.j) {
                    jVar = new cc.j(objE2, ((jh.j) objE2).f25967c);
                }
                if (jVar != null) {
                    new sh.n(jVar.f5588a, (fg.c) jVar.f5589b, false).m(activity);
                    this.f33104t = System.currentTimeMillis() + ag.g0.f586a;
                    return true;
                }
            } else {
                if (k3Var.f32954k) {
                    cc.j<? extends ng.c, ng.e> jVar5 = this.f33098n;
                    if (jVar5.f5588a != 0 && jVar5.f5589b == 0) {
                        k3Var.b(true);
                        return true;
                    }
                }
                if (!k3Var.f32955l && !kg.g3.f26728p1.l(true)) {
                    return true;
                }
            }
            return false;
        }
        if (!vh.k0.f35917c.contains(Integer.valueOf(i10))) {
            if (i10 == 92 || i10 == 166 || i10 == 275 || i10 == 89 || i10 == 88) {
                mh.p pVar2 = (mh.p) k3Var.f32950f.get(Integer.valueOf(k3Var.f32951g));
                if (pVar2 != null) {
                    pVar2.c();
                }
            } else if (i10 == 93 || i10 == 167 || i10 == 274 || i10 == 90 || i10 == 87) {
                mh.p pVar3 = (mh.p) k3Var.f32950f.get(Integer.valueOf(k3Var.f32951g));
                if (pVar3 != null) {
                    pVar3.b();
                    return true;
                }
            } else if (7 > i10 || i10 >= 17) {
                if (vh.k0.f35915a.contains(Integer.valueOf(i10))) {
                    if (z10) {
                        return i(k3Var.e());
                    }
                } else if (i10 == 82) {
                    return i(k3Var.e());
                }
            } else if (!kg.g3.P.l(true)) {
            }
            return true;
        }
        if (!this.f33088c) {
            return g(this, true, 5);
        }
        if (!view.isInTouchMode() && k3Var.f32955l) {
            return g(this, true, 4);
        }
        return false;
    }
}
