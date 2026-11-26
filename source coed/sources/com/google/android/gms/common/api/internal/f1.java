package com.google.android.gms.common.api.internal;

import android.app.Activity;
import android.app.Fragment;
import android.content.Intent;
import android.os.Bundle;
import android.os.Looper;
import j$.util.DesugarCollections;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class f1 extends Fragment implements g {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final WeakHashMap<Activity, WeakReference<f1>> f10732d = new WeakHashMap<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map<String, LifecycleCallback> f10733a = DesugarCollections.synchronizedMap(new v.a());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10734b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Bundle f10735c;

    @Override // com.google.android.gms.common.api.internal.g
    public final void b(String str, LifecycleCallback lifecycleCallback) {
        Map<String, LifecycleCallback> map = this.f10733a;
        if (map.containsKey(str)) {
            throw new IllegalArgumentException(androidx.appcompat.app.q.c(new StringBuilder(str.length() + 59), "LifecycleCallback with tag ", str, " already added to this fragment."));
        }
        map.put(str, lifecycleCallback);
        if (this.f10734b > 0) {
            new g8.e(Looper.getMainLooper()).post(new e1(this, lifecycleCallback, str));
        }
    }

    @Override // com.google.android.gms.common.api.internal.g
    public final LifecycleCallback c(Class cls, String str) {
        return (LifecycleCallback) cls.cast(this.f10733a.get(str));
    }

    @Override // com.google.android.gms.common.api.internal.g
    public final Activity d() {
        return getActivity();
    }

    @Override // android.app.Fragment
    public final void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.dump(str, fileDescriptor, printWriter, strArr);
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().dump(str, fileDescriptor, printWriter, strArr);
        }
    }

    @Override // android.app.Fragment
    public final void onActivityResult(int i10, int i11, Intent intent) {
        super.onActivityResult(i10, i11, intent);
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().onActivityResult(i10, i11, intent);
        }
    }

    @Override // android.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f10734b = 1;
        this.f10735c = bundle;
        for (Map.Entry<String, LifecycleCallback> entry : this.f10733a.entrySet()) {
            entry.getValue().onCreate(bundle != null ? bundle.getBundle(entry.getKey()) : null);
        }
    }

    @Override // android.app.Fragment
    public final void onDestroy() {
        super.onDestroy();
        this.f10734b = 5;
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().onDestroy();
        }
    }

    @Override // android.app.Fragment
    public final void onResume() {
        super.onResume();
        this.f10734b = 3;
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().onResume();
        }
    }

    @Override // android.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        if (bundle == null) {
            return;
        }
        for (Map.Entry<String, LifecycleCallback> entry : this.f10733a.entrySet()) {
            Bundle bundle2 = new Bundle();
            entry.getValue().onSaveInstanceState(bundle2);
            bundle.putBundle(entry.getKey(), bundle2);
        }
    }

    @Override // android.app.Fragment
    public final void onStart() {
        super.onStart();
        this.f10734b = 2;
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().onStart();
        }
    }

    @Override // android.app.Fragment
    public final void onStop() {
        super.onStop();
        this.f10734b = 4;
        Iterator<LifecycleCallback> it = this.f10733a.values().iterator();
        while (it.hasNext()) {
            it.next().onStop();
        }
    }
}
