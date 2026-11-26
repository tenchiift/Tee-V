package ch;

import ah.r0;
import android.os.Build;
import cc.r;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kg.f3;
import og.a0;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5937a;

    /* JADX WARN: Code duplicated, block: B:38:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:64:0x014e  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f5937a;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        switch (i10) {
            case 0:
                int iByteValue = ((Byte) obj).byteValue() & 255;
                a4.c.e(23);
                String string = Integer.toString(iByteValue, 23);
                int length = string.length();
                if (length == 1) {
                    return "0".concat(string);
                }
                if (length == 2) {
                    return string;
                }
                throw null;
            case 1:
                return String.valueOf(((a0.a) obj).f29886a);
            case 2:
                return new gg.a(85);
            case 3:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.unlock_premium);
            case 4:
                return new gg.a(42);
            case 5:
                return 729;
            case 6:
                ah.a.f(201687369252864L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_load);
                ah.a.f(201704549122048L, strArr);
                return string2;
            case 7:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_country_flags);
            case 8:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec);
            case 9:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 10:
                return Boolean.valueOf(f3.K.d() <= 70);
            case 11:
                return new gg.a(68);
            case 12:
                return 1106;
            case 13:
                ah.a.f(149945898237952L, strArr);
                return new gg.a(15);
            case 14:
                ah.a.f(148584393605120L, strArr);
                String str = Build.DEVICE;
                String str2 = Build.MODEL;
                String str3 = Build.MANUFACTURER;
                int i11 = Build.VERSION.SDK_INT;
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return str + "/" + str2 + "/" + str3 + "/" + i11 + "/" + studio.scillarium.ottnavigator.b.a.a().h() + jg.a.f25652a + "\n" + (studio.scillarium.ottnavigator.a.f33453f ? ah.a.f(148597278507008L, strArr) : studio.scillarium.ottnavigator.b.a.b().c());
            case 15:
                ah.a.f(148614458376192L, strArr);
                if (!studio.scillarium.ottnavigator.a.f33453f && !studio.scillarium.ottnavigator.a.f33454g) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 16:
                return new gg.a(73);
            case 17:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.launcher_mode);
            case 18:
                return new gg.a(55);
            case 19:
                if (kg.a.f26506n && Build.VERSION.SDK_INT >= 24) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 20:
                String strC = f3.G.c();
                if (strC != null) {
                    switch (strC.hashCode()) {
                        case 113668:
                            if (strC.equals("sbs")) {
                                z10 = true;
                            }
                            break;
                        case 109237997:
                            if (strC.equals("sbs_h")) {
                                z10 = true;
                            }
                            break;
                        case 109238001:
                            if (strC.equals("sbs_l")) {
                                z10 = true;
                            }
                            break;
                        case 109238008:
                            if (strC.equals("sbs_s")) {
                                z10 = true;
                            }
                            break;
                    }
                }
                return Boolean.valueOf(!z10);
            case 21:
                return 2269;
            case 22:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_ch_more_epg);
            case 23:
                r0.b bVar8 = r0.f995a;
                r0.d();
                return r.f5602a;
            case 24:
                String strC2 = f3.G.c();
                if (strC2 != null) {
                    switch (strC2.hashCode()) {
                        case 113668:
                            if (strC2.equals("sbs")) {
                                z10 = true;
                            }
                            break;
                        case 109237997:
                            if (strC2.equals("sbs_h")) {
                                z10 = true;
                            }
                            break;
                        case 109238001:
                            if (strC2.equals("sbs_l")) {
                                z10 = true;
                            }
                            break;
                        case 109238008:
                            if (strC2.equals("sbs_s")) {
                                z10 = true;
                            }
                            break;
                    }
                }
                return Boolean.valueOf(!z10);
            case 25:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 26:
                return 1394;
            case 27:
                return 1103;
            case 28:
                List listAsList = Arrays.asList(0, 8, 16, 24, 32, 40, 48, 56, 64);
                int iC = dc.a0.c(dc.m.O(listAsList));
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC >= 16 ? iC : 16);
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    linkedHashMap.put(String.valueOf(iIntValue), String.valueOf(iIntValue));
                }
                return linkedHashMap;
            default:
                return new gg.a(17);
        }
    }
}
