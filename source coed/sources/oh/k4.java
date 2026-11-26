package oh;

import ah.c5;
import ah.l5;
import android.view.View;
import com.ctc.wstx.cfg.XmlConsts;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.IconWithText;

/* JADX INFO: loaded from: classes4.dex */
public final class k4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d4 f30410a;

    public k4(d4 d4Var, final String str, IconWithText iconWithText) {
        this.f30410a = d4Var;
        boolean z10 = vh.m1.f35931a;
        vh.m1.a(iconWithText);
        iconWithText.setOnClickListener(new View.OnClickListener() { // from class: oh.i4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                k4 k4Var = this;
                d4 d4Var2 = k4Var.f30410a;
                String str2 = str;
                if (str2.equals("cfg")) {
                    cc.n nVar = ah.x3.f1092a;
                    ah.x3.f(d4Var2.K(), new dh.g(k4Var, 9));
                    return;
                }
                if (str2.equals("sort")) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.select_sort_order), (pc.a) null, 6);
                    ah.b0 b0Var = new ah.b0(k4Var, 4);
                    String str3 = d4Var2.o0.f25893a;
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_abc), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str3, "abc")), false, null, null, false, new ah.c1(b0Var, 11), 64510);
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_cba), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str3, "cba")), false, null, null, false, new ah.d0(b0Var, 13), 64510);
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.sort_order_uploaded), null, null, false, true, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str3, "upl")), false, null, null, false, new ah.i4(b0Var, 8), 64494);
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_channel_sort_mode_prov), null, null, false, true, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str3, "prov")), false, null, null, false, new ah.f0(b0Var, 12), 64494);
                    sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.release_date), null, null, false, true, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str3, "year")), false, null, null, false, new ah.u3(b0Var, 8), 64494);
                    hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended));
                    if (d4Var2.f30237m0 || !kg.g3.f26788z4.l(true)) {
                        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.dirs_should_be_first), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kg.f3.f26632s.a()), false, null, null, false, new c5(k4Var, 9), 64510);
                    }
                    hVar.g(d4Var2.K());
                }
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v2, types: [boolean, int] */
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
    public final void a() {
        d4 d4Var;
        boolean z10;
        String str;
        final ?? r10;
        String string;
        d4 d4Var2;
        String string2;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_settings), (pc.a) null, 6);
        d4 d4Var3 = this.f30410a;
        boolean z11 = d4Var3.f30237m0;
        int i10 = 15;
        if (z11) {
            d4Var = d4Var3;
            z10 = z11;
            str = null;
            r10 = 1;
        } else {
            z10 = z11;
            str = null;
            d4Var = d4Var3;
            r10 = 1;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_dir_sep_from_videos), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kg.g3.f26788z4.l(true)), false, null, null, false, new l5(this, i10), 64510);
        }
        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title);
        kg.g3 g3Var = kg.g3.f26760u4;
        String strY = g3Var.y(r10);
        if (strY != null) {
            switch (strY) {
                case "card_s":
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.small_cards);
                    break;
                case "hor":
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.horizontal_gallery_view);
                    break;
                case "card":
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.large_cards);
                    break;
                case "list":
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view1);
                    break;
                case "vert":
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.vertical_gallery_view);
                    break;
                default:
                    string = str;
                    break;
            }
        } else {
            string = str;
        }
        sh.h.d(hVar, string3, string, null, false, false, null, 2269, null, null, null, null, false, null, null, false, new pc.a(this) { // from class: oh.j4

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ k4 f30392b;

            {
                this.f30392b = this;
            }

            @Override // pc.a
            public final Object invoke() {
                int i11 = r10;
                k4 k4Var = this.f30392b;
                switch (i11) {
                    case 0:
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_temp_stream_link), false, null, 14).q(k4Var.f30410a.K(), new eg.a(k4Var, 8), new ch.m(k4Var, 5));
                        break;
                    default:
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title), (pc.a) null, 6);
                        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view1);
                        kg.g3 g3Var2 = kg.g3.f26760u4;
                        sh.h.d(hVar2, string4, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "list")), false, null, null, false, new dh.i(k4Var, 7), 64510);
                        sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.large_cards), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "card")), false, null, null, false, new ah.p1(k4Var, 10), 64510);
                        sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.small_cards), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "card_s")), false, null, null, false, new ah.q1(k4Var, 5), 64510);
                        sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.horizontal_gallery_view), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "hor")), false, null, null, false, new gh.k(k4Var, 8), 64510);
                        sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.vertical_gallery_view), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "vert")), false, null, null, false, new ah.m2(k4Var, 12), 64510);
                        hVar2.g(k4Var.f30410a.K());
                        break;
                }
                return cc.r.f5602a;
            }
        }, 65468);
        int i11 = 13;
        if (!z10) {
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_desc);
            String strY2 = kg.g3.f26782y4.y(r10);
            if (kotlin.jvm.internal.l.a(strY2, XmlConsts.XML_SA_YES)) {
                string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
            } else {
                string2 = kotlin.jvm.internal.l.a(strY2, XmlConsts.XML_SA_NO) ? studio.scillarium.ottnavigator.b.a.a().getString(R.string.no) : studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
            }
            sh.h.d(hVar, string4, string2, null, false, false, null, 764, null, null, null, null, false, null, null, false, new ah.r2(this, i11), 65468);
        }
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_info_before_vod), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kg.g3.A4.l(r10)), false, null, null, false, new ah.s3(11), 64510);
        sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.use_local_search), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kg.g3.f26771w4.l(r10)), false, null, null, false, new ah.e(15), 64510);
        if (((int) kg.g3.f26778y0.t(r10)) >= 0) {
            hVar.i(studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_extended));
            d4 d4Var4 = d4Var;
            d4Var2 = d4Var4;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.show_hidden_content), null, null, false, true, null, null, null, null, null, Boolean.valueOf(d4Var4.f30241r0), false, null, null, false, new ah.i4(this, 9), 64494);
            cc.n nVar = vh.p.f35950a;
            if (!vh.p.i() && wc.q.z(wc.m.y("hor", "vert"), g3Var.y(r10))) {
                sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.hide_name_if_has_poster), null, null, false, true, null, null, null, null, null, Boolean.valueOf(kg.f3.f26634v.a()), false, null, null, false, new ah.f0(this, 13), 64494);
            }
            final int i12 = 0;
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data), null, null, false, false, null, 1778, null, null, null, null, false, null, null, false, new ah.u3(this, 9), 65470);
            sh.h.d(hVar, studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_temp_stream_link), studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live), null, false, true, null, 531, null, null, null, null, false, null, null, false, new pc.a(this) { // from class: oh.j4

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ k4 f30392b;

                {
                    this.f30392b = this;
                }

                @Override // pc.a
                public final Object invoke() {
                    int i13 = i12;
                    k4 k4Var = this.f30392b;
                    switch (i13) {
                        case 0:
                            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                            new sh.a3(studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_temp_stream_link), false, null, 14).q(k4Var.f30410a.K(), new eg.a(k4Var, 8), new ch.m(k4Var, 5));
                            break;
                        default:
                            studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                            sh.h hVar2 = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view_title), (pc.a) null, 6);
                            String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.setting_list_view1);
                            kg.g3 g3Var2 = kg.g3.f26760u4;
                            sh.h.d(hVar2, string5, null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "list")), false, null, null, false, new dh.i(k4Var, 7), 64510);
                            sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.large_cards), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "card")), false, null, null, false, new ah.p1(k4Var, 10), 64510);
                            sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.small_cards), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "card_s")), false, null, null, false, new ah.q1(k4Var, 5), 64510);
                            sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.horizontal_gallery_view), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "hor")), false, null, null, false, new gh.k(k4Var, 8), 64510);
                            sh.h.d(hVar2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.vertical_gallery_view), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3Var2.y(true), "vert")), false, null, null, false, new ah.m2(k4Var, 12), 64510);
                            hVar2.g(k4Var.f30410a.K());
                            break;
                    }
                    return cc.r.f5602a;
                }
            }, 65452);
        } else {
            d4Var2 = d4Var;
        }
        hVar.g(d4Var2.K());
    }
}
