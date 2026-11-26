package ag;

import ah.b3;
import ah.k5;
import android.provider.Settings;
import android.util.SparseArray;
import com.ctc.wstx.cfg.XmlConsts;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f572a;

    public /* synthetic */ d(int i10) {
        this.f572a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = 4;
        int i11 = 0;
        z = false;
        boolean z10 = false;
        int i12 = 0;
        switch (this.f572a) {
            case 0:
                return Arrays.asList("1", "true", "on", XmlConsts.XML_SA_YES);
            case 1:
                return Integer.valueOf(Calendar.getInstance().get(1));
            case 2:
                List listAsList = Arrays.asList(dh.f.b.f21843c, dh.f.d.f21845c, dh.f.c.f21844c, dh.f.a.f21842c);
                ArrayList arrayList = new ArrayList();
                for (Object obj : listAsList) {
                    if (!((dh.f) obj).f21841b) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
                int size = arrayList.size();
                while (i12 < size) {
                    Object obj2 = arrayList.get(i12);
                    i12++;
                    arrayList2.add(((dh.f) obj2).f21840a);
                }
                dc.s.m0(arrayList2, "ads_pack");
                return cc.r.f5602a;
            case 3:
                return dc.s.p0(dc.s.r0(Arrays.asList("sd", "hd", "hd 50", "hd 50fps", "hd premium+", "hd orig", "hd 50 orig", "fhd", "uhd", "4k", "orig"), new gh.l.a()));
            case 4:
                return new HashMap(200);
            case 5:
                int i13 = AppStd.j;
                String[] strArr = xa.a.f36799a;
                return Collections.singletonList(new og.v(ah.a.f(7135107935886774460L, strArr), ah.a.f(7135107914411937980L, strArr), 0, new cg.f(i10), 16, null, null, null, null, null, null, 131020));
            case 6:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
            case 7:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.play_switch_codec_ext);
            case 8:
                return ah.a.f(152973850181632L, xa.k.f36809a);
            case 9:
                String[] strArr2 = xa.k.f36809a;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getClass();
                return ah.a.f(152677497438208L, strArr2);
            case 10:
                String[] strArr3 = xa.k.f36809a;
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? ah.a.f(158656091914240L, strArr3) : ah.a.f(158677566750720L, strArr3);
            case 11:
                return new SparseArray();
            case 12:
                CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
                return Integer.valueOf(b3.b(b3.f660b));
            case 13:
                String[] strArr4 = xa.k.f36809a;
                return dc.b0.g(new cc.j(1, ah.a.f(37409165148160L, strArr4)), new cc.j(2, ah.a.f(37434934951936L, strArr4)), new cc.j(3, ah.a.f(37477884624896L, strArr4)), new cc.j(4, ah.a.f(37512244363264L, strArr4)), new cc.j(5, ah.a.f(37542309134336L, strArr4)));
            case 14:
                Integer num = fh.m.f23010a;
                if (num != null && num.intValue() == 25) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 15:
                try {
                    cc.n nVar2 = g0.f588c;
                    long jCurrentTimeMillis = (System.currentTimeMillis() + g0.f586a) - h0.r(30);
                    File[] fileArrListFiles = ((File) og.d0.f29914a.getValue()).listFiles();
                    if (fileArrListFiles != null) {
                        int i14 = 0;
                        for (File file : fileArrListFiles) {
                            if (file.isFile() && ((file.lastModified() < jCurrentTimeMillis || xc.l.q(file.getName(), ".tmp", false)) && file.delete())) {
                                i14++;
                            }
                        }
                        i11 = i14;
                    }
                    if (i11 > 0) {
                        cc.n nVar3 = g0.f588c;
                    }
                    break;
                } catch (Exception unused) {
                    cc.n nVar4 = g0.f588c;
                }
                return cc.r.f5602a;
            case 16:
                return cc.r.f5602a;
            case 17:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title);
            case 18:
                cc.n nVar5 = vh.p.f35950a;
                return Boolean.valueOf(vh.p.i() || g3.R1.l(true));
            case 19:
                k5.f879a = dc.u.f21755a;
                cg.l lVar = cg.l.f5876m;
                lVar.getClass();
                cg.k.h(lVar, null);
                CopyOnWriteArrayList<studio.scillarium.ottnavigator.a.C0347a.C0348a> copyOnWriteArrayList2 = studio.scillarium.ottnavigator.a.C0347a.f33457a;
                studio.scillarium.ottnavigator.a.C0347a.b("arch/continue");
                return cc.r.f5602a;
            case 20:
                return ah.a.f(44959717654528L, xa.k.f36809a);
            case 21:
                ArrayList arrayList3 = new ArrayList();
                arrayList3.add(new vh.p.a("settings", 73, "Device Settings", 48, "android.settings.SETTINGS"));
                arrayList3.add(new vh.p.a("home", 92, "Launcher (Home)", 32, "android.intent.action.MAIN"));
                arrayList3.add(new vh.p.a("wifi", 62, "WiFi Settings", 48, "android.settings.WIRELESS_SETTINGS"));
                cc.n nVar6 = vh.p.f35950a;
                if (vh.p.f()) {
                    arrayList3.add(new vh.p.a("am_recent", 30, "Recent", 16, "com.amazon.tv.action.NAVIGATE_TO_RECENTS"));
                }
                if (Settings.Global.getInt(vh.p.b().getContentResolver(), "development_settings_enabled", 0) != 0) {
                    arrayList3.add(new vh.p.a("dev", 83, "Developer Options", 48, "android.settings.APPLICATION_DEVELOPMENT_SETTINGS"));
                }
                return dc.s.x0(arrayList3);
            case 22:
                return ah.a.f(16479789514752L, xa.k.f36809a);
            case 23:
                return ah.a.f(46510200848384L, xa.k.f36809a);
            default:
                String[] strArr5 = xa.f.f36804a;
                Map mapG = dc.b0.g(new cc.j(ah.a.f(816043786240L, strArr5), new zf.f()), new cc.j(ah.a.f(833223655424L, strArr5), new zf.i(ah.a.f(850403524608L, strArr5))), new cc.j(ah.a.f(1013612281856L, strArr5), new zf.i(ah.a.f(1030792151040L, strArr5))), new cc.j(ah.a.f(1155346202624L, strArr5), new zf.i(ah.a.f(1172526071808L, strArr5))));
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (Map.Entry entry : mapG.entrySet()) {
                    entry.getKey();
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
                List listY0 = dc.s.y0(linkedHashMap.values());
                Collections.shuffle(listY0);
                return new zf.h.a(listY0);
        }
    }
}
