package h0;

import android.app.AppOpsManager;
import android.app.Notification;
import android.app.NotificationManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.ApplicationInfo;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.DeadObjectException;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Message;
import android.os.RemoteException;
import android.provider.Settings;
import android.util.Log;
import j$.util.Objects;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static String f23655d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static d f23658g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23659a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final NotificationManager f23660b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f23654c = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static HashSet f23656e = new HashSet();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Object f23657f = new Object();

    public static class a {
        public static boolean a(NotificationManager notificationManager) {
            return notificationManager.areNotificationsEnabled();
        }
    }

    public static class b implements e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f23661a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f23662b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Notification f23663c;

        public b(String str, int i10, Notification notification) {
            this.f23661a = str;
            this.f23662b = i10;
            this.f23663c = notification;
        }

        @Override // h0.q.e
        public final void a(d.a aVar) throws RemoteException {
            aVar.f1(this.f23661a, this.f23662b, this.f23663c);
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("NotifyTask[packageName:");
            sb2.append(this.f23661a);
            sb2.append(", id:");
            return a0.g.c(sb2, this.f23662b, ", tag:null]");
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ComponentName f23664a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final IBinder f23665b;

        public c(ComponentName componentName, IBinder iBinder) {
            this.f23664a = componentName;
            this.f23665b = iBinder;
        }
    }

    public static class d implements Handler.Callback, ServiceConnection {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f23666a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Handler f23667b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final HashMap f23668c = new HashMap();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public HashSet f23669d = new HashSet();

        public static class a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final ComponentName f23670a;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public d.a f23672c;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f23671b = false;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final ArrayDeque<e> f23673d = new ArrayDeque<>();

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public int f23674e = 0;

            public a(ComponentName componentName) {
                this.f23670a = componentName;
            }
        }

        public d(Context context) {
            this.f23666a = context;
            HandlerThread handlerThread = new HandlerThread("NotificationManagerCompat");
            handlerThread.start();
            this.f23667b = new Handler(handlerThread.getLooper(), this);
        }

        public final void a(a aVar) {
            boolean z10;
            ArrayDeque<e> arrayDeque = aVar.f23673d;
            ComponentName componentName = aVar.f23670a;
            if (Log.isLoggable("NotifManCompat", 3)) {
                Objects.toString(componentName);
                arrayDeque.size();
            }
            if (arrayDeque.isEmpty()) {
                return;
            }
            if (aVar.f23671b) {
                z10 = true;
            } else {
                Intent component = new Intent("android.support.BIND_NOTIFICATION_SIDE_CHANNEL").setComponent(componentName);
                Context context = this.f23666a;
                boolean zBindService = context.bindService(component, this, 33);
                aVar.f23671b = zBindService;
                if (zBindService) {
                    aVar.f23674e = 0;
                } else {
                    Log.w("NotifManCompat", "Unable to bind to listener " + componentName);
                    context.unbindService(this);
                }
                z10 = aVar.f23671b;
            }
            if (!z10 || aVar.f23672c == null) {
                b(aVar);
                return;
            }
            while (true) {
                e eVarPeek = arrayDeque.peek();
                if (eVarPeek == null) {
                    break;
                }
                try {
                    if (Log.isLoggable("NotifManCompat", 3)) {
                        eVarPeek.toString();
                    }
                    eVarPeek.a(aVar.f23672c);
                    arrayDeque.remove();
                } catch (DeadObjectException unused) {
                    if (Log.isLoggable("NotifManCompat", 3)) {
                        Objects.toString(componentName);
                    }
                } catch (RemoteException e10) {
                    Log.w("NotifManCompat", "RemoteException communicating with " + componentName, e10);
                }
            }
            if (arrayDeque.isEmpty()) {
                return;
            }
            b(aVar);
        }

        public final void b(a aVar) {
            ComponentName componentName = aVar.f23670a;
            ArrayDeque<e> arrayDeque = aVar.f23673d;
            Handler handler = this.f23667b;
            if (handler.hasMessages(3, componentName)) {
                return;
            }
            int i10 = aVar.f23674e;
            int i11 = i10 + 1;
            aVar.f23674e = i11;
            if (i11 <= 6) {
                Log.isLoggable("NotifManCompat", 3);
                handler.sendMessageDelayed(handler.obtainMessage(3, componentName), (1 << i10) * 1000);
                return;
            }
            Log.w("NotifManCompat", "Giving up on delivering " + arrayDeque.size() + " tasks to " + componentName + " after " + aVar.f23674e + " retries");
            arrayDeque.clear();
        }

        @Override // android.os.Handler.Callback
        public final boolean handleMessage(Message message) {
            HashSet hashSet;
            int i10 = message.what;
            d.a aVar = null;
            if (i10 == 0) {
                e eVar = (e) message.obj;
                String string = Settings.Secure.getString(this.f23666a.getContentResolver(), "enabled_notification_listeners");
                synchronized (q.f23654c) {
                    if (string != null) {
                        try {
                            if (!string.equals(q.f23655d)) {
                                String[] strArrSplit = string.split(":", -1);
                                HashSet hashSet2 = new HashSet(strArrSplit.length);
                                for (String str : strArrSplit) {
                                    ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(str);
                                    if (componentNameUnflattenFromString != null) {
                                        hashSet2.add(componentNameUnflattenFromString.getPackageName());
                                    }
                                }
                                q.f23656e = hashSet2;
                                q.f23655d = string;
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    hashSet = q.f23656e;
                }
                if (!hashSet.equals(this.f23669d)) {
                    this.f23669d = hashSet;
                    List<ResolveInfo> listQueryIntentServices = this.f23666a.getPackageManager().queryIntentServices(new Intent().setAction("android.support.BIND_NOTIFICATION_SIDE_CHANNEL"), 0);
                    HashSet<ComponentName> hashSet3 = new HashSet();
                    for (ResolveInfo resolveInfo : listQueryIntentServices) {
                        if (hashSet.contains(resolveInfo.serviceInfo.packageName)) {
                            ServiceInfo serviceInfo = resolveInfo.serviceInfo;
                            ComponentName componentName = new ComponentName(serviceInfo.packageName, serviceInfo.name);
                            if (resolveInfo.serviceInfo.permission != null) {
                                Log.w("NotifManCompat", "Permission present on component " + componentName + ", not adding listener record.");
                            } else {
                                hashSet3.add(componentName);
                            }
                        }
                    }
                    for (ComponentName componentName2 : hashSet3) {
                        if (!this.f23668c.containsKey(componentName2)) {
                            if (Log.isLoggable("NotifManCompat", 3)) {
                                Objects.toString(componentName2);
                            }
                            this.f23668c.put(componentName2, new a(componentName2));
                        }
                    }
                    Iterator it = this.f23668c.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry entry = (Map.Entry) it.next();
                        if (!hashSet3.contains(entry.getKey())) {
                            if (Log.isLoggable("NotifManCompat", 3)) {
                                Objects.toString(entry.getKey());
                            }
                            a aVar2 = (a) entry.getValue();
                            if (aVar2.f23671b) {
                                this.f23666a.unbindService(this);
                                aVar2.f23671b = false;
                            }
                            aVar2.f23672c = null;
                            it.remove();
                        }
                    }
                }
                for (a aVar3 : this.f23668c.values()) {
                    aVar3.f23673d.add(eVar);
                    a(aVar3);
                }
            } else if (i10 == 1) {
                c cVar = (c) message.obj;
                ComponentName componentName3 = cVar.f23664a;
                IBinder iBinder = cVar.f23665b;
                a aVar4 = (a) this.f23668c.get(componentName3);
                if (aVar4 != null) {
                    int i11 = d.a.AbstractBinderC0204a.f21219a;
                    if (iBinder != null) {
                        IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(d.a.A);
                        if (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof d.a)) {
                            d.a.AbstractBinderC0204a.C0205a c0205a = new d.a.AbstractBinderC0204a.C0205a();
                            c0205a.f21220a = iBinder;
                            aVar = c0205a;
                        } else {
                            aVar = (d.a) iInterfaceQueryLocalInterface;
                        }
                    }
                    aVar4.f23672c = aVar;
                    aVar4.f23674e = 0;
                    a(aVar4);
                    return true;
                }
            } else if (i10 == 2) {
                a aVar5 = (a) this.f23668c.get((ComponentName) message.obj);
                if (aVar5 != null) {
                    if (aVar5.f23671b) {
                        this.f23666a.unbindService(this);
                        aVar5.f23671b = false;
                    }
                    aVar5.f23672c = null;
                    return true;
                }
            } else {
                if (i10 != 3) {
                    return false;
                }
                a aVar6 = (a) this.f23668c.get((ComponentName) message.obj);
                if (aVar6 != null) {
                    a(aVar6);
                    return true;
                }
            }
            return true;
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            if (Log.isLoggable("NotifManCompat", 3)) {
                Objects.toString(componentName);
            }
            this.f23667b.obtainMessage(1, new c(componentName, iBinder)).sendToTarget();
        }

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
            if (Log.isLoggable("NotifManCompat", 3)) {
                Objects.toString(componentName);
            }
            this.f23667b.obtainMessage(2, componentName).sendToTarget();
        }
    }

    public interface e {
        void a(d.a aVar) throws RemoteException;
    }

    public q(Context context) {
        this.f23659a = context;
        this.f23660b = (NotificationManager) context.getSystemService("notification");
    }

    public final boolean a() {
        if (Build.VERSION.SDK_INT >= 24) {
            return a.a(this.f23660b);
        }
        Context context = this.f23659a;
        AppOpsManager appOpsManager = (AppOpsManager) context.getSystemService("appops");
        ApplicationInfo applicationInfo = context.getApplicationInfo();
        String packageName = context.getApplicationContext().getPackageName();
        int i10 = applicationInfo.uid;
        try {
            Class<?> cls = Class.forName(AppOpsManager.class.getName());
            Class<?> cls2 = Integer.TYPE;
            Method method = cls.getMethod("checkOpNoThrow", cls2, cls2, String.class);
            Integer num = (Integer) cls.getDeclaredField("OP_POST_NOTIFICATION").get(Integer.class);
            num.getClass();
            return ((Integer) method.invoke(appOpsManager, num, Integer.valueOf(i10), packageName)).intValue() == 0;
        } catch (ClassNotFoundException | IllegalAccessException | NoSuchFieldException | NoSuchMethodException | RuntimeException | InvocationTargetException unused) {
        }
    }
}
