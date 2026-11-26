package kg;

import ah.w3;
import ah.x3;
import android.app.Activity;
import com.applovin.impl.v8;
import java.util.Arrays;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v1 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26957a;

    public /* synthetic */ v1(int i10) {
        this.f26957a = i10;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String string;
        String strValueOf;
        boolean zL;
        boolean z10 = false;
        z = false;
        boolean z11 = false;
        z = false;
        z = false;
        z = false;
        boolean z12 = false;
        z10 = false;
        switch (this.f26957a) {
            case 0:
                return new gg.a(39);
            case 1:
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.track_language), " (", studio.scillarium.ottnavigator.b.a.a().getString(R.string.media_tracks_sub), ")");
            case 2:
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.assume_long_buffering_as_error);
            case 3:
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                return v8.d(studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_state_buffering), "/", studio.scillarium.ottnavigator.b.a.a().getString(R.string.hud_short_volume), "/…");
            case 4:
                return Boolean.valueOf(!((k) obj).f26833h);
            case 5:
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.delay_before_acting);
            case 6:
                ah.a.f(148309515698176L, xa.k.f36809a);
                return new gg.a(15);
            case 7:
                return v0.c((k) obj);
            case 8:
                return "→ Right";
            case 9:
                return "→ Right";
            case 10:
                cc.n nVar = vh.p.f35950a;
                return Boolean.valueOf(!vh.p.i());
            case 11:
                studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.clear_modifications);
            case 12:
                return new gg.a(47);
            case 13:
                return new gg.a(47);
            case 14:
                k kVar = (k) obj;
                cc.n nVar2 = x3.f1092a;
                Activity activity = kVar.f26826a;
                pc.a<cc.r> aVar = kVar.j;
                String str = (String) x3.f1092a.getValue();
                if (str == null || str.equals((String) x3.f1093b.getValue())) {
                    x3.g(1, activity, aVar);
                } else {
                    x3.d(activity, 2, false, new w3(false ? 1 : 0, activity, aVar));
                }
                return cc.r.f5602a;
            case 15:
                studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.record_activity_history);
            case 16:
                String[] strArr = xa.k.f36809a;
                ah.a.f(204844170215424L, strArr);
                return ah.a.f(204857055117312L, strArr);
            case 17:
                return new gg.a(49);
            case 18:
                return v0.c((k) obj);
            case 19:
                studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.pos_center_right);
            case 20:
                return v0.c((k) obj);
            case 21:
                return Arrays.asList("Small", "Huge", "Giant");
            case 22:
                studio.scillarium.ottnavigator.b bVar8 = studio.scillarium.ottnavigator.b.f33462g;
                return studio.scillarium.ottnavigator.b.a.a().getString(R.string.fine_tune_text_for_fields);
            case 23:
                k kVar2 = (k) obj;
                CopyOnWriteArrayList<String> copyOnWriteArrayList = x2.f26973a;
                Activity activity2 = kVar2.f26826a;
                studio.scillarium.ottnavigator.b bVar9 = studio.scillarium.ottnavigator.b.f33462g;
                x2.a(activity2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.text_color), f3.Y, kVar2.j);
                return cc.r.f5602a;
            case 24:
                if (!((k) obj).f26831f) {
                    cc.n nVar3 = vh.p.f35950a;
                    if (!vh.p.i()) {
                        z10 = true;
                    }
                }
                return Boolean.valueOf(z10);
            case 25:
                f3.C.e(-1);
                f3.D.e(null);
                boolean z13 = vh.m1.f35931a;
                studio.scillarium.ottnavigator.c cVarO = vh.m1.o(((k) obj).f26826a);
                if (cVarO != null) {
                    studio.scillarium.ottnavigator.c.V(cVarO);
                }
                return cc.r.f5602a;
            case 26:
                String[] strArr2 = xa.k.f36809a;
                ah.a.f(196524818563072L, strArr2);
                if (!(obj instanceof Integer)) {
                    return obj.toString();
                }
                int iIntValue = ((Number) obj).intValue();
                if (iIntValue == 0) {
                    string = ah.a.f(196537703464960L, strArr2);
                } else {
                    studio.scillarium.ottnavigator.b bVar10 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                    ah.a.f(196541998432256L, strArr2);
                }
                if (string.length() <= 0) {
                    return string;
                }
                StringBuilder sb2 = new StringBuilder();
                char cCharAt = string.charAt(0);
                if (Character.isLowerCase(cCharAt)) {
                    Locale locale = Locale.getDefault();
                    ah.a.f(196606422941696L, strArr2);
                    strValueOf = a4.c.q(cCharAt, locale);
                } else {
                    strValueOf = String.valueOf(cCharAt);
                }
                sb2.append((Object) strValueOf);
                String strSubstring = string.substring(1);
                ah.a.f(196675142418432L, strArr2);
                sb2.append(strSubstring);
                return sb2.toString();
            case 27:
                if (studio.scillarium.ottnavigator.c.b.j.f33500c && (jg.a.f25653b & 128) == 128 && g3.H1.l(true)) {
                    Boolean bool = ah.p0.f956a;
                    if (bool != null) {
                        zL = bool.booleanValue();
                    } else {
                        zL = g3.f26666e0.l(true);
                        ah.p0.f956a = Boolean.valueOf(zL);
                    }
                    if (!zL) {
                        z12 = true;
                    }
                }
                return Boolean.valueOf(z12);
            case 28:
                String[] strArr3 = xa.k.f36809a;
                ah.a.f(100961796227072L, strArr3);
                return new vg.i(ah.a.f(100974681128960L, strArr3), false);
            default:
                jh.j jVar = (jh.j) obj;
                if (jVar.f25966b == ng.j.f29089o && jVar.f25969e != 0) {
                    z11 = true;
                }
                return Boolean.valueOf(z11);
        }
    }
}
