package dh;

import ah.b3;
import ah.e2;
import android.speech.SpeechRecognizer;
import androidx.appcompat.app.q;
import cc.n;
import cc.r;
import dc.b0;
import dc.s;
import dc.u;
import fh.m;
import java.util.Arrays;
import kg.f3;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import vh.p;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21834a;

    public /* synthetic */ c(int i10) {
        this.f21834a = i10;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f21834a;
        boolean z10 = false;
        String[] strArr = k.f36809a;
        switch (i10) {
            case 0:
                e2.f761a.getClass();
                e2.g();
                return r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_search);
            case 2:
                boolean z11 = MainActivity.f33393p;
                return null;
            case 3:
                int i11 = StudioActivity.u;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title);
                ah.a.f(3775276253184L, strArr);
                String strConcat = "[↑] : ".concat(string);
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.long_press);
                ah.a.f(3843995729920L, strArr);
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_select_channel_title);
                ah.a.f(3912715206656L, strArr);
                String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_search);
                ah.a.f(3981434683392L, strArr);
                String strC = a0.a.c(a0.g.f("[↑] (", string2, ") : ", string3, " ("), string4, ")");
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_maximize);
                ah.a.f(4050154160128L, strArr);
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_prev);
                ah.a.f(4118873636864L, strArr);
                String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_next);
                ah.a.f(4187593113600L, strArr);
                StringBuilder sbF = a0.g.f("[←] [→] : ", string5, ". ", string6, " / ");
                sbF.append(string7);
                String string8 = sbF.toString();
                String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.long_press);
                ah.a.f(4256312590336L, strArr);
                String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_set_sound);
                ah.a.f(4325032067072L, strArr);
                String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_prev);
                ah.a.f(4393751543808L, strArr);
                String string12 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_play_action_next);
                ah.a.f(4462471020544L, strArr);
                String strC2 = q.c(a0.g.f("[←] [→] (", string9, "): ", string10, ". "), string11, "  / ", string12);
                String string13 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.studio_mode_minimize);
                ah.a.f(4531190497280L, strArr);
                return s.h0(Arrays.asList(strConcat, strC, string8, strC2, "[↓] : ".concat(string13)), ah.a.f(4595615006720L, strArr), null, null, null, 62);
            case 4:
                return ah.a.f(152342489989120L, strArr);
            case 5:
                String strF = ah.a.f(152359669858304L, strArr);
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string14 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.no);
                ah.a.f(152376849727488L, strArr);
                cc.j jVar = new cc.j(strF, string14);
                String strF2 = ah.a.f(152441274236928L, strArr);
                String string15 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.less_animations);
                ah.a.f(152454159138816L, strArr);
                cc.j jVar2 = new cc.j(strF2, string15);
                String strF3 = ah.a.f(152518583648256L, strArr);
                String string16 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                ah.a.f(152531468550144L, strArr);
                return b0.g(jVar, jVar2, new cc.j(strF3, string16));
            case 6:
                n nVar = p.f35950a;
                return p.i() ? ah.a.f(158535832829952L, strArr) : ah.a.f(158561602633728L, strArr);
            case 7:
                return Boolean.valueOf(b3.f661c);
            case 8:
                return studio.scillarium.ottnavigator.c.b.f33491i.f33498a.invoke();
            case 9:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                String string17 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_tv_guide);
                ah.a.f(113253992628224L, strArr);
                return string17;
            case 10:
                return Integer.valueOf(f3.B.d());
            case 11:
                og.i iVar = og.i.New;
                String strF4 = ah.a.f(28905129902080L, strArr);
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                String string18 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_recently_added);
                ah.a.f(28960964476928L, strArr);
                return new ng.c(iVar, strF4, string18);
            case 12:
                Integer num = m.f23010a;
                if (num != null && num.intValue() == 25) {
                    z10 = true;
                }
                return Boolean.valueOf(z10);
            case 13:
                e2.f761a.getClass();
                e2.f765e.f825c = u.f21755a;
                e2.f764d.getClass();
                cg.k.l("119", "");
                return r.f5602a;
            case 14:
                n nVar2 = p.f35950a;
                return Boolean.valueOf(SpeechRecognizer.isRecognitionAvailable(p.b()));
            case 15:
                return ah.a.f(16350940495872L, strArr);
            case 16:
                return ah.a.f(46445776338944L, strArr);
            default:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                j jVar3 = studio.scillarium.ottnavigator.b.a.a().f33464a;
                if (jVar3 != null) {
                    jVar3.g();
                }
                return r.f5602a;
        }
    }
}
