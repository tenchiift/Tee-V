package androidx.room;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteCallbackList;
import android.os.RemoteException;
import android.util.Log;
import java.util.HashMap;
import v1.d;
import v1.e;

/* JADX INFO: loaded from: classes.dex */
public class MultiInstanceInvalidationService extends Service {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4075a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap<Integer, String> f4076b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a f4077c = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f4078d = new b();

    public class a extends RemoteCallbackList<d> {
        public a() {
        }

        @Override // android.os.RemoteCallbackList
        public final void onCallbackDied(IInterface iInterface, Object obj) {
            HashMap<Integer, String> map = MultiInstanceInvalidationService.this.f4076b;
            Integer num = (Integer) obj;
            num.intValue();
            map.remove(num);
        }
    }

    public class b extends e {
        public b() {
            attachInterface(this, "androidx.room.IMultiInstanceInvalidationService");
        }

        public final void U0(int i10, String[] strArr) {
            synchronized (MultiInstanceInvalidationService.this.f4077c) {
                try {
                    String str = MultiInstanceInvalidationService.this.f4076b.get(Integer.valueOf(i10));
                    if (str == null) {
                        Log.w("ROOM", "Remote invalidation client ID not registered");
                        return;
                    }
                    int iBeginBroadcast = MultiInstanceInvalidationService.this.f4077c.beginBroadcast();
                    for (int i11 = 0; i11 < iBeginBroadcast; i11++) {
                        try {
                            Integer num = (Integer) MultiInstanceInvalidationService.this.f4077c.getBroadcastCookie(i11);
                            int iIntValue = num.intValue();
                            String str2 = MultiInstanceInvalidationService.this.f4076b.get(num);
                            if (i10 != iIntValue && str.equals(str2)) {
                                try {
                                    MultiInstanceInvalidationService.this.f4077c.getBroadcastItem(i11).f(strArr);
                                } catch (RemoteException e10) {
                                    Log.w("ROOM", "Error invoking a remote callback", e10);
                                }
                            }
                        } catch (Throwable th2) {
                            MultiInstanceInvalidationService.this.f4077c.finishBroadcast();
                            throw th2;
                        }
                    }
                    MultiInstanceInvalidationService.this.f4077c.finishBroadcast();
                } catch (Throwable th3) {
                    throw th3;
                }
            }
        }

        public final int e1(d dVar, String str) {
            if (str == null) {
                return 0;
            }
            synchronized (MultiInstanceInvalidationService.this.f4077c) {
                try {
                    MultiInstanceInvalidationService multiInstanceInvalidationService = MultiInstanceInvalidationService.this;
                    int i10 = multiInstanceInvalidationService.f4075a + 1;
                    multiInstanceInvalidationService.f4075a = i10;
                    if (multiInstanceInvalidationService.f4077c.register(dVar, Integer.valueOf(i10))) {
                        MultiInstanceInvalidationService.this.f4076b.put(Integer.valueOf(i10), str);
                        return i10;
                    }
                    MultiInstanceInvalidationService.this.f4075a--;
                    return 0;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    @Override // android.app.Service
    public final IBinder onBind(Intent intent) {
        return this.f4078d;
    }
}
