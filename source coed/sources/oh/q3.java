package oh;

import android.app.Activity;
import android.view.View;
import android.widget.EditText;
import androidx.fragment.app.FragmentActivity;
import com.huawei.openalliance.ad.ppskit.constant.et;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import sh.n4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class q3 implements View.OnClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30574a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f30575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f30576c;

    public /* synthetic */ q3(int i10, Object obj, Object obj2) {
        this.f30574a = i10;
        this.f30575b = obj;
        this.f30576c = obj2;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i10 = this.f30574a;
        Object obj = this.f30576c;
        Object obj2 = this.f30575b;
        switch (i10) {
            case 0:
                c1.b((ng.e) obj2, ((p3) obj).f30528a, null, null, null, 28);
                break;
            case 1:
                sh.q1.c cVar = sh.q1.j;
                sh.q1.a.b((Activity) obj2, ((sh.n) obj).f33039f);
                break;
            case 2:
                sh.a3 a3Var = (sh.a3) obj2;
                pc.l lVar = (pc.l) obj;
                EditText editText = a3Var.f32693l;
                if (editText == null) {
                    editText = null;
                }
                String string = editText.getText().toString();
                if (xc.n.y(string, "/", false)) {
                    String strI0 = xc.n.i0(xc.n.y(string, "://", false) ? string : androidx.appcompat.widget.y.e(et.f14872b, string), "://");
                    String strD0 = xc.n.d0(string, "://");
                    if (xc.n.y(strD0, "pastebin.com/", false) && !xc.n.y(strD0, "/raw", false)) {
                        string = xc.l.t(string, "pastebin.com/", "pastebin.com/raw/", false);
                    } else if (xc.n.y(strD0, "dropbox.com/", false)) {
                        string = xc.l.t(xc.l.t(string, "?dl=0", "?dl=1", false), "&dl=0", "&dl=1", false);
                    } else if (xc.l.w(strD0, "drive.google.com/file/d/", false) && xc.l.q(string, "/view?usp=sharing", false)) {
                        string = a9.b.c(strI0, "://drive.google.com/uc?export=download&id=", xc.n.i0(xc.n.d0(string, "drive.google.com/file/d/"), "/view?usp=sharing"));
                    } else if (xc.l.w(strD0, "yadi.sk/i/", false)) {
                        string = "http://getfile.dokpub.com/yandex/get/".concat(strD0);
                    }
                }
                if (!xc.n.J(string) && a3Var.f32695n) {
                    cg.l lVar2 = cg.l.f5873i;
                    List listSingletonList = Collections.singletonList(string);
                    List<String> list = a3Var.f32692k;
                    ArrayList arrayList = new ArrayList();
                    for (Object obj3 : list) {
                        if (!kotlin.jvm.internal.l.a((String) obj3, string)) {
                            arrayList.add(obj3);
                        }
                    }
                    lVar2.a(new cg.w((fg.c) null, Collections.singletonMap("list", dc.s.h0(dc.s.s0(dc.s.l0(arrayList, listSingletonList), 20), "^", null, null, null, 62)), (cg.r) null, 11));
                }
                lVar.invoke(string);
                a3Var.d();
                break;
            default:
                new n4(((sh.i4) obj2).f32905e).m((FragmentActivity) obj);
                break;
        }
    }
}
