package studio.scillarium.ottnavigator;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import j1.p;
import java.lang.ref.WeakReference;
import og.a0;
import og.v;
import oh.h3;
import oh.s2;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;
import vh.f1;
import vh.m1;
import vh.z;
import xa.k;

/* JADX INFO: loaded from: classes4.dex */
public final class EditProviderActivity extends BaseTopLevelActivity {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static WeakReference<h3> f33392m;

    public static final class a {
        public static void a(Activity activity, v vVar, a0.a aVar, h3 h3Var) {
            if (studio.scillarium.ottnavigator.a.f33453f || vVar == null) {
                return;
            }
            if (aVar != null && !aVar.a()) {
                boolean z10 = m1.f35931a;
                b bVar = b.f33462g;
                a3.c.e(R.string.can_not_be_edited, activity, null);
                return;
            }
            EditProviderActivity.f33392m = null;
            if (h3Var != null) {
                EditProviderActivity.f33392m = new WeakReference<>(h3Var);
            }
            Intent intent = new Intent(activity, (Class<?>) EditProviderActivity.class);
            Bundle bundle = new Bundle();
            bundle.putString("prov_tpl", vVar.f30092a);
            if (aVar != null) {
                bundle.putString("prov_id", String.valueOf(aVar.f29886a));
            }
            intent.putExtras(bundle);
            activity.startActivity(intent);
        }
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    public final void attachBaseContext(Context context) {
        super.attachBaseContext(z.a(context, z.b(context), false));
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity
    public final String k() {
        return (String) f1.f35867x.getValue();
    }

    @Override // studio.scillarium.ottnavigator.ui.BaseTopLevelActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (studio.scillarium.ottnavigator.a.f33453f) {
            return;
        }
        Bundle extras = getIntent().getExtras();
        s2 s2Var = new s2();
        String string = extras != null ? extras.getString("prov_tpl") : null;
        String string2 = extras != null ? extras.getString("prov_id") : null;
        Bundle bundle2 = new Bundle();
        String[] strArr = k.f36809a;
        if (string != null) {
            bundle2.putString(ah.a.f(119786637885440L, strArr), string);
        }
        if (string2 != null) {
            bundle2.putString(ah.a.f(119825292591104L, strArr), string2);
        }
        s2Var.O(bundle2);
        p pVarG = g();
        pVarG.getClass();
        androidx.fragment.app.a aVar = new androidx.fragment.app.a(pVarG);
        aVar.d(android.R.id.content, s2Var);
        aVar.f(true);
    }
}
