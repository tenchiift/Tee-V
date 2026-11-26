package kg;

import com.applovin.impl.v8;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26928a;

    public /* synthetic */ u1(int i10) {
        this.f26928a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f26928a;
        String[] strArr = xa.k.f36809a;
        switch (i10) {
            case 0:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_fine_tune_volume);
            case 1:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.track_language), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_audio), ")");
            case 2:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_video_retry);
            case 3:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                Map mapSingletonMap = Collections.singletonMap("-1", studio.scillarium.ottnavigator.b.a.a().getString(R.string.never));
                List listAsList = Arrays.asList(2, 3, 5, 7, 10, 15, 20, 30, 60, 90, 120, 150);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue * 1000);
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iIntValue, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.seconds)), arrayList);
                }
                return dc.b0.k(mapSingletonMap, arrayList);
            case 4:
                k kVar = (k) obj;
                if (kVar.f26826a instanceof PlayerActivity) {
                    g3.f26686i.getClass();
                    cc.j jVar = (cc.j) ((Map) g3.f26726p.getValue()).get(g3.f26736q3.y(true));
                    int iIntValue2 = jVar != null ? ((Number) jVar.f5588a).intValue() : 0;
                    PlayerLayerOverlayView playerLayerOverlayView = ((PlayerActivity) kVar.f26826a).f33406t;
                    if (playerLayerOverlayView == null) {
                        playerLayerOverlayView = null;
                    }
                    rh.m.b(playerLayerOverlayView.getCurrent_time_overlay(), iIntValue2);
                }
                return cc.r.f5602a;
            case 5:
                return new gg.a(16);
            case 6:
                ah.a.f(148124832104448L, strArr);
                return 531;
            case 7:
                ah.a.f(147961623347200L, strArr);
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_list_ch_no_country);
                ah.a.f(147978803216384L, strArr);
                return string;
            case 8:
                return new gg.a(47);
            case 9:
                return v0.c((k) obj);
            case 10:
                return "F1";
            case 11:
                return "F8";
            case 12:
                return new gg.a(47);
            case 13:
                return v0.c((k) obj);
            case 14:
                return new gg.a(47);
            case 15:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access);
            case 16:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order), ": ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_abc));
            case 17:
                ah.a.f(204599357079552L, strArr);
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_network);
                ah.a.f(204616536948736L, strArr);
                return string2;
            case 18:
                studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_bottom);
            case 19:
                return v0.c((k) obj);
            case 20:
                studio.scillarium.ottnavigator.b bVar11 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_center), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.reversed_direction), ")");
            case 21:
                return new gg.a(49);
            case 22:
                studio.scillarium.ottnavigator.b bVar12 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_visual);
            case 23:
                studio.scillarium.ottnavigator.b bVar13 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.accent_text_color);
            case 24:
                return new gg.a(73);
            case 25:
                studio.scillarium.ottnavigator.b bVar14 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_ui_screen_margins);
            case 26:
                return new gg.a(35);
            case 27:
                ah.a.f(111905372897280L, strArr);
                studio.scillarium.ottnavigator.b bVar15 = studio.scillarium.ottnavigator.b.f33462g;
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings);
                ah.a.f(111922552766464L, strArr);
                return string3;
            case 28:
                ah.a.f(100695508254720L, strArr);
                return new vg.a(true);
            default:
                String strE = ag.h0.E(((qg.d) obj).f31817b);
                return strE != null ? strE : "unknown";
        }
    }
}
