package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import android.view.MenuItem;
import android.view.SubMenu;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.opendevice.open.IOaidManager;
import ha.y;

/* JADX INFO: loaded from: classes.dex */
public abstract class c implements IOaidManager {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1547a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f1548b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f1549c;

    /* JADX WARN: Code duplicated, block: B:22:0x00a3 A[Catch: all -> 0x009b, TryCatch #1 {all -> 0x009b, blocks: (B:7:0x0045, B:9:0x004b, B:11:0x0055, B:13:0x0071, B:17:0x008a, B:20:0x009d, B:22:0x00a3, B:24:0x00ba, B:14:0x0076), top: B:31:0x0045, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x00ba A[Catch: all -> 0x009b, TRY_LEAVE, TryCatch #1 {all -> 0x009b, blocks: (B:7:0x0045, B:9:0x004b, B:11:0x0055, B:13:0x0071, B:17:0x008a, B:20:0x009d, B:22:0x00a3, B:24:0x00ba, B:14:0x0076), top: B:31:0x0045, inners: #0 }] */
    public c(Context context, int i10) {
        boolean z10;
        switch (i10) {
            case 1:
                this.f1549c = new Object();
                Context applicationContext = context.getApplicationContext();
                this.f1547a = applicationContext;
                y yVar = new y();
                Context applicationContext2 = applicationContext.getApplicationContext();
                yVar.f23933b = applicationContext2;
                Context contextF = ah.f(applicationContext2);
                yVar.f23932a = contextF;
                SharedPreferences sharedPreferences = contextF.getSharedPreferences("pps_opendevice", 4);
                try {
                    if (ah.a() && TextUtils.isEmpty(sharedPreferences.getString("oaid", ""))) {
                        lw.a("PpsOpenDevicePreference", "read from DE region");
                        SharedPreferences sharedPreferences2 = contextF.getSharedPreferences("opendevice", 4);
                        String string = sharedPreferences2.getString("oaid", "");
                        boolean z11 = sharedPreferences2.getBoolean("oaid_track_limit", false);
                        boolean z12 = sharedPreferences2.getBoolean("oaid_disable_collection", false);
                        if (!TextUtils.isEmpty(string)) {
                            z10 = z12;
                            if (!TextUtils.isEmpty(string)) {
                                lw.a("PpsOpenDevicePreference", "previous oaid exists, write to current sp");
                                SharedPreferences.Editor editorEdit = sharedPreferences.edit();
                                editorEdit.putString("oaid", string);
                                editorEdit.putBoolean("oaid_track_limit", z11);
                                editorEdit.putBoolean("oaid_disable_collection", z10);
                                editorEdit.apply();
                                if (sharedPreferences2 != null) {
                                    SharedPreferences.Editor editorEdit2 = sharedPreferences2.edit();
                                    editorEdit2.remove("oaid");
                                    editorEdit2.remove("oaid_track_limit");
                                    editorEdit2.remove("oaid_disable_collection");
                                    editorEdit2.apply();
                                }
                            }
                        } else {
                            lw.a("PpsOpenDevicePreference", "read from CE region");
                            try {
                                sharedPreferences2 = applicationContext.getSharedPreferences("opendevice", 4);
                                string = sharedPreferences2.getString("oaid", "");
                                z11 = sharedPreferences2.getBoolean("oaid_track_limit", false);
                                z12 = sharedPreferences2.getBoolean("oaid_disable_collection", false);
                            } catch (Throwable th2) {
                                lw.c("PpsOpenDevicePreference", "fail to access sp in CE region ".concat(th2.getClass().getSimpleName()));
                                sharedPreferences2 = null;
                            }
                            z10 = z12;
                            if (!TextUtils.isEmpty(string)) {
                                lw.a("PpsOpenDevicePreference", "previous oaid exists, write to current sp");
                                SharedPreferences.Editor editorEdit3 = sharedPreferences.edit();
                                editorEdit3.putString("oaid", string);
                                editorEdit3.putBoolean("oaid_track_limit", z11);
                                editorEdit3.putBoolean("oaid_disable_collection", z10);
                                editorEdit3.apply();
                                if (sharedPreferences2 != null) {
                                    SharedPreferences.Editor editorEdit4 = sharedPreferences2.edit();
                                    editorEdit4.remove("oaid");
                                    editorEdit4.remove("oaid_track_limit");
                                    editorEdit4.remove("oaid_disable_collection");
                                    editorEdit4.apply();
                                }
                            }
                        }
                    }
                } catch (Throwable th3) {
                    androidx.appcompat.widget.q.e("migrateOldSp ", "PpsOpenDevicePreference", th3);
                }
                this.f1548b = yVar;
                break;
            default:
                this.f1547a = context;
                break;
        }
    }

    public MenuItem c(MenuItem menuItem) {
        if (!(menuItem instanceof n0.b)) {
            return menuItem;
        }
        n0.b bVar = (n0.b) menuItem;
        if (((v.g) this.f1548b) == null) {
            this.f1548b = new v.g();
        }
        MenuItem menuItem2 = (MenuItem) ((v.g) this.f1548b).get(bVar);
        if (menuItem2 != null) {
            return menuItem2;
        }
        MenuItemWrapperICS menuItemWrapperICS = new MenuItemWrapperICS(this.f1547a, bVar);
        ((v.g) this.f1548b).put(bVar, menuItemWrapperICS);
        return menuItemWrapperICS;
    }

    public SubMenu d(SubMenu subMenu) {
        if (!(subMenu instanceof n0.c)) {
            return subMenu;
        }
        n0.c cVar = (n0.c) subMenu;
        if (((v.g) this.f1549c) == null) {
            this.f1549c = new v.g();
        }
        SubMenu subMenu2 = (SubMenu) ((v.g) this.f1549c).get(cVar);
        if (subMenu2 != null) {
            return subMenu2;
        }
        t tVar = new t(this.f1547a, cVar);
        ((v.g) this.f1549c).put(cVar, tVar);
        return tVar;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public void disableOaidCollection(boolean z10) {
        synchronized (this.f1549c) {
            ((y) this.f1548b).d().edit().putBoolean("oaid_disable_collection", z10).apply();
        }
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public boolean isDisableOaidCollection() {
        boolean z10;
        synchronized (this.f1549c) {
            z10 = ((y) this.f1548b).d().getBoolean("oaid_disable_collection", false);
        }
        return z10;
    }

    @Override // com.huawei.opendevice.open.IOaidManager
    public void setResetOaid(boolean z10) {
        synchronized (this.f1549c) {
            ((y) this.f1548b).d().edit().putBoolean("oaid_key_reset_oaid", z10).apply();
        }
    }
}
