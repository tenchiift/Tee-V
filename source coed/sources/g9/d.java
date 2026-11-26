package g9;

import android.view.MenuItem;
import android.view.SubMenu;
import androidx.appcompat.view.menu.h;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23381a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f23382b;

    public d(h hVar) {
        this.f23381a = 0;
        this.f23382b = 0;
        ArrayList arrayList = new ArrayList();
        arrayList.clear();
        this.f23381a = 0;
        this.f23382b = 0;
        for (int i10 = 0; i10 < hVar.f1603f.size(); i10++) {
            MenuItem item = hVar.getItem(i10);
            if (item.hasSubMenu()) {
                if (!arrayList.isEmpty() && !(a9.b.b(1, arrayList) instanceof a) && item.isVisible()) {
                    arrayList.add(new a());
                }
                arrayList.add(item);
                SubMenu subMenu = item.getSubMenu();
                for (int i11 = 0; i11 < subMenu.size(); i11++) {
                    MenuItem item2 = subMenu.getItem(i11);
                    if (!item.isVisible()) {
                        item2.setVisible(false);
                    }
                    arrayList.add(item2);
                    if (item2.isVisible()) {
                        this.f23381a++;
                    }
                }
                arrayList.add(new a());
            } else {
                arrayList.add(item);
                if (item.isVisible()) {
                    this.f23381a++;
                    this.f23382b++;
                }
            }
        }
        if (arrayList.isEmpty() || !(a9.b.b(1, arrayList) instanceof a)) {
            return;
        }
        arrayList.remove(arrayList.size() - 1);
    }
}
