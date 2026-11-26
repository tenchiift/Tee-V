package ah;

import android.app.Activity;
import android.content.res.TypedArray;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.Map;
import org.json.JSONArray;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s4 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1016a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1017b;

    public /* synthetic */ s4(Object obj, int i10) {
        this.f1016a = i10;
        this.f1017b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f1016a;
        TextView textView = null;
        TextView textView2 = null;
        TextView textView3 = null;
        TextView textView4 = null;
        boolean zE = false;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f1017b;
        switch (i10) {
            case 0:
                jh.a aVar = (jh.a) obj2;
                jh.j jVar = (jh.j) obj;
                if (jVar.f25970f == aVar.c() && jVar.f25969e == aVar.a()) {
                    zE = true;
                }
                return Boolean.valueOf(zE);
            case 1:
                fh.f fVar = (fh.f) obj2;
                ch.o.a aVar2 = (ch.o.a) obj;
                a.f(145397527871488L, strArr);
                fVar.invoke(aVar2.f5964a ? aVar2.f5965b : null);
                return cc.r.f5602a;
            case 2:
                ((LinkedList) obj2).addFirst(((jh.j) obj).f25967c.f22868a);
                return Boolean.FALSE;
            case 3:
                ((d1.a) obj).b(((nh.o) obj2).f29152a);
                return cc.r.f5602a;
            case 4:
                ((ArrayList) obj2).add((ng.e) obj);
                return cc.r.f5602a;
            case 5:
                ((sh.h.c) obj).a(!kotlin.jvm.internal.l.a(((ng.c) obj2).p().f989c, Boolean.TRUE));
                return cc.r.f5602a;
            case 6:
                String str = (String) obj;
                nh.u uVar = ((PlayerLayerOverlayView) obj2).j;
                if (uVar == null) {
                    uVar = null;
                }
                PlayerActivity playerActivity = uVar.f29189a;
                int i11 = rh.k.f32219a;
                kg.e3 e3VarB = rh.k.b(str);
                if (e3VarB != null) {
                    nh.l lVar = playerActivity.H;
                    zE = (lVar != null ? lVar : null).e(e3VarB, Integer.valueOf(PlayerActivity.t(str)));
                }
                return Boolean.valueOf(zE);
            case 7:
                sh.j0 j0Var = (sh.j0) obj2;
                String str2 = (String) obj;
                a.f(139032386338816L, strArr);
                if (j0Var.f32912e) {
                    kg.d3 d3VarO = sh.j0.o(str2);
                    if (d3VarO != null) {
                        int i12 = d3VarO.f26538b;
                        sh.w4 w4Var = j0Var.f32751b;
                        if (w4Var == null) {
                            w4Var = null;
                        }
                        w4Var.f33341a.getTheme().applyStyle(i12, true);
                        int[] iArr = {R.attr.bg_light, R.attr.bg_normal, R.attr.bg_dark, R.attr.fg_normal, R.attr.fg_highlight};
                        sh.w4 w4Var2 = j0Var.f32751b;
                        if (w4Var2 == null) {
                            w4Var2 = null;
                        }
                        TypedArray typedArrayObtainStyledAttributes = w4Var2.f33341a.obtainStyledAttributes(i12, iArr);
                        a.f(138448270786560L, strArr);
                        int color = typedArrayObtainStyledAttributes.getColor(0, -16777216);
                        int color2 = typedArrayObtainStyledAttributes.getColor(1, -16777216);
                        int color3 = typedArrayObtainStyledAttributes.getColor(2, -16777216);
                        int color4 = typedArrayObtainStyledAttributes.getColor(3, -1);
                        int color5 = typedArrayObtainStyledAttributes.getColor(4, -1);
                        TextView textView5 = j0Var.j;
                        if (textView5 == null) {
                            a.f(138568529870848L, strArr);
                            textView5 = null;
                        }
                        textView5.setBackgroundColor(color3);
                        TextView textView6 = j0Var.j;
                        if (textView6 == null) {
                            a.f(138615774511104L, strArr);
                            textView6 = null;
                        }
                        textView6.setTextColor(color4);
                        TextView textView7 = j0Var.f32918l;
                        if (textView7 == null) {
                            a.f(138663019151360L, strArr);
                            textView7 = null;
                        }
                        textView7.setBackgroundColor(color2);
                        TextView textView8 = j0Var.f32918l;
                        if (textView8 == null) {
                            a.f(138710263791616L, strArr);
                            textView8 = null;
                        }
                        textView8.setTextColor(color4);
                        TextView textView9 = j0Var.f32917k;
                        if (textView9 == null) {
                            a.f(138757508431872L, strArr);
                            textView9 = null;
                        }
                        textView9.setBackgroundColor(color);
                        TextView textView10 = j0Var.f32917k;
                        if (textView10 == null) {
                            a.f(138817637974016L, strArr);
                            textView10 = null;
                        }
                        textView10.setTextColor(color5);
                        TextView textView11 = j0Var.f32919m;
                        if (textView11 == null) {
                            a.f(138877767516160L, strArr);
                            textView11 = null;
                        }
                        textView11.setBackgroundColor(color2);
                        TextView textView12 = j0Var.f32919m;
                        if (textView12 == null) {
                            a.f(138929307123712L, strArr);
                            textView12 = null;
                        }
                        textView12.setTextColor(color4);
                        TextView textView13 = j0Var.f32920n;
                        if (textView13 == null) {
                            a.f(138980846731264L, strArr);
                        } else {
                            textView = textView13;
                        }
                        textView.setTextColor(color4);
                        typedArrayObtainStyledAttributes.recycle();
                    }
                } else if (j0Var.f32913f) {
                    kg.d3.a.C0266a c0266a = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str2);
                    if (c0266a == null) {
                        return cc.r.f5602a;
                    }
                    sh.w4 w4Var3 = j0Var.f32751b;
                    if (w4Var3 == null) {
                        w4Var3 = null;
                    }
                    TypedArray typedArrayObtainStyledAttributes2 = w4Var3.f33341a.obtainStyledAttributes(c0266a.f26542b, new int[]{R.attr.fg_normal});
                    a.f(139053861175296L, strArr);
                    int color6 = typedArrayObtainStyledAttributes2.getColor(0, -1);
                    TextView textView14 = j0Var.j;
                    if (textView14 == null) {
                        a.f(139174120259584L, strArr);
                        textView14 = null;
                    }
                    textView14.setTextColor(color6);
                    TextView textView15 = j0Var.f32918l;
                    if (textView15 == null) {
                        a.f(139221364899840L, strArr);
                        textView15 = null;
                    }
                    textView15.setTextColor(color6);
                    TextView textView16 = j0Var.f32919m;
                    if (textView16 == null) {
                        a.f(139268609540096L, strArr);
                        textView16 = null;
                    }
                    textView16.setTextColor(color6);
                    TextView textView17 = j0Var.f32920n;
                    if (textView17 == null) {
                        a.f(139320149147648L, strArr);
                    } else {
                        textView2 = textView17;
                    }
                    textView2.setTextColor(color6);
                    typedArrayObtainStyledAttributes2.recycle();
                } else if (j0Var.f32914g) {
                    kg.d3.a.C0266a c0266a2 = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str2);
                    if (c0266a2 == null) {
                        return cc.r.f5602a;
                    }
                    sh.w4 w4Var4 = j0Var.f32751b;
                    if (w4Var4 == null) {
                        w4Var4 = null;
                    }
                    TypedArray typedArrayObtainStyledAttributes3 = w4Var4.f33341a.obtainStyledAttributes(c0266a2.f26543c, new int[]{R.attr.fg_highlight});
                    a.f(139371688755200L, strArr);
                    int color7 = typedArrayObtainStyledAttributes3.getColor(0, -1);
                    TextView textView18 = j0Var.f32917k;
                    if (textView18 == null) {
                        a.f(139491947839488L, strArr);
                    } else {
                        textView3 = textView18;
                    }
                    textView3.setTextColor(color7);
                    typedArrayObtainStyledAttributes3.recycle();
                } else if (j0Var.f32915h != null) {
                    kg.d3.a.C0266a c0266a3 = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str2);
                    if (c0266a3 == null) {
                        return cc.r.f5602a;
                    }
                    TextView textView19 = j0Var.f32917k;
                    if (textView19 == null) {
                        a.f(139552077381632L, strArr);
                    } else {
                        textView4 = textView19;
                    }
                    textView4.setTextColor(ag.h0.z(c0266a3.f26544d));
                }
                return cc.r.f5602a;
            case 8:
                new sh.r((ng.h) obj, (Activity) obj2).a();
                return cc.r.f5602a;
            default:
                kotlin.jvm.internal.w wVar = (kotlin.jvm.internal.w) obj2;
                a.f(77515569758208L, strArr);
                if (((JSONArray) obj).length() > 0) {
                    wVar.f27027a = true;
                }
                return cc.r.f5602a;
        }
    }
}
