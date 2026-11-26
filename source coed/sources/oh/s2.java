package oh;

import android.annotation.SuppressLint;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.applovin.impl.ya;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class s2 extends lh.b {
    public static final /* synthetic */ int Z = 0;
    public a V;
    public og.v W;
    public String X;
    public boolean Y;

    public final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TextView f30604a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f30605b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final TextView f30606c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final TextView f30607d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f30608e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final TextView f30609f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final TextView f30610g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final TextView f30611h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final TextView f30612i;
        public final Spinner j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final TextView f30613k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final TextView f30614l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final LinkedHashMap f30615m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final View f30616n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public final View f30617o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public final View f30618p;

        public a(s2 s2Var, View view) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(133955734994944L, strArr);
            View viewFindViewById = view.findViewById(R.id.provider_edit_url_title);
            ah.a.f(133964324929536L, strArr);
            TextView textView = (TextView) viewFindViewById;
            this.f30604a = textView;
            View viewFindViewById2 = view.findViewById(R.id.provider_edit_url);
            ah.a.f(134041634340864L, strArr);
            TextView textView2 = (TextView) viewFindViewById2;
            this.f30605b = textView2;
            View viewFindViewById3 = view.findViewById(R.id.provider_edit_login_title);
            ah.a.f(134118943752192L, strArr);
            TextView textView3 = (TextView) viewFindViewById3;
            this.f30606c = textView3;
            View viewFindViewById4 = view.findViewById(R.id.provider_edit_login);
            ah.a.f(134196253163520L, strArr);
            TextView textView4 = (TextView) viewFindViewById4;
            this.f30607d = textView4;
            View viewFindViewById5 = view.findViewById(R.id.provider_edit_pass_title);
            ah.a.f(134273562574848L, strArr);
            TextView textView5 = (TextView) viewFindViewById5;
            this.f30608e = textView5;
            View viewFindViewById6 = view.findViewById(R.id.provider_edit_pass);
            ah.a.f(134350871986176L, strArr);
            TextView textView6 = (TextView) viewFindViewById6;
            this.f30609f = textView6;
            View viewFindViewById7 = view.findViewById(R.id.provider_edit_token_title);
            ah.a.f(134428181397504L, strArr);
            TextView textView7 = (TextView) viewFindViewById7;
            this.f30610g = textView7;
            View viewFindViewById8 = view.findViewById(R.id.provider_edit_token);
            ah.a.f(134505490808832L, strArr);
            TextView textView8 = (TextView) viewFindViewById8;
            this.f30611h = textView8;
            View viewFindViewById9 = view.findViewById(R.id.provider_edit_server_title);
            ah.a.f(134582800220160L, strArr);
            this.f30612i = (TextView) viewFindViewById9;
            View viewFindViewById10 = view.findViewById(R.id.provider_edit_server);
            ah.a.f(134660109631488L, strArr);
            this.j = (Spinner) viewFindViewById10;
            View viewFindViewById11 = view.findViewById(R.id.provider_edit_attrs_title);
            ah.a.f(134737419042816L, strArr);
            this.f30613k = (TextView) viewFindViewById11;
            View viewFindViewById12 = view.findViewById(R.id.provider_edit_attrs);
            ah.a.f(134814728454144L, strArr);
            TextView textView9 = (TextView) viewFindViewById12;
            this.f30614l = textView9;
            this.f30615m = new LinkedHashMap();
            View viewFindViewById13 = view.findViewById(R.id.btn_help);
            ah.a.f(134892037865472L, strArr);
            this.f30616n = viewFindViewById13;
            View viewFindViewById14 = view.findViewById(R.id.apply_button);
            ah.a.f(134969347276800L, strArr);
            this.f30617o = viewFindViewById14;
            View viewFindViewById15 = view.findViewById(R.id.return_button);
            ah.a.f(135046656688128L, strArr);
            this.f30618p = viewFindViewById15;
            int i10 = 0;
            l2 l2Var = new l2(i10, this, s2Var);
            textView.setOnClickListener(l2Var);
            textView2.setOnClickListener(l2Var);
            int i11 = 1;
            ah.u2 u2Var = new ah.u2(1, s2Var, this);
            textView3.setOnClickListener(new q2(u2Var, 0));
            textView4.setOnClickListener(new r2(u2Var, i10));
            int i12 = 3;
            ag.e eVar = new ag.e(i12, s2Var, this);
            textView5.setOnClickListener(new ya(eVar, i11));
            textView6.setOnClickListener(new m2(eVar, i10));
            ah.m3 m3Var = new ah.m3(5, s2Var, this);
            textView7.setOnClickListener(new jg.f1(m3Var, i11));
            textView8.setOnClickListener(new com.google.android.material.datepicker.o(m3Var, 2));
            textView9.setOnClickListener(new o2(s2Var, 0));
            boolean z10 = vh.m1.f35931a;
            viewFindViewById13.setVisibility(vh.m1.n() ? 0 : 8);
            viewFindViewById13.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.b(s2Var, i11));
            viewFindViewById14.setOnClickListener(new p2(i10, this, s2Var));
            viewFindViewById15.setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.d(s2Var, i12));
        }

        public final void a(View view) {
            View viewFocusSearch = view.focusSearch(130);
            if (viewFocusSearch != null) {
                boolean zEquals = viewFocusSearch.equals(this.f30616n);
                View view2 = this.f30618p;
                if (!zEquals && !viewFocusSearch.equals(view2)) {
                    viewFocusSearch.requestFocus();
                    return;
                }
                View view3 = this.f30617o;
                if (view3.getVisibility() == 0) {
                    view3.requestFocus();
                } else {
                    view2.requestFocus();
                }
            }
        }
    }

    public static final class b implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f30619a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ s2 f30620b;

        public b(int i10, s2 s2Var) {
            this.f30619a = i10;
            this.f30620b = s2Var;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public final void onItemSelected(AdapterView<?> adapterView, View view, int i10, long j) {
            if (i10 != this.f30619a) {
                this.f30620b.Y(true);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public final void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:57:0x0175  */
    public static final boolean T(s2 s2Var, String str) {
        String lowerCase;
        Object next;
        Object next2;
        String str2;
        String[] strArr = xa.k.f36809a;
        if (Pattern.compile(ah.a.f(119000658870272L, strArr)).matcher(str).matches()) {
            b0(s2Var, str, ah.a.f(119232587104256L, strArr), new og.u(1), null, 8);
            return true;
        }
        if (xc.n.y(str, ah.a.f(119271241809920L, strArr), false)) {
            int i10 = 0;
            for (int i11 = 0; i11 < str.length(); i11++) {
                if (str.charAt(i11) == ':') {
                    i10++;
                }
            }
            if (2 <= i10 && i10 < 4) {
                b0(s2Var, str, ah.a.f(119361436123136L, strArr), null, new ag.e(2, s2Var, str), 4);
                return true;
            }
        }
        if (!xc.n.z(str, '/') && !xc.n.z(str, '.')) {
            for (og.v vVar : og.v.f30088p.c().values()) {
                if (xc.l.r(xc.l.t(vVar.f30092a, ah.a.f(119387205926912L, strArr), ah.a.f(119395795861504L, strArr), false), str)) {
                    b0(s2Var, str, vVar.f30092a, null, new ch.g(s2Var, 4), 4);
                    return true;
                }
            }
        }
        if (xc.n.y(str, ah.a.f(119400090828800L, strArr), false)) {
            int i12 = 0;
            for (int i13 = 0; i13 < str.length(); i13++) {
                if (kotlin.jvm.internal.l.b(str.charAt(i13), 58) >= 0) {
                    i12++;
                }
            }
            if (i12 == 5) {
                b0(s2Var, str, ah.a.f(119417270697984L, strArr), null, new ag.g(1, s2Var, str), 4);
                return true;
            }
        }
        if (xc.n.y(str, ah.a.f(119468810305536L, strArr), false) && xc.n.y(str, ah.a.f(119503170043904L, strArr), false) && xc.n.y(str, ah.a.f(119541824749568L, strArr), false) && xc.n.y(str, ah.a.f(119580479455232L, strArr), false)) {
            b0(s2Var, str, ah.a.f(119619134160896L, strArr), null, new ah.q(3, str, s2Var), 4);
            return true;
        }
        og.v.a aVar = og.v.f30088p;
        aVar.getClass();
        ah.a.f(94369021427712L, strArr);
        String strF = null;
        if (studio.scillarium.ottnavigator.a.f33453f) {
            str2 = null;
        } else {
            Map<String, og.v> mapC = aVar.c();
            if (str.length() == 0) {
                lowerCase = str;
            } else {
                Locale locale = Locale.getDefault();
                ah.a.f(94390496264192L, strArr);
                lowerCase = str.toLowerCase(locale);
                ah.a.f(94459215740928L, strArr);
            }
            Iterator<T> it = mapC.values().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!kotlin.jvm.internal.l.a(((og.v) next).f30092a, lowerCase));
            og.v vVar2 = (og.v) next;
            if (vVar2 != null) {
                str2 = vVar2.f30092a;
            } else {
                Iterator<T> it2 = mapC.values().iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!((og.v) next2).j.contains(lowerCase));
                og.v vVar3 = (og.v) next2;
                if (vVar3 != null) {
                    str2 = vVar3.f30092a;
                } else {
                    str2 = null;
                }
            }
        }
        if (str2 != null) {
            b0(s2Var, ah.a.f(119636314030080L, strArr), str2, null, null, 12);
            return true;
        }
        og.v.a aVar2 = og.v.f30088p;
        aVar2.getClass();
        ah.a.f(94532230184960L, strArr);
        if (!studio.scillarium.ottnavigator.a.f33453f && aVar2.c().containsKey(ah.a.f(94549410054144L, strArr)) && xc.n.y(str, ah.a.f(94583769792512L, strArr), false)) {
            strF = ah.a.f(94613834563584L, strArr);
        }
        String str3 = strF;
        if (str3 == null) {
            return false;
        }
        b0(s2Var, str, str3, null, null, 12);
        return true;
    }

    public static final void U(s2 s2Var, String str) {
        String[] strArr = xa.k.f36809a;
        if (xc.n.y(str, ah.a.f(118704306126848L, strArr), false) && xc.n.y(str, ah.a.f(118738665865216L, strArr), false) && xc.n.y(str, ah.a.f(118777320570880L, strArr), false) && xc.n.y(str, ah.a.f(118815975276544L, strArr), false)) {
            Uri uri = Uri.parse(str);
            a aVar = s2Var.V;
            a aVar2 = null;
            if (aVar == null) {
                ah.a.f(118854629982208L, strArr);
                aVar = null;
            }
            aVar.f30605b.setText(xc.n.i0(str, ah.a.f(118863219916800L, strArr)));
            a aVar3 = s2Var.V;
            if (aVar3 == null) {
                ah.a.f(118897579655168L, strArr);
                aVar3 = null;
            }
            TextView textView = aVar3.f30607d;
            String queryParameter = uri.getQueryParameter(ah.a.f(118906169589760L, strArr));
            if (queryParameter == null) {
                queryParameter = ah.a.f(118944824295424L, strArr);
            }
            textView.setText(queryParameter);
            a aVar4 = s2Var.V;
            if (aVar4 == null) {
                ah.a.f(118949119262720L, strArr);
            } else {
                aVar2 = aVar4;
            }
            TextView textView2 = aVar2.f30609f;
            String queryParameter2 = uri.getQueryParameter(ah.a.f(118957709197312L, strArr));
            if (queryParameter2 == null) {
                queryParameter2 = ah.a.f(118996363902976L, strArr);
            }
            textView2.setText(queryParameter2);
            s2Var.Y(true);
        }
    }

    public static void b0(final s2 s2Var, final String str, final String str2, og.u uVar, pc.l lVar, int i10) {
        pc.l pVar = uVar;
        if ((i10 & 4) != 0) {
            pVar = new og.p(6);
        }
        final pc.l lVar2 = pVar;
        if ((i10 & 8) != 0) {
            lVar = new og.y(2);
        }
        final pc.l lVar3 = lVar;
        if (fh.m.f23010a != null) {
            return;
        }
        ah.e2.f(ah.e2.f761a, new pc.a() { // from class: oh.k2
            @Override // pc.a
            public final Object invoke() {
                pc.l lVar4 = lVar2;
                String str3 = str;
                if (((Boolean) lVar4.invoke(str3)).booleanValue()) {
                    s2 s2Var2 = s2Var;
                    og.v vVar = s2Var2.W;
                    String[] strArr = xa.k.f36809a;
                    if (vVar == null) {
                        ah.a.f(121822452383744L, strArr);
                        vVar = null;
                    }
                    String str4 = vVar.f30092a;
                    String str5 = str2;
                    if (!kotlin.jvm.internal.l.a(str5, str4)) {
                        cc.n nVar = ag.g0.f588c;
                        s2.a aVar = s2Var2.V;
                        if (aVar == null) {
                            ah.a.f(121839632252928L, strArr);
                            aVar = null;
                        }
                        View view = aVar.f30618p;
                        Integer num = -1;
                        long jLongValue = num.longValue();
                        v2 v2Var = new v2(view != null ? new WeakReference(view) : null, str5, s2Var2, lVar3, str3);
                        if (jLongValue <= 0) {
                            ((Handler) ag.g0.f588c.getValue()).post(v2Var);
                        } else {
                            ((Handler) ag.g0.f588c.getValue()).postDelayed(v2Var, jLongValue);
                        }
                    }
                }
                return cc.r.f5602a;
            }
        });
    }

    @Override // lh.b
    public final String P() {
        return ah.a.f(121246926766080L, xa.k.f36809a);
    }

    @Override // lh.b
    public final int R() {
        boolean z10 = vh.m1.f35931a;
        return vh.m1.y(K()) ? R.layout.provider_edit_vertical : R.layout.provider_edit;
    }

    public final void V() {
        int iY;
        String strE;
        og.a0 a0Var = og.a0.f29882a;
        og.a0.a aVarD = og.a0.d(ag.h0.A(0, this.X), false);
        a aVar = this.V;
        String[] strArr = xa.k.f36809a;
        a aVar2 = null;
        if (aVar == null) {
            ah.a.f(120632746442752L, strArr);
            aVar = null;
        }
        aVar.f30615m.clear();
        if (aVarD != null) {
            ag.z<String, String> zVar = aVarD.f29897m;
            a aVar3 = this.V;
            if (aVar3 == null) {
                ah.a.f(120641336377344L, strArr);
                aVar3 = null;
            }
            aVar3.f30605b.setText(aVarD.f29890e);
            a aVar4 = this.V;
            if (aVar4 == null) {
                ah.a.f(120649926311936L, strArr);
                aVar4 = null;
            }
            aVar4.f30607d.setText(aVarD.f29891f);
            a aVar5 = this.V;
            if (aVar5 == null) {
                ah.a.f(120658516246528L, strArr);
                aVar5 = null;
            }
            aVar5.f30609f.setText(aVarD.f29892g);
            a aVar6 = this.V;
            if (aVar6 == null) {
                ah.a.f(120667106181120L, strArr);
                aVar6 = null;
            }
            TextView textView = aVar6.f30611h;
            if (ag.h0.E(aVarD.f29893h) != null) {
                strE = aVarD.f29893h;
            } else {
                og.v vVar = aVarD.f29896l;
                if (vVar == null) {
                    vVar = null;
                }
                if ((vVar.f30097f & 32) == 32) {
                    strE = ag.h0.E(zVar.d(ah.a.f(120564026966016L, strArr)));
                    if (strE == null) {
                        String str = aVarD.f29891f;
                        if (str == null || !xc.n.z(str, ':')) {
                            og.v vVar2 = aVarD.f29896l;
                            if (vVar2 == null) {
                                vVar2 = null;
                            }
                            strE = kotlin.jvm.internal.l.a(vVar2.f30092a, ah.a.f(120581206835200L, strArr)) ? a8.d.l() : a8.d.k();
                        } else {
                            strE = aVarD.f29891f;
                        }
                    }
                } else {
                    strE = aVarD.f29893h;
                }
            }
            textView.setText(strE);
            og.v vVar3 = this.W;
            if (vVar3 == null) {
                ah.a.f(120675696115712L, strArr);
                vVar3 = null;
            }
            for (og.o oVar : (Iterable) vVar3.f30104n.invoke()) {
                String strE2 = ag.h0.E(zVar.d(oVar.f30079a));
                if (strE2 != null) {
                    a aVar7 = this.V;
                    if (aVar7 == null) {
                        ah.a.f(120692875984896L, strArr);
                        aVar7 = null;
                    }
                    aVar7.f30615m.put(oVar, strE2);
                }
            }
            X(false);
        } else {
            og.v vVar4 = this.W;
            if (vVar4 == null) {
                ah.a.f(120701465919488L, strArr);
                vVar4 = null;
            }
            if ((vVar4.f30097f & 32) == 32) {
                a aVar8 = this.V;
                if (aVar8 == null) {
                    ah.a.f(120718645788672L, strArr);
                    aVar8 = null;
                }
                TextView textView2 = aVar8.f30611h;
                og.v vVar5 = this.W;
                if (vVar5 == null) {
                    ah.a.f(120727235723264L, strArr);
                    vVar5 = null;
                }
                textView2.setText(kotlin.jvm.internal.l.a(vVar5.f30092a, ah.a.f(120744415592448L, strArr)) ? a8.d.l() : a8.d.k());
            }
        }
        String strF = aVarD != null ? aVarD.f29894i : null;
        og.v vVar6 = this.W;
        if (vVar6 == null) {
            ah.a.f(120795955200000L, strArr);
            vVar6 = null;
        }
        if (kotlin.jvm.internal.l.a(vVar6.f30092a, ah.a.f(120813135069184L, strArr))) {
            strF = ah.a.f(120830314938368L, strArr);
        }
        og.v vVar7 = this.W;
        if (vVar7 == null) {
            ah.a.f(120838904872960L, strArr);
            vVar7 = null;
        }
        if (kotlin.jvm.internal.l.a(vVar7.f30092a, ah.a.f(120856084742144L, strArr))) {
            strF = ah.a.f(120877559578624L, strArr);
        }
        if (aVarD != null) {
            og.v vVar8 = this.W;
            if (vVar8 == null) {
                ah.a.f(120886149513216L, strArr);
                vVar8 = null;
            }
            iY = dc.k.y(vVar8.f30099h, strF);
        } else {
            iY = -1;
        }
        if (iY != -1) {
            a aVar9 = this.V;
            if (aVar9 == null) {
                ah.a.f(120903329382400L, strArr);
                aVar9 = null;
            }
            aVar9.j.setSelection(iY);
        }
        a aVar10 = this.V;
        if (aVar10 == null) {
            ah.a.f(120911919316992L, strArr);
        } else {
            aVar2 = aVar10;
        }
        aVar2.j.setOnItemSelectedListener(new b(iY, this));
        Y(aVarD == null || aVarD.b());
    }

    public final String W() {
        og.v vVar = this.W;
        og.v vVar2 = null;
        String[] strArr = xa.k.f36809a;
        if (vVar == null) {
            ah.a.f(119640608997376L, strArr);
            vVar = null;
        }
        String str = vVar.f30100i.get(ah.a.f(119657788866560L, strArr));
        if (str != null) {
            return str;
        }
        og.v vVar3 = this.W;
        if (vVar3 == null) {
            ah.a.f(119683558670336L, strArr);
        } else {
            vVar2 = vVar3;
        }
        if ((vVar2.f30097f & 32) == 32) {
            return ah.a.f(119700738539520L, strArr);
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_token);
        ah.a.f(119722213376000L, strArr);
        return string;
    }

    public final void X(boolean z10) {
        a aVar = this.V;
        String[] strArr = xa.k.f36809a;
        a aVar2 = null;
        if (aVar == null) {
            ah.a.f(120929099186176L, strArr);
            aVar = null;
        }
        TextView textView = aVar.f30614l;
        a aVar3 = this.V;
        if (aVar3 == null) {
            ah.a.f(120937689120768L, strArr);
            aVar3 = null;
        }
        textView.setText(dc.s.h0(aVar3.f30615m.entrySet(), ah.a.f(120946279055360L, strArr), null, null, new og.z(3), 30));
        if (z10) {
            a aVar4 = this.V;
            if (aVar4 == null) {
                ah.a.f(120954868989952L, strArr);
            } else {
                aVar2 = aVar4;
            }
            aVar2.f30614l.requestFocus();
            Y(true);
        }
    }

    public final void Y(boolean z10) {
        this.Y = z10;
        a aVar = this.V;
        if (aVar == null) {
            ah.a.f(120920509251584L, xa.k.f36809a);
            aVar = null;
        }
        aVar.f30617o.setVisibility(this.Y ? 0 : 4);
    }

    public final void Z() {
        og.v vVar = this.W;
        pc.a aVar = null;
        String[] strArr = xa.k.f36809a;
        if (vVar == null) {
            ah.a.f(120963458924544L, strArr);
            vVar = null;
        }
        Object objInvoke = vVar.f30104n.invoke();
        if (((List) objInvoke).isEmpty()) {
            objInvoke = null;
        }
        List<og.o> list = (List) objInvoke;
        if (list == null) {
            return;
        }
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attrs);
        ah.a.f(120984933761024L, strArr);
        sh.h hVar = new sh.h(string, aVar, 6);
        for (og.o oVar : list) {
            a aVar2 = this.V;
            if (aVar2 == null) {
                ah.a.f(121049358270464L, strArr);
                aVar2 = null;
            }
            String str = (String) aVar2.f30615m.get(oVar);
            sh.h.d(hVar, (CharSequence) oVar.f30080b.invoke(), str, null, false, false, null, null, null, null, null, null, false, null, null, false, new jh.u(oVar, str, this, 2), 65532);
        }
        FragmentActivity fragmentActivityK = K();
        ah.a.f(121057948205056L, strArr);
        hVar.g(fragmentActivityK);
    }

    /* JADX WARN: Code duplicated, block: B:97:0x01f6  */
    @SuppressLint({"SetTextI18n"})
    public final void a0() {
        int i10;
        og.v vVar = this.W;
        String[] strArr = xa.k.f36809a;
        a aVar = null;
        if (vVar == null) {
            ah.a.f(119859652329472L, strArr);
            vVar = null;
        }
        if (vVar.f30098g.length != 0) {
            a aVar2 = this.V;
            if (aVar2 == null) {
                ah.a.f(119876832198656L, strArr);
                aVar2 = null;
            }
            Spinner spinner = aVar2.j;
            FragmentActivity fragmentActivityK = K();
            og.v vVar2 = this.W;
            if (vVar2 == null) {
                ah.a.f(119885422133248L, strArr);
                vVar2 = null;
            }
            spinner.setAdapter((SpinnerAdapter) new ArrayAdapter(fragmentActivityK, android.R.layout.simple_spinner_dropdown_item, vVar2.f30098g));
        }
        a aVar3 = this.V;
        if (aVar3 == null) {
            ah.a.f(119902602002432L, strArr);
            aVar3 = null;
        }
        TextView textView = aVar3.f30604a;
        og.v vVar3 = this.W;
        if (vVar3 == null) {
            ah.a.f(119928371806208L, strArr);
            vVar3 = null;
        }
        textView.setVisibility((vVar3.f30097f & 1) == 1 ? 0 : 8);
        a aVar4 = this.V;
        if (aVar4 == null) {
            ah.a.f(119945551675392L, strArr);
            aVar4 = null;
        }
        TextView textView2 = aVar4.f30605b;
        a aVar5 = this.V;
        if (aVar5 == null) {
            ah.a.f(119954141609984L, strArr);
            aVar5 = null;
        }
        textView2.setVisibility(aVar5.f30604a.getVisibility());
        a aVar6 = this.V;
        if (aVar6 == null) {
            ah.a.f(119962731544576L, strArr);
            aVar6 = null;
        }
        TextView textView3 = aVar6.f30606c;
        og.v vVar4 = this.W;
        if (vVar4 == null) {
            ah.a.f(119971321479168L, strArr);
            vVar4 = null;
        }
        textView3.setVisibility((vVar4.f30097f & 2) == 2 ? 0 : 8);
        a aVar7 = this.V;
        if (aVar7 == null) {
            ah.a.f(119988501348352L, strArr);
            aVar7 = null;
        }
        TextView textView4 = aVar7.f30606c;
        og.v vVar5 = this.W;
        if (vVar5 == null) {
            ah.a.f(119997091282944L, strArr);
            vVar5 = null;
        }
        String string = vVar5.f30100i.get(ah.a.f(120014271152128L, strArr));
        if (string == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_login);
            ah.a.f(120044335923200L, strArr);
        }
        textView4.setText(string);
        a aVar8 = this.V;
        if (aVar8 == null) {
            ah.a.f(120108760432640L, strArr);
            aVar8 = null;
        }
        TextView textView5 = aVar8.f30607d;
        a aVar9 = this.V;
        if (aVar9 == null) {
            ah.a.f(120117350367232L, strArr);
            aVar9 = null;
        }
        textView5.setVisibility(aVar9.f30606c.getVisibility());
        a aVar10 = this.V;
        if (aVar10 == null) {
            ah.a.f(120125940301824L, strArr);
            aVar10 = null;
        }
        TextView textView6 = aVar10.f30608e;
        og.v vVar6 = this.W;
        if (vVar6 == null) {
            ah.a.f(120134530236416L, strArr);
            vVar6 = null;
        }
        textView6.setVisibility((vVar6.f30097f & 2) == 2 ? 0 : 8);
        a aVar11 = this.V;
        if (aVar11 == null) {
            ah.a.f(120151710105600L, strArr);
            aVar11 = null;
        }
        TextView textView7 = aVar11.f30608e;
        og.v vVar7 = this.W;
        if (vVar7 == null) {
            ah.a.f(120160300040192L, strArr);
            vVar7 = null;
        }
        String string2 = vVar7.f30100i.get(ah.a.f(120177479909376L, strArr));
        if (string2 == null) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_pass);
            ah.a.f(120203249713152L, strArr);
        }
        textView7.setText(string2);
        a aVar12 = this.V;
        if (aVar12 == null) {
            ah.a.f(120267674222592L, strArr);
            aVar12 = null;
        }
        TextView textView8 = aVar12.f30609f;
        a aVar13 = this.V;
        if (aVar13 == null) {
            ah.a.f(120276264157184L, strArr);
            aVar13 = null;
        }
        textView8.setVisibility(aVar13.f30608e.getVisibility());
        a aVar14 = this.V;
        if (aVar14 == null) {
            ah.a.f(120284854091776L, strArr);
            aVar14 = null;
        }
        TextView textView9 = aVar14.f30610g;
        og.v vVar8 = this.W;
        if (vVar8 == null) {
            ah.a.f(120293444026368L, strArr);
            vVar8 = null;
        }
        if ((vVar8.f30097f & 4) != 4) {
            og.v vVar9 = this.W;
            if (vVar9 == null) {
                ah.a.f(120310623895552L, strArr);
                vVar9 = null;
            }
            if ((vVar9.f30097f & 32) == 32) {
                i10 = 0;
            } else {
                i10 = 8;
            }
        } else {
            i10 = 0;
        }
        textView9.setVisibility(i10);
        a aVar15 = this.V;
        if (aVar15 == null) {
            ah.a.f(120327803764736L, strArr);
            aVar15 = null;
        }
        aVar15.f30610g.setText(W());
        a aVar16 = this.V;
        if (aVar16 == null) {
            ah.a.f(120336393699328L, strArr);
            aVar16 = null;
        }
        TextView textView10 = aVar16.f30611h;
        a aVar17 = this.V;
        if (aVar17 == null) {
            ah.a.f(120344983633920L, strArr);
            aVar17 = null;
        }
        textView10.setVisibility(aVar17.f30610g.getVisibility());
        a aVar18 = this.V;
        if (aVar18 == null) {
            ah.a.f(120353573568512L, strArr);
            aVar18 = null;
        }
        TextView textView11 = aVar18.f30612i;
        og.v vVar10 = this.W;
        if (vVar10 == null) {
            ah.a.f(120362163503104L, strArr);
            vVar10 = null;
        }
        textView11.setVisibility((vVar10.f30097f & 8) == 8 ? 0 : 8);
        a aVar19 = this.V;
        if (aVar19 == null) {
            ah.a.f(120379343372288L, strArr);
            aVar19 = null;
        }
        TextView textView12 = aVar19.f30612i;
        og.v vVar11 = this.W;
        if (vVar11 == null) {
            ah.a.f(120387933306880L, strArr);
            vVar11 = null;
        }
        String string3 = vVar11.f30100i.get(ah.a.f(120405113176064L, strArr));
        if (string3 == null) {
            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
            string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.provider_field_server);
            ah.a.f(120439472914432L, strArr);
        }
        textView12.setText(string3);
        a aVar20 = this.V;
        if (aVar20 == null) {
            ah.a.f(120503897423872L, strArr);
            aVar20 = null;
        }
        Spinner spinner2 = aVar20.j;
        a aVar21 = this.V;
        if (aVar21 == null) {
            ah.a.f(120512487358464L, strArr);
            aVar21 = null;
        }
        spinner2.setVisibility(aVar21.f30612i.getVisibility());
        a aVar22 = this.V;
        if (aVar22 == null) {
            ah.a.f(120521077293056L, strArr);
            aVar22 = null;
        }
        TextView textView13 = aVar22.f30613k;
        og.v vVar12 = this.W;
        if (vVar12 == null) {
            ah.a.f(120529667227648L, strArr);
            vVar12 = null;
        }
        textView13.setVisibility(((Collection) vVar12.f30104n.invoke()).isEmpty() ? 8 : 0);
        a aVar23 = this.V;
        if (aVar23 == null) {
            ah.a.f(120546847096832L, strArr);
            aVar23 = null;
        }
        TextView textView14 = aVar23.f30614l;
        a aVar24 = this.V;
        if (aVar24 == null) {
            ah.a.f(120555437031424L, strArr);
        } else {
            aVar = aVar24;
        }
        textView14.setVisibility(aVar.f30613k.getVisibility());
    }

    @Override // lh.b, androidx.fragment.app.c
    @SuppressLint({"SetTextI18n"})
    public final View x(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(118515327565824L, strArr);
        View viewX = super.x(layoutInflater, viewGroup, bundle);
        a aVar = null;
        if (viewX == null) {
            return null;
        }
        Bundle bundle2 = this.f2809f;
        og.a0 a0Var = og.a0.f29882a;
        og.v vVarP = og.a0.p(bundle2 != null ? bundle2.getString(ah.a.f(118553982271488L, strArr)) : null);
        if (vVarP == null) {
            FragmentActivity fragmentActivityD = d();
            if (fragmentActivityD != null) {
                fragmentActivityD.finish();
            }
            return viewX;
        }
        this.W = vVarP;
        this.X = bundle2 != null ? bundle2.getString(ah.a.f(118592636977152L, strArr)) : null;
        this.V = new a(this, viewX);
        a0();
        V();
        a aVar2 = this.V;
        if (aVar2 == null) {
            ah.a.f(118626996715520L, strArr);
            aVar2 = null;
        }
        TextView textView = aVar2.f30605b;
        a aVar3 = this.V;
        if (aVar3 == null) {
            ah.a.f(118635586650112L, strArr);
            aVar3 = null;
        }
        TextView textView2 = aVar3.f30607d;
        a aVar4 = this.V;
        if (aVar4 == null) {
            ah.a.f(118644176584704L, strArr);
            aVar4 = null;
        }
        TextView textView3 = aVar4.f30609f;
        a aVar5 = this.V;
        if (aVar5 == null) {
            ah.a.f(118652766519296L, strArr);
            aVar5 = null;
        }
        TextView textView4 = aVar5.f30611h;
        a aVar6 = this.V;
        if (aVar6 == null) {
            ah.a.f(118661356453888L, strArr);
            aVar6 = null;
        }
        TextView textView5 = aVar6.f30612i;
        a aVar7 = this.V;
        if (aVar7 == null) {
            ah.a.f(118669946388480L, strArr);
            aVar7 = null;
        }
        TextView textView6 = aVar7.f30614l;
        a aVar8 = this.V;
        if (aVar8 == null) {
            ah.a.f(118678536323072L, strArr);
            aVar8 = null;
        }
        View view = aVar8.f30617o;
        a aVar9 = this.V;
        if (aVar9 == null) {
            ah.a.f(118687126257664L, strArr);
            aVar9 = null;
        }
        View view2 = aVar9.f30618p;
        a aVar10 = this.V;
        if (aVar10 == null) {
            ah.a.f(118695716192256L, strArr);
        } else {
            aVar = aVar10;
        }
        for (View view3 : Arrays.asList(textView, textView2, textView3, textView4, textView5, textView6, view, view2, aVar.f30616n)) {
            boolean z10 = vh.m1.f35931a;
            vh.m1.a(view3);
        }
        vh.e.b(new ah.a1(viewX, 11));
        return viewX;
    }
}
