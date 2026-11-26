package cg;

import ah.r0;
import android.app.Activity;
import android.os.Build;
import com.applovin.sdk.AppLovinMediationProvider;
import dc.b0;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.d0;
import kg.g3;
import kg.x2;
import og.a0;
import studio.scillarium.ottnavigator.AppStd;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5854a;

    public /* synthetic */ f(int i10) {
        this.f5854a = i10;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // pc.l
    public final Object invoke(Object obj) {
        studio.scillarium.ottnavigator.c cVarP;
        int i10 = this.f5854a;
        String[] strArr = xa.k.f36809a;
        z = false;
        boolean z10 = false;
        switch (i10) {
            case 0:
                return Boolean.valueOf(((l) obj).f5892d);
            case 1:
                Byte b10 = (Byte) obj;
                b10.byteValue();
                String str = String.format(ah.a.f(145109765062656L, strArr), Arrays.copyOf(new Object[]{b10}, 1));
                ah.a.f(145131239899136L, strArr);
                return str;
            case 2:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.hint_video_codecs);
            case 3:
                return ((a0.a) obj).f29889d;
            case 4:
                int i11 = AppStd.j;
                ah.a.f(7135107948771676348L, xa.a.f36799a);
                return new vg.g();
            case 5:
                CopyOnWriteArrayList<xh.c> copyOnWriteArrayList = xh.b.f36922a;
                xh.b.b(g3.f26766w.l(true));
                return cc.r.f5602a;
            case 6:
                return Boolean.valueOf(kg.a.f26497d != null);
            case 7:
                ah.a.f(201579995070464L, strArr);
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_backup_info);
                ah.a.f(201597174939648L, strArr);
                return string;
            case 8:
                ah.a.f(201876347813888L, strArr);
                return new gg.a(75);
            case 9:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added);
            case 10:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_vlc_q);
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return b0.g(new cc.j("auto", studio.scillarium.ottnavigator.b.a.a().getString(R.string.choose_auto)), new cc.j("compat", studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_exo_compat)), new cc.j(AppLovinMediationProvider.MAX, studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_codec_exo_max)));
            case 12:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_prev_n_desc);
            case 13:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected));
                uc.f fVar = new uc.f(1, 21, 1);
                int iC = dc.a0.c(dc.m.O(fVar));
                if (iC < 16) {
                    iC = 16;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
                Iterator it = fVar.iterator();
                while (((uc.e) it).f34761c) {
                    int iNextInt = ((uc.e) it).nextInt();
                    String strValueOf = String.valueOf(iNextInt);
                    studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                    linkedHashMap.put(strValueOf, iNextInt + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.days));
                }
                return b0.i(mapSingletonMap, linkedHashMap);
            case 14:
                d0.b((kg.k) obj);
                return cc.r.f5602a;
            case 15:
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider);
            case 16:
                ah.a.f(150405459738624L, strArr);
                return Boolean.valueOf(g3.f26666e0.l(true));
            case 17:
                ah.a.f(151105539407872L, strArr);
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_qs_provider_cfg);
                ah.a.f(151122719277056L, strArr);
                return string2;
            case 18:
                Activity activity = ((kg.k) obj).f26826a;
                MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
                if (mainActivity != null && (cVarP = mainActivity.p()) != null) {
                    mh.p<studio.scillarium.ottnavigator.c.b> pVar = cVarP.f33479i0;
                    (pVar != null ? pVar : null).f28489k.setVisibility(g3.W0.l(true) ? 0 : 8);
                }
                return cc.r.f5602a;
            case 19:
                boolean z11 = m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = m1.o(((kg.k) obj).f26826a);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.k0(cVarO, false, false, 3);
                }
                return cc.r.f5602a;
            case 20:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_logo_prefer);
            case 21:
                kg.k kVar = (kg.k) obj;
                if (Build.VERSION.SDK_INT >= 26 && kVar.f26826a.getPackageManager().hasSystemFeature("android.software.picture_in_picture")) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 22:
                CopyOnWriteArrayList<String> copyOnWriteArrayList2 = x2.f26973a;
                x2.b(((kg.k) obj).f26826a);
                return cc.r.f5602a;
            case 23:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_list_size_on_screen);
            case 24:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended);
            case 25:
                return Boolean.valueOf(!((kg.k) obj).f26829d);
            case 26:
                r0.b bVar14 = r0.f995a;
                r0.d();
                return cc.r.f5602a;
            case 27:
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
            case 28:
                return 1778;
            default:
                studio.scillarium.ottnavigator.b bVar16 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_title);
        }
    }
}
