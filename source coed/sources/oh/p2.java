package oh;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.view.View;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class p2 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30525a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30526b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30527c;

    public /* synthetic */ p2(int i10, Object obj, Object obj2) {
        this.f30525a = i10;
        this.f30526b = obj;
        this.f30527c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:66:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:67:0x01d0  */
    /* JADX WARN: Code duplicated, block: B:69:0x01df  */
    /* JADX WARN: Code duplicated, block: B:70:0x01fc  */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30525a;
        String[] strArr = xa.k.f36809a;
        Object obj = this.f30527c;
        Object obj2 = this.f30526b;
        switch (i10) {
            case 0:
                s2.a aVar = (s2.a) obj2;
                s2 s2Var = (s2) obj;
                View view2 = aVar.f30618p;
                TextView textView = aVar.f30605b;
                view2.requestFocus();
                og.a0 a0Var = og.a0.f29882a;
                og.a0.a aVarD = og.a0.d(ag.h0.A(0, s2Var.X), false);
                if (aVarD == null) {
                    og.v vVar = s2Var.W;
                    if (vVar == null) {
                        ah.a.f(136141873348608L, strArr);
                        vVar = null;
                    }
                    String str = vVar.f30092a;
                    og.v vVar2 = s2Var.W;
                    if (vVar2 == null) {
                        ah.a.f(136159053217792L, strArr);
                        vVar2 = null;
                    }
                    String strB = vVar2.b();
                    og.v vVar3 = s2Var.W;
                    if (vVar3 == null) {
                        ah.a.f(136176233086976L, strArr);
                        vVar3 = null;
                    }
                    aVarD = new og.a0.a(str, strB, vVar3);
                }
                String strValueOf = String.valueOf(aVarD.f29886a);
                s2Var.X = strValueOf;
                if (og.a0.d(ag.h0.A(0, strValueOf), false) == null) {
                    aVarD.f29889d = vh.y0.d(aVarD, ag.h0.E(textView.getText().toString()), null, 12);
                }
                aVarD.f29890e = ag.h0.E(textView.getText().toString());
                aVarD.f29891f = ag.h0.E(aVar.f30607d.getText().toString());
                aVarD.f29892g = ag.h0.E(aVar.f30609f.getText().toString());
                aVarD.f29893h = ag.h0.E(aVar.f30611h.getText().toString());
                Object selectedItem = aVar.j.getSelectedItem();
                String strE = ag.h0.E(selectedItem != null ? selectedItem.toString() : null);
                if (strE != null) {
                    og.v vVar4 = s2Var.W;
                    if (vVar4 == null) {
                        ah.a.f(136193412956160L, strArr);
                        vVar4 = null;
                    }
                    int length = vVar4.f30098g.length;
                    String str2 = null;
                    for (int i11 = 0; i11 < length; i11++) {
                        og.v vVar5 = s2Var.W;
                        if (vVar5 == null) {
                            ah.a.f(136210592825344L, strArr);
                            vVar5 = null;
                        }
                        if (kotlin.jvm.internal.l.a(vVar5.f30098g[i11], strE)) {
                            og.v vVar6 = s2Var.W;
                            if (vVar6 == null) {
                                ah.a.f(136227772694528L, strArr);
                                vVar6 = null;
                            }
                            str2 = vVar6.f30099h[i11];
                        }
                    }
                    og.v vVar7 = s2Var.W;
                    if (vVar7 == null) {
                        ah.a.f(136244952563712L, strArr);
                        vVar7 = null;
                    }
                    if (!kotlin.jvm.internal.l.a(vVar7.f30092a, ah.a.f(136262132432896L, strArr))) {
                        og.v vVar8 = s2Var.W;
                        if (vVar8 == null) {
                            ah.a.f(136279312302080L, strArr);
                            vVar8 = null;
                        }
                        if (!kotlin.jvm.internal.l.a(vVar8.f30092a, ah.a.f(136296492171264L, strArr))) {
                            aVarD.f29894i = str2;
                        } else if (kotlin.jvm.internal.l.a(str2, ah.a.f(136317967007744L, strArr))) {
                            og.a0 a0Var2 = og.a0.f29882a;
                            s2Var.W = og.a0.p(ah.a.f(136326556942336L, strArr));
                            aVarD.f29888c = ah.a.f(136348031778816L, strArr);
                        } else if (kotlin.jvm.internal.l.a(str2, ah.a.f(136369506615296L, strArr))) {
                            og.a0 a0Var3 = og.a0.f29882a;
                            s2Var.W = og.a0.p(ah.a.f(136378096549888L, strArr));
                            aVarD.f29888c = ah.a.f(136395276419072L, strArr);
                        } else {
                            og.a0 a0Var4 = og.a0.f29882a;
                            s2Var.W = og.a0.p(ah.a.f(136412456288256L, strArr));
                            aVarD.f29888c = ah.a.f(136429636157440L, strArr);
                        }
                    } else if (kotlin.jvm.internal.l.a(str2, ah.a.f(136317967007744L, strArr))) {
                        og.a0 a0Var5 = og.a0.f29882a;
                        s2Var.W = og.a0.p(ah.a.f(136326556942336L, strArr));
                        aVarD.f29888c = ah.a.f(136348031778816L, strArr);
                    } else if (kotlin.jvm.internal.l.a(str2, ah.a.f(136369506615296L, strArr))) {
                        og.a0 a0Var6 = og.a0.f29882a;
                        s2Var.W = og.a0.p(ah.a.f(136378096549888L, strArr));
                        aVarD.f29888c = ah.a.f(136395276419072L, strArr);
                    } else {
                        og.a0 a0Var7 = og.a0.f29882a;
                        s2Var.W = og.a0.p(ah.a.f(136412456288256L, strArr));
                        aVarD.f29888c = ah.a.f(136429636157440L, strArr);
                    }
                }
                for (Map.Entry entry : aVar.f30615m.entrySet()) {
                    aVarD.f29897m.i(((og.o) entry.getKey()).f30079a, ag.h0.E((String) entry.getValue()));
                }
                aVarD.f29895k = true;
                s2Var.Y(false);
                og.v vVar9 = s2Var.W;
                if (vVar9 == null) {
                    ah.a.f(136446816026624L, strArr);
                    vVar9 = null;
                }
                sh.a aVar2 = new sh.a(aVarD, vVar9, null, 10);
                FragmentActivity fragmentActivityK = s2Var.K();
                ah.a.f(136463995895808L, strArr);
                aVar2.m(fragmentActivityK);
                break;
            case 1:
                h3.o((h3) obj2, (Activity) obj);
                break;
            default:
                String strConcat = (String) obj2;
                FragmentActivity fragmentActivity = (FragmentActivity) obj;
                try {
                    String strF = ah.a.f(142077518151680L, strArr);
                    if (!xc.n.y(strConcat, ah.a.f(142193482268672L, strArr), false)) {
                        strConcat = "https://youtube.com/watch?v=".concat(strConcat);
                    }
                    fragmentActivity.startActivity(new Intent(strF, Uri.parse(strConcat)));
                } catch (Exception unused) {
                    boolean z10 = vh.m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.not_supported_by_device);
                    ah.a.f(142214957105152L, strArr);
                    vh.m1.B(fragmentActivity, string, null);
                }
                break;
        }
    }
}
