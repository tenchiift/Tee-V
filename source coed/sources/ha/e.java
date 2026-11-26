package ha;

import android.content.ContentValues;
import android.net.Uri;
import android.widget.CompoundButton;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.constant.cy;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.opendevice.open.OAIDMoreSettingActivity;

/* JADX INFO: loaded from: classes3.dex */
public final class e implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ OAIDMoreSettingActivity f23882a;

    public e(OAIDMoreSettingActivity oAIDMoreSettingActivity) {
        this.f23882a = oAIDMoreSettingActivity;
    }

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
    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z10) {
        String str;
        lw.b("OAIDMoreSettingActivity", "onCheckedChanged: " + z10);
        int i10 = q.f23912a;
        OAIDMoreSettingActivity oAIDMoreSettingActivity = this.f23882a;
        if (oAIDMoreSettingActivity != null) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("disable_collection", Boolean.valueOf(z10));
            Uri uriF = dh.f(oAIDMoreSettingActivity, cy.j);
            if (ay.a(oAIDMoreSettingActivity, uriF)) {
                oAIDMoreSettingActivity.getContentResolver().update(uriF, contentValues, null, null);
            } else {
                str = "provider uri invalid.";
            }
            int i11 = OAIDMoreSettingActivity.f20858k0;
            oAIDMoreSettingActivity.S(oAIDMoreSettingActivity, am.T, z10);
        }
        str = "disableOaidCollection context is null";
        lw.c("OaidAccessUtil", str);
        int i12 = OAIDMoreSettingActivity.f20858k0;
        oAIDMoreSettingActivity.S(oAIDMoreSettingActivity, am.T, z10);
    }
}
