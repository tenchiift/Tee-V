package vh;

import ah.b3;
import ah.m3;
import ah.n2;
import ah.r2;
import ah.v2;
import ah.w4;
import ah.z3;
import android.app.Activity;
import com.applovin.impl.v8;
import com.huawei.hms.framework.common.ContainerUtils;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.g3;
import org.json.JSONObject;
import sh.a3;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Activity f35981a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final og.a0.a f35982b;

    public static final class a implements pc.a<cc.r> {
        public a() {
        }

        @Override // pc.a
        public final Object invoke() {
            r0.this.c();
            return cc.r.f5602a;
        }
    }

    public static final class b implements pc.l<String, cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ r0 f35984a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Object f35985b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f35986c;

        public b(String str, Map map, r0 r0Var) {
            this.f35984a = r0Var;
            this.f35985b = map;
            this.f35986c = str;
        }

        /* JADX WARN: Type inference failed for: r1v2, types: [java.lang.Object, java.util.List] */
        /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object, java.util.Map] */
        @Override // pc.l
        public final Object invoke(Object obj) throws IOException {
            r0 r0Var = this.f35984a;
            String[] strArr = xa.k.f36809a;
            ah.a.f(15470472200192L, strArr);
            String strE = ag.h0.E((String) obj);
            if (strE == null) {
                r0Var.c();
            } else {
                LinkedHashMap linkedHashMap = new LinkedHashMap((Map) this.f35985b);
                linkedHashMap.put(this.f35986c, strE);
                ag.z<String, String> zVar = r0Var.f35982b.f29897m;
                String strF = ah.a.f(19791209299968L, strArr);
                ah.a.f(19812684136448L, strArr);
                zVar.i(strF, new JSONObject(linkedHashMap).toString());
                cc.r rVar = cc.r.f5602a;
                og.a0 a0Var = og.a0.f29882a;
                g3.f26686i.getClass();
                og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
                r0Var.c();
            }
            return cc.r.f5602a;
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ String f35987a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ r0 f35988b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Object f35989c;

        public c(String str, Map map, r0 r0Var) {
            this.f35987a = str;
            this.f35988b = r0Var;
            this.f35989c = map;
        }

        /* JADX WARN: Type inference failed for: r7v0, types: [java.lang.Object, java.util.Map] */
        @Override // java.lang.Runnable
        public final void run() {
            String str = this.f35987a;
            try {
                a3 a3Var = new a3("Value [" + str + "]", false, null, 14);
                r0 r0Var = this.f35988b;
                a3Var.q(r0Var.f35981a, r0Var.new a(), new b(str, this.f35989c, r0Var));
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements pc.a<cc.r> {
        public d() {
        }

        @Override // pc.a
        public final Object invoke() {
            r0.this.e();
            return cc.r.f5602a;
        }
    }

    public static final class e implements pc.l<String, String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final e f35991a = new e();

        @Override // pc.l
        public final Object invoke(Object obj) {
            String str = (String) obj;
            ah.a.f(14684493185024L, xa.k.f36809a);
            return str;
        }
    }

    public static final class f implements pc.p<Collection<? extends String>, Collection<? extends String>, cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ List<String> f35992a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List<String> f35993b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ r0 f35994c;

        public f(List<String> list, List<String> list2, r0 r0Var) {
            this.f35992a = list;
            this.f35993b = list2;
            this.f35994c = r0Var;
        }

        /* JADX WARN: Type inference failed for: r12v4, types: [java.lang.Object, java.util.List] */
        /* JADX WARN: Type inference failed for: r1v8, types: [java.lang.Object, java.util.List] */
        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) throws IOException {
            Collection collection = (Collection) obj;
            r0 r0Var = this.f35994c;
            String[] strArr = xa.k.f36809a;
            ah.a.f(19701014986752L, strArr);
            ah.a.f(19735374725120L, strArr);
            if (!collection.isEmpty() && !this.f35992a.equals(collection)) {
                if (collection.size() == this.f35993b.size()) {
                    r0Var.f35982b.f29897m.i(ah.a.f(18129056956416L, strArr), null);
                    cc.r rVar = cc.r.f5602a;
                    og.a0 a0Var = og.a0.f29882a;
                    g3.f26686i.getClass();
                    og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
                } else {
                    r0Var.f35982b.f29897m.i(ah.a.f(5746666242048L, strArr), dc.s.h0(collection, ah.a.f(5772436045824L, strArr), null, null, null, 62));
                    cc.r rVar2 = cc.r.f5602a;
                    og.a0 a0Var2 = og.a0.f29882a;
                    g3.f26686i.getClass();
                    og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
                    Activity activity = r0Var.f35981a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data);
                    ah.a.f(10234907066368L, strArr);
                    Integer num = 20;
                    sh.h.a.a(activity, string, null, new ag.a0((long) (num.doubleValue() * 1000)), null, new ah.f0(r0Var, 19), new o0(1, r0Var), 20);
                }
            }
            return cc.r.f5602a;
        }
    }

    public static final class g implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ List f35995a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ r0 f35996b;

        public g(List list, r0 r0Var) {
            this.f35995a = list;
            this.f35996b = r0Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            List list = this.f35995a;
            r0 r0Var = this.f35996b;
            og.a0.a aVar = r0Var.f35982b;
            Activity activity = r0Var.f35981a;
            try {
                boolean zIsEmpty = list.isEmpty();
                String[] strArr = xa.k.f36809a;
                if (zIsEmpty) {
                    boolean z10 = m1.f35931a;
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found);
                    ah.a.f(11742440587264L, strArr);
                    m1.B(activity, string, null);
                    return;
                }
                String strD = aVar.f29897m.d(ah.a.f(11806865096704L, strArr));
                List listW = strD != null ? xc.n.W(strD, new char[]{','}, 6) : dc.u.f21755a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories);
                ah.a.f(11836929867776L, strArr);
                String str = aVar.f29889d;
                lh.t tVar = new lh.t(activity, list, r0Var.new d(), e.f35991a);
                List list2 = listW;
                if (list2.isEmpty()) {
                    list2 = list;
                }
                tVar.b(list2, new f(listW, list, r0Var));
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class h<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = (String) t10;
            int length = lowerCase.length();
            String[] strArr = xa.k.f36809a;
            if (length != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(15187004358656L, strArr);
                lowerCase = lowerCase.toLowerCase(locale);
                ah.a.f(15255723835392L, strArr);
            }
            String lowerCase2 = (String) t11;
            if (lowerCase2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(15328738279424L, strArr);
                lowerCase2 = lowerCase2.toLowerCase(locale2);
                ah.a.f(15397457756160L, strArr);
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public static final class i implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ r0 f35997a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ List f35998b;

        public i(List list, r0 r0Var) {
            this.f35997a = r0Var;
            this.f35998b = list;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f35997a.f(this.f35998b);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class j<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            String lowerCase = (String) t10;
            int length = lowerCase.length();
            String[] strArr = xa.k.f36809a;
            if (length != 0) {
                Locale locale = Locale.getDefault();
                ah.a.f(15496242003968L, strArr);
                lowerCase = lowerCase.toLowerCase(locale);
                ah.a.f(15564961480704L, strArr);
            }
            String lowerCase2 = (String) t11;
            if (lowerCase2.length() != 0) {
                Locale locale2 = Locale.getDefault();
                ah.a.f(15637975924736L, strArr);
                lowerCase2 = lowerCase2.toLowerCase(locale2);
                ah.a.f(15706695401472L, strArr);
            }
            return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
        }
    }

    public r0(Activity activity, og.a0.a aVar) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(5781025980416L, strArr);
        ah.a.f(5798205849600L, strArr);
        this.f35981a = activity;
        this.f35982b = aVar;
        if (aVar.a()) {
            e();
            return;
        }
        boolean z10 = m1.f35931a;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.can_not_be_edited);
        ah.a.f(5811090751488L, strArr);
        m1.B(activity, string, null);
    }

    public static void b(final r0 r0Var, sh.h hVar, final String str, final String str2, final Map map, gg.a aVar, Integer num, int i10) {
        final boolean z10 = (i10 & 16) == 0;
        gg.a aVar2 = (i10 & 32) != 0 ? null : aVar;
        Integer num2 = (i10 & 64) != 0 ? null : num;
        String[] strArr = xa.k.f36809a;
        ah.a.f(9934259355648L, strArr);
        ah.a.f(9947144257536L, strArr);
        ah.a.f(9972914061312L, strArr);
        ah.a.f(10007273799680L, strArr);
        String strD = r0Var.f35982b.f29897m.d(str2);
        if (strD == null) {
            strD = ah.a.f(10037338570752L, strArr);
        }
        final String str3 = strD;
        sh.h.d(hVar, str, (String) map.get(str3), null, false, z10, aVar2, num2, null, null, null, null, false, null, null, false, new pc.a() { // from class: vh.m0
            @Override // pc.a
            public final Object invoke() {
                m0 m0Var = this;
                r0 r0Var2 = r0Var;
                sh.h hVar2 = new sh.h(str, new eg.a(r0Var2, 12), 4);
                for (Map.Entry entry : map.entrySet()) {
                    String str4 = (String) entry.getKey();
                    sh.h.d(hVar2, (String) entry.getValue(), null, null, false, z10, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(str4, str3)), false, null, null, false, new hh.t(str4, r0Var2, str2, 6), 64494);
                    r0Var2 = r0Var2;
                    m0Var = this;
                }
                hVar2.g(r0Var2.f35981a);
                return cc.r.f5602a;
            }
        }, 65420);
    }

    /* JADX WARN: Type inference failed for: r0v0, types: [java.lang.Object, java.util.List] */
    public static void d(pc.a aVar) throws IOException {
        if (aVar != null) {
            aVar.invoke();
        }
        og.a0 a0Var = og.a0.f29882a;
        g3.f26686i.getClass();
        og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
    }

    public static void g(r0 r0Var, sh.h hVar, String str, String str2, gg.a aVar, Integer num, int i10) {
        boolean z10 = (i10 & 8) == 0;
        gg.a aVar2 = (i10 & 16) != 0 ? null : aVar;
        Integer num2 = (i10 & 32) != 0 ? null : num;
        String[] strArr = xa.k.f36809a;
        ah.a.f(9771050598400L, strArr);
        ah.a.f(9783935500288L, strArr);
        ah.a.f(9809705304064L, strArr);
        sh.h.d(hVar, str, r0Var.f35982b.f29897m.d(str2), null, false, z10, aVar2, num2, null, null, null, null, false, null, null, false, new kg.b0(str, r0Var, str2, 6, false), 65420);
    }

    public final void a(sh.h hVar, String str, String str2, boolean z10) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(9844065042432L, strArr);
        ah.a.f(9856949944320L, strArr);
        ah.a.f(9882719748096L, strArr);
        og.a0.a aVar = this.f35982b;
        if (z10) {
            sh.h.d(hVar, str, null, new n2(4, this, str2), false, false, null, null, null, null, null, Boolean.valueOf(!kotlin.jvm.internal.l.a(aVar.f29897m.d(str2), ah.a.f(9925669421056L, strArr))), false, null, null, false, new og.h0(11, this, str2), 64506);
        } else {
            sh.h.d(hVar, str, null, new m3(9, this, str2), false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(aVar.f29897m.d(str2), ah.a.f(9917079486464L, strArr))), false, null, null, false, new ah.w0(7, this, str2), 64506);
        }
    }

    public final void c() {
        r0 r0Var = this;
        String[] strArr = xa.k.f36809a;
        sh.h hVar = new sh.h(ah.a.f(10041633538048L, strArr), new l0(1, r0Var), 4);
        cc.n nVar = ag.k.f605a;
        Map mapJ = ag.k.j(r0Var.f35982b.f29897m.d(ah.a.f(10140417785856L, strArr)));
        for (Map.Entry entry : mapJ.entrySet()) {
            sh.h.d(hVar, (CharSequence) entry.getKey(), (CharSequence) entry.getValue(), null, false, false, null, 447, null, null, null, null, false, null, null, false, new oh.d1(mapJ, r0Var, entry, 3), 65468);
            strArr = strArr;
            mapJ = mapJ;
            r0Var = this;
        }
        Map map = mapJ;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.add_new_item);
        ah.a.f(10166187589632L, strArr);
        sh.h.d(hVar, string, null, null, false, false, null, 1044, null, null, null, null, false, null, null, false, new z3(14, this, map), 65470);
        hVar.g(this.f35981a);
    }

    /* JADX WARN: Code duplicated, block: B:45:0x032d  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.lang.Object, vh.r0] */
    /* JADX WARN: Type inference failed for: r0v24 */
    /* JADX WARN: Type inference failed for: r0v25 */
    /* JADX WARN: Type inference failed for: r11v11 */
    /* JADX WARN: Type inference failed for: r11v12 */
    /* JADX WARN: Type inference failed for: r11v2, types: [og.m] */
    /* JADX WARN: Type inference failed for: r11v25 */
    /* JADX WARN: Type inference failed for: r11v26 */
    /* JADX WARN: Type inference failed for: r11v8, types: [og.m] */
    /* JADX WARN: Type inference failed for: r2v139 */
    /* JADX WARN: Type inference failed for: r2v143 */
    /* JADX WARN: Type inference failed for: r2v15, types: [og.m] */
    /* JADX WARN: Type inference failed for: r2v150 */
    /* JADX WARN: Type inference failed for: r2v151 */
    /* JADX WARN: Type inference failed for: r2v2, types: [og.m] */
    /* JADX WARN: Type inference failed for: r2v56, types: [kg.g3] */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v33 */
    /* JADX WARN: Type inference failed for: r7v34 */
    /* JADX WARN: Type inference failed for: r9v1 */
    /* JADX WARN: Type inference failed for: r9v2, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r9v20 */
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
    public final void e() {
        String str;
        int i10;
        sh.h hVar;
        ?? r10;
        ?? r11;
        sh.h hVar2;
        String[] strArr;
        og.a0.a aVar;
        ag.z<String, String> zVar;
        ?? r12;
        String strA;
        boolean z10;
        String strF;
        r0 r0Var = this;
        Integer num = 20;
        Integer num2 = 10;
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attrs);
        String[] strArr2 = xa.k.f36809a;
        ah.a.f(5879810228224L, strArr2);
        sh.h hVar3 = new sh.h(string, (pc.a) null, 6);
        og.a0.a aVar2 = r0Var.f35982b;
        String str2 = aVar2.f29889d;
        ag.z<String, String> zVar2 = aVar2.f29897m;
        sh.h.h(hVar3, str2, null, 2);
        String str3 = aVar2.f29889d;
        og.v vVar = aVar2.f29896l;
        if (vVar == null) {
            vVar = null;
        }
        if (!xc.n.y(str3, vVar.b(), true)) {
            og.v vVar2 = aVar2.f29896l;
            if (vVar2 == null) {
                vVar2 = null;
            }
            sh.h.h(hVar3, vVar2.b(), null, 2);
        }
        hVar3.f32809f = ah.a.f(5944234737664L, strArr2);
        String strD = zVar2.d(ah.a.f(5952824672256L, strArr2));
        if (strD == null) {
            strD = ah.a.f(5970004541440L, strArr2);
        }
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_codec);
        ah.a.f(5995774345216L, strArr2);
        g3.f26686i.getClass();
        cc.j jVar = (cc.j) g3.a.g().get(strD);
        if (jVar != null) {
            int iIntValue = ((Number) jVar.f5589b).intValue();
            if (iIntValue == 0) {
                strF = ah.a.f(6060198854656L, strArr2);
            } else {
                String string3 = studio.scillarium.ottnavigator.b.a.a().getString(iIntValue);
                ah.a.f(6064493821952L, strArr2);
                strF = string3;
            }
            str = strF;
        } else {
            str = null;
        }
        sh.h.d(hVar3, string2, str, null, false, false, null, 2301, null, null, null, null, false, null, null, false, new w4(7, strD, r0Var), 65468);
        if (aVar2.b()) {
            i10 = 7;
        } else {
            i10 = 7;
            String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.disable_expire_data);
            ah.a.f(6133213298688L, strArr2);
            r0Var.a(hVar3, string4, ah.a.f(6197637808128L, strArr2), false);
        }
        if (aVar2.b()) {
            hVar = hVar3;
            r10 = 1;
            r11 = r0Var;
        } else {
            og.v vVar3 = aVar2.f29896l;
            if (vVar3 == null) {
                vVar3 = null;
            }
            if (vVar3.a()) {
                hVar = hVar3;
                r10 = 1;
                r11 = r0Var;
            } else {
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data);
                ah.a.f(6223407611904L, strArr2);
                String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_provider);
                ah.a.f(6292127088640L, strArr2);
                String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_all_channels);
                ah.a.f(6360846565376L, strArr2);
                String str4 = string5 + " (" + string6 + " - " + string7 + ")";
                String strF2 = ah.a.f(6425271074816L, strArr2);
                String strF3 = ah.a.f(6451040878592L, strArr2);
                String string8 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                ah.a.f(6459630813184L, strArr2);
                Map mapSingletonMap = Collections.singletonMap(strF3, string8);
                List listAsList = Arrays.asList(num2, num, 30, 45, 60, 90);
                ArrayList arrayList = new ArrayList(dc.m.O(listAsList));
                Iterator it = listAsList.iterator();
                while (it.hasNext()) {
                    int iIntValue2 = ((Number) it.next()).intValue();
                    String strValueOf = String.valueOf(iIntValue2);
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    String string9 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.minutes);
                    ah.a.f(6528350289920L, strArr2);
                    androidx.appcompat.view.menu.r.i(strValueOf, androidx.appcompat.widget.z.e(iIntValue2, " ", string9), arrayList);
                    num = num;
                    num2 = num2;
                }
                Integer num3 = num;
                Map mapK = dc.b0.k(mapSingletonMap, arrayList);
                Integer numValueOf = Integer.valueOf(i10);
                Integer[] numArr = new Integer[14];
                numArr[0] = 2;
                numArr[1] = 3;
                numArr[2] = 4;
                numArr[3] = 5;
                numArr[4] = 6;
                numArr[5] = numValueOf;
                numArr[6] = 8;
                numArr[i10] = 9;
                numArr[8] = num2;
                numArr[9] = 12;
                numArr[10] = 14;
                numArr[11] = 16;
                numArr[12] = 18;
                numArr[13] = num3;
                List listAsList2 = Arrays.asList(numArr);
                ArrayList arrayList2 = new ArrayList(dc.m.O(listAsList2));
                Iterator it2 = listAsList2.iterator();
                while (it2.hasNext()) {
                    int iIntValue3 = ((Number) it2.next()).intValue();
                    String strValueOf2 = String.valueOf(iIntValue3 * 60);
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    String string10 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.hours);
                    ah.a.f(6597069766656L, strArr2);
                    androidx.appcompat.view.menu.r.i(strValueOf2, androidx.appcompat.widget.z.e(iIntValue3, " ", string10), arrayList2);
                    str4 = str4;
                    hVar3 = hVar3;
                }
                String str5 = str4;
                Map mapK2 = dc.b0.k(mapK, arrayList2);
                r0 r0Var2 = this;
                hVar = hVar3;
                r10 = 1;
                b(r0Var2, hVar, str5, strF2, mapK2, null, 1306, 32);
                r11 = r0Var2;
            }
        }
        og.m mVar = aVar2.j;
        ?? r13 = mVar;
        if (mVar == null) {
            r13 = 0;
        }
        r13.z(hVar, r11, ah.a.f(6661494276096L, strArr2));
        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
        String string11 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_restrict_access);
        ah.a.f(6700148981760L, strArr2);
        hVar.i(string11);
        CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
        if (b3.f661c && b3.a()) {
            String string12 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_man_allow_access);
            ah.a.f(6768868458496L, strArr2);
            String strF4 = ah.a.f(6833292967936L, strArr2);
            String strF5 = ah.a.f(6850472837120L, strArr2);
            String string13 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.user_profiles);
            ah.a.f(6859062771712L, strArr2);
            Map mapSingletonMap2 = Collections.singletonMap(strF5, string13.concat(" *"));
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList2 = b3.f659a;
            ArrayList arrayList3 = new ArrayList(dc.m.O(copyOnWriteArrayList2));
            for (dg.a aVar3 : copyOnWriteArrayList2) {
                androidx.appcompat.view.menu.r.i(String.valueOf(aVar3.f21823a), aVar3.f21824b, arrayList3);
            }
            b(r11, hVar, string12, strF4, dc.b0.k(mapSingletonMap2, arrayList3), new gg.a(83), null, 64);
        }
        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
        String string14 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.can_not_be_edited);
        ah.a.f(6927782248448L, strArr2);
        sh.h.d(hVar, string14, null, null, false, false, null, null, null, null, null, Boolean.FALSE, false, null, null, false, new vg.d1(r10, r11), 64510);
        String string15 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.enabled_modules);
        ah.a.f(6996501725184L, strArr2);
        hVar.i(string15);
        og.m mVar2 = aVar2.j;
        ?? r14 = mVar2;
        if (mVar2 == null) {
            r14 = 0;
        }
        r14.z(hVar, r11, ah.a.f(7060926234624L, strArr2));
        og.v vVar4 = aVar2.f29896l;
        if (vVar4 == null) {
            vVar4 = null;
        }
        if (vVar4.a()) {
            hVar2 = hVar;
            strArr = strArr2;
            aVar = aVar2;
            zVar = zVar2;
            r12 = 1;
        } else {
            String string16 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
            ah.a.f(7099580940288L, strArr2);
            r11.a(hVar, string16, ah.a.f(7164005449728L, strArr2), r10);
            if (kotlin.jvm.internal.l.a(zVar2.d(ah.a.f(7189775253504L, strArr2)), ah.a.f(7215545057280L, strArr2))) {
                hVar2 = hVar;
                strArr = strArr2;
                aVar = aVar2;
                zVar = zVar2;
                z10 = true;
            } else {
                String string17 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.remove_some_provider_categories);
                ah.a.f(7228429959168L, strArr2);
                String string18 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
                ah.a.f(7297149435904L, strArr2);
                sh.h hVar4 = hVar;
                aVar = aVar2;
                zVar = zVar2;
                strArr = strArr2;
                z10 = true;
                sh.h.d(hVar4, v8.d(string17, " (", string18, ")"), zVar2.d(ah.a.f(7361573945344L, strArr2)), null, false, true, null, 1876, null, null, null, null, false, null, null, false, new r2((Object) r11, 19), 65452);
                String string19 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.rename_provider_categories);
                ah.a.f(7391638716416L, strArr);
                String string20 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
                ah.a.f(7460358193152L, strArr);
                sh.h.d(hVar4, v8.d(string19, " (", string20, ")"), null, null, false, true, null, 3307, null, null, null, null, false, null, null, false, new p0(true ? 1 : 0, r11), 65454);
                hVar2 = hVar4;
            }
            r12 = z10;
            if (!aVar.b()) {
                String string21 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_media_library);
                ah.a.f(7529077669888L, strArr);
                r11.a(hVar2, string21, ah.a.f(7593502179328L, strArr), z10);
                r12 = z10;
            }
        }
        String string22 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_archive);
        xa.k.a(7623566950400L);
        hVar2.i(string22);
        og.a0.a aVar4 = aVar;
        og.m mVar3 = aVar4.j;
        ?? r15 = mVar3;
        if (mVar3 == null) {
            r15 = 0;
        }
        r15.z(hVar2, r11, ah.a.f(7687991459840L, strArr));
        String str6 = aVar4.f29888c;
        og.a0 a0Var = og.a0.f29882a;
        if (kotlin.jvm.internal.l.a(str6, lg.a.a(26)) || aVar4.b()) {
            sh.h hVar5 = hVar2;
            sh.h.d(hVar5, ah.a.f(7722351198208L, strArr), zVar.d(ah.a.f(7778185773056L, strArr)), null, false, false, new gg.a(66), null, null, null, null, null, false, null, null, false, new v2(r11, 13), 65500);
            hVar2 = hVar5;
            sh.h.d(hVar2, ah.a.f(7795365642240L, strArr), zVar.d(ah.a.f(7851200217088L, strArr)), null, false, false, null, 1876, null, null, null, null, false, null, null, false, new q0(r12, r11), 65468);
        }
        String string23 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_network);
        xa.k.a(7872675053568L);
        hVar2.i(string23);
        og.m mVar4 = aVar4.j;
        ?? r16 = mVar4;
        if (mVar4 == null) {
            r16 = 0;
        }
        r16.z(hVar2, r11, ah.a.f(7937099563008L, strArr));
        String[] strArr3 = strArr;
        sh.h hVar6 = hVar2;
        ag.z<String, String> zVar3 = zVar;
        int i11 = 9;
        g(r11, hVar6, ah.a.f(7971459301376L, strArr), ah.a.f(8065948581888L, strArr), null, 2215, 24);
        r0 r0Var3 = this;
        g(r0Var3, hVar6, ah.a.f(8078833483776L, strArr3), ah.a.f(8190502633472L, strArr3), null, 2215, 24);
        g(r0Var3, hVar6, ah.a.f(8216272437248L, strArr3), ah.a.f(8272107012096L, strArr3), null, 16, 24);
        String strD2 = zVar3.d(ah.a.f(8289286881280L, strArr3));
        if (strD2 == null) {
            og.m mVar5 = aVar4.j;
            if (mVar5 == null) {
                mVar5 = null;
            }
            strD2 = String.valueOf(mVar5.w());
        }
        String string24 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.max_connections);
        xa.k.a(8310761717760L);
        sh.h.d(hVar6, string24, strD2, null, false, false, new gg.a(60), null, null, null, null, null, false, null, null, false, new ig.a(i11, strD2, r0Var3), 65500);
        String strF6 = ah.a.f(8375186227200L, strArr3);
        cc.n nVar = ag.k.f605a;
        Map mapJ = ag.k.j(zVar3.d(ah.a.f(8473970475008L, strArr3)));
        ArrayList arrayList4 = new ArrayList(mapJ.size());
        for (Map.Entry entry : mapJ.entrySet()) {
            arrayList4.add(entry.getKey() + ContainerUtils.KEY_VALUE_DELIMITER + entry.getValue());
        }
        sh.h.d(hVar6, strF6, ag.h0.E(dc.s.h0(arrayList4, ah.a.f(8495445311488L, strArr3), null, null, null, 62)), null, false, false, null, 1393, null, null, null, null, false, null, null, false, new vg.d1(2, r0Var3), 65468);
        if (g3.f26743r4.l(r12)) {
            r0Var3.a(hVar6, ah.a.f(8504035246080L, strArr3), ah.a.f(8598524526592L, strArr3), false);
        }
        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
        String string25 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_section_lists);
        xa.k.a(8628589297664L);
        hVar6.i(string25);
        og.m mVar6 = aVar4.j;
        if (mVar6 == null) {
            mVar6 = null;
        }
        mVar6.z(hVar6, r0Var3, ah.a.f(8693013807104L, strArr3));
        og.v vVar5 = aVar4.f29896l;
        if (vVar5 == null) {
            vVar5 = null;
        }
        if (!vVar5.a()) {
            String string26 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_no_categories);
            xa.k.a(8723078578176L);
            r0Var3.a(hVar6, string26, ah.a.f(8787503087616L, strArr3), false);
            String string27 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.replace_provider_order_abc);
            xa.k.a(8817567858688L);
            r0Var3.a(hVar6, string27, ah.a.f(8881992368128L, strArr3), false);
        }
        String string28 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.settings_epg);
        xa.k.a(8903467204608L);
        hVar6.i(string28);
        og.m mVar7 = aVar4.j;
        if (mVar7 == null) {
            mVar7 = null;
        }
        mVar7.z(hVar6, r0Var3, ah.a.f(8967891714048L, strArr3));
        og.v vVar6 = aVar4.f29896l;
        if (vVar6 == null) {
            vVar6 = null;
        }
        if (!vVar6.a()) {
            String strD3 = zVar3.d(ah.a.f(8985071583232L, strArr3));
            Integer numN = strD3 != null ? xc.k.n(10, strD3) : null;
            ag.a0 a0Var2 = (numN == null || numN.intValue() == 0) ? null : new uc.f(-12, 12, r12).a(numN.intValue()) ? new ag.a0(ag.h0.s(numN)) : new ag.a0((long) (numN.doubleValue() * 1000));
            if (a0Var2 == null) {
                strA = null;
            } else {
                ag.x<SimpleDateFormat> xVar = n.f35940a;
                strA = n.a(a0Var2.f565a);
            }
            String string29 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_time_shift_from_utc);
            xa.k.a(9006546419712L);
            sh.h.d(hVar6, string29, strA, null, false, false, new gg.a(66), null, null, null, null, null, false, null, null, false, new jg.q0(8, r0Var3, a0Var2), 65500);
            String string30 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.disable_provider_epg);
            xa.k.a(9075265896448L);
            r0Var3.a(hVar6, string30, ah.a.f(9139690405888L, strArr3), false);
            String string31 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg);
            xa.k.a(9165460209664L);
            g(r0Var3, hVar6, string31.concat(" 1"), ah.a.f(9229884719104L, strArr3), new gg.a(3), null, 40);
            String string32 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg);
            xa.k.a(9251359555584L);
            g(this, hVar6, string32.concat(" 2"), ah.a.f(9315784065024L, strArr3), new gg.a(4), null, 32);
            String string33 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg);
            xa.k.a(9341553868800L);
            g(this, hVar6, string33.concat(" 3"), ah.a.f(9405978378240L, strArr3), new gg.a(5), null, 32);
            String string34 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg);
            xa.k.a(9431748182016L);
            g(this, hVar6, string34.concat(" 4"), ah.a.f(9496172691456L, strArr3), new gg.a(6), null, 32);
            String string35 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attr_epg);
            xa.k.a(9521942495232L);
            r0Var3 = this;
            g(r0Var3, hVar6, string35.concat(" 5"), ah.a.f(9586367004672L, strArr3), new gg.a(7), null, 32);
        }
        hVar6.g(r0Var3.f35981a);
    }

    public final void f(List<String> list) {
        Map linkedHashMap;
        ag.z<String, String> zVar = this.f35982b.f29897m;
        String[] strArr = xa.k.f36809a;
        String strD = zVar.d(ah.a.f(9607841841152L, strArr));
        if (strD != null) {
            List<String> listW = xc.n.W(strD, new char[]{','}, 6);
            int iC = dc.a0.c(dc.m.O(listW));
            if (iC < 16) {
                iC = 16;
            }
            linkedHashMap = new LinkedHashMap(iC);
            for (String str : listW) {
                linkedHashMap.put(xc.n.h0(str, '='), xc.n.c0('=', str, str));
            }
        } else {
            linkedHashMap = dc.v.f21756a;
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap(linkedHashMap);
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.rename_provider_categories);
        ah.a.f(9637906612224L, strArr);
        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.menu_live);
        ah.a.f(9706626088960L, strArr);
        sh.h hVar = new sh.h(v8.d(string, " (", string2, ")"), new ah.a1(this, 13), 4);
        for (String str2 : list) {
            LinkedHashMap linkedHashMap3 = linkedHashMap2;
            sh.h hVar2 = hVar;
            sh.h.d(hVar2, str2, (CharSequence) linkedHashMap2.get(str2), null, false, false, null, null, null, null, null, null, false, null, null, false, new jh.q(str2, this, list, linkedHashMap3, 1), 65532);
            linkedHashMap2 = linkedHashMap3;
            hVar = hVar2;
        }
        hVar.g(this.f35981a);
    }
}
