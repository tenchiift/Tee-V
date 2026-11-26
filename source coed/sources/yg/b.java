package yg;

import ag.g0;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.os.Build;
import cc.n;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes4.dex */
public abstract class b extends BroadcastReceiver {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final WeakHashMap<Context, List<b>> f37208b = new WeakHashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String[] f37209a;

    public b(String... strArr) {
        this.f37209a = strArr;
    }

    public boolean a() {
        return true;
    }

    public final void b(Context context) {
        if (context == null) {
            return;
        }
        c(context);
        if (a()) {
            try {
                IntentFilter intentFilter = new IntentFilter();
                for (String str : this.f37209a) {
                    intentFilter.addAction(str);
                }
                if (Build.VERSION.SDK_INT >= 33) {
                    context.registerReceiver(this, intentFilter, 4);
                } else {
                    context.registerReceiver(this, intentFilter);
                }
                WeakHashMap<Context, List<b>> weakHashMap = f37208b;
                List<b> arrayList = weakHashMap.get(context);
                if (arrayList == null) {
                    arrayList = new ArrayList<>();
                    weakHashMap.put(context, arrayList);
                }
                arrayList.add(this);
            } catch (IllegalStateException e10) {
                g0.b(e10, null);
            }
        }
    }

    public final void c(Context context) {
        List<b> list;
        if (context == null || (list = f37208b.get(context)) == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (((b) obj).getClass().equals(getClass())) {
                arrayList.add(obj);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            b bVar = (b) obj2;
            n nVar = g0.f588c;
            try {
                context.unregisterReceiver(bVar);
            } catch (Exception e10) {
                n nVar2 = g0.f588c;
                g0.b(e10, null);
            }
        }
        list.removeAll(arrayList);
    }
}
