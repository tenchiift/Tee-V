package ah;

import android.net.Uri;
import android.os.Build;
import com.applovin.shadow.okio.Utf8;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f753a;

    public /* synthetic */ e(int i10) {
        this.f753a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        boolean zL;
        int i10 = this.f753a;
        int i11 = 6;
        int i12 = 7;
        int i13 = 4;
        String[] strArr = xa.k.f36809a;
        int i14 = 2;
        int i15 = 5;
        int i16 = 3;
        boolean zHasSystemFeature = false;
        int i17 = 1;
        switch (i10) {
            case 0:
                return Arrays.asList(1, 2, 3);
            case 1:
                List listAsList = Arrays.asList(new l1("epg"), new h1("sx"), new h1("sy"), new h1("tun"), new l1("epgl"), new h1("vtrk"), new l1("tags"));
                int iC = dc.a0.c(dc.m.O(listAsList));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                for (Object obj : listAsList) {
                    linkedHashMap.put(((i1) obj).f838a, obj);
                }
                return linkedHashMap;
            case 2:
                new Thread(new b2()).start();
                return cc.r.f5602a;
            case 3:
                e2.f761a.getClass();
                i0.m(e2.f765e, null, null, 3);
                return cc.r.f5602a;
            case 4:
                return kg.g3.Z.v();
            case 5:
                return new byte[][]{new byte[]{55, 37, 17, 4, 104, 3, 81, 68}, new byte[]{120, 18, 127, 75, 79, 50, 106}, new byte[]{Utf8.REPLACEMENT_BYTE, 94, 125, 108, 123, 126, 124, 56, 121}, new byte[]{68, 90, 51, 79, 8, 6}, new byte[]{91, -83, -54, -2, -66, -17, -70, -66}};
            case 6:
                String str = studio.scillarium.ottnavigator.b.f33463h.get("vod");
                if (str != null) {
                    return str;
                }
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                if (string.length() <= 0) {
                    return string;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                return a0.g.e(sb2, Character.isLowerCase(cCharAt) ? a4.c.q(cCharAt, Locale.getDefault()) : String.valueOf(cCharAt), string, 1);
            case 7:
                boolean z10 = kg.a.f26494a;
                if (studio.scillarium.ottnavigator.a.f33453f) {
                    return null;
                }
                return new kg.l2(false, new kg.s1(i15), null, new kg.h2(i14), new kg.w1(i13), null, null, null, null, null, null, new kg.x1(i13), new kg.t1(i15), Arrays.asList(new kg.z0(false, new kg.a2(i16), null, new kg.b2(i16), new kg.u1(i15), null, null, null, null, null, null, null, new kg.y1(i13), null, new kg.j2(i17), null, false, null, false, false, false, false, 8368101), new kg.z0(false, new kg.o1(i15), null, new kg.q1(i15), new kg.r1(i15), null, null, null, null, null, null, null, new kg.f2(i14), null, new kg.g2(i14), null, false, null, false, false, false, false, 8368101)), null, null, false, null, false, false, false, false, 8374245);
            case 8:
                return a.f(152892245803008L, strArr);
            case 9:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.list_num_columns);
                a.f(152252295675904L, strArr);
                return string2;
            case 10:
                Boolean bool = p0.f956a;
                if (bool != null) {
                    zL = bool.booleanValue();
                } else {
                    zL = kg.g3.f26666e0.l(true);
                    p0.f956a = Boolean.valueOf(zL);
                }
                if (zL || ((int) kg.g3.f26778y0.t(true)) < 0) {
                    return a.f(158415573745664L, strArr);
                }
                cc.n nVar = vh.p.f35950a;
                return vh.p.i() ? a.f(158424163680256L, strArr) : a.f(158432753614848L, strArr);
            case 11:
                String str2 = studio.scillarium.ottnavigator.b.f33463h.get("vod-video");
                if (str2 != null) {
                    return str2;
                }
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vod_folder_movies);
                if (string3.length() <= 0) {
                    return string3;
                }
                StringBuilder sb3 = new StringBuilder();
                char cCharAt2 = string3.charAt(0);
                return a0.g.e(sb3, Character.isLowerCase(cCharAt2) ? a4.c.q(cCharAt2, Locale.getDefault()) : String.valueOf(cCharAt2), string3, 1);
            case 12:
                return studio.scillarium.ottnavigator.c.b.f33486d.f33498a.invoke();
            case 13:
                String str3 = studio.scillarium.ottnavigator.b.f33463h.get(a.f(114563957653504L, strArr));
                if (str3 != null) {
                    return str3;
                }
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive);
                a.f(114602612359168L, strArr);
                return string4;
            case 14:
                return Collections.singletonList(new og.o(a.f(99905234272256L, strArr), new w(13)));
            case 15:
                kg.g3.a aVar = kg.g3.f26686i;
                kg.g3 g3Var = kg.g3.f26771w4;
                kg.g3.a.c(aVar, g3Var, Boolean.valueOf(!g3Var.l(true)));
                return cc.r.f5602a;
            case 16:
                return new ag.y();
            case 17:
                if (kg.g3.f26743r4.l(true) && kg.g3.f26751t0.l(true)) {
                    zHasSystemFeature = true;
                }
                return Boolean.valueOf(zHasSystemFeature);
            case 18:
                kg.f3.f26637y.e(null);
                return cc.r.f5602a;
            case 19:
                cc.n nVar2 = vh.p.f35950a;
                if (vh.p.d().hasSystemFeature("org.chromium.arc")) {
                    zHasSystemFeature = true;
                } else if (Build.VERSION.SDK_INT >= 27) {
                    zHasSystemFeature = vh.p.d().hasSystemFeature("android.hardware.type.pc");
                }
                return Boolean.valueOf(zHasSystemFeature);
            case 20:
                cc.n nVar3 = vh.f1.f35846a;
                return Uri.parse(vh.f1.b(a.f(16282221019136L, strArr)));
            case 21:
                return a.f(46265387712512L, strArr);
            case 22:
                return new kg.z0(false, new og.t(i12), null, null, new og.u(i11), null, null, null, null, null, null, null, null, null, null, new oh.v3(i12), true, null, false, false, false, false, 8290285);
            default:
                return xg.c.a();
        }
    }
}
