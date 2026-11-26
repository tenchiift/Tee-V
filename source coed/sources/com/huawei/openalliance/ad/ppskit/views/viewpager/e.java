package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.database.DataSetObservable;
import android.database.DataSetObserver;
import android.os.Parcelable;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes3.dex */
public abstract class e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f19803b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f19804c = -2;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final DataSetObservable f19805a = new DataSetObservable();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private DataSetObserver f19806d;

    public float a(int i10) {
        return 1.0f;
    }

    public abstract int a();

    public int a(Object obj) {
        return -1;
    }

    public Object a(ViewGroup viewGroup, int i10) {
        throw new UnsupportedOperationException("Required method instantiateItem was not overridden");
    }

    public void a(DataSetObserver dataSetObserver) {
        this.f19805a.registerObserver(dataSetObserver);
    }

    public void a(Parcelable parcelable, ClassLoader classLoader) {
    }

    public void a(ViewGroup viewGroup) {
    }

    public void a(ViewGroup viewGroup, int i10, Object obj) {
        throw new UnsupportedOperationException("Required method destroyItem was not overridden");
    }

    public abstract boolean a(View view, Object obj);

    public Parcelable b() {
        return null;
    }

    public void b(DataSetObserver dataSetObserver) {
        this.f19805a.unregisterObserver(dataSetObserver);
    }

    public void b(ViewGroup viewGroup) {
    }

    public void b(ViewGroup viewGroup, int i10, Object obj) {
    }

    public void c() {
        synchronized (this) {
            try {
                DataSetObserver dataSetObserver = this.f19806d;
                if (dataSetObserver != null) {
                    dataSetObserver.onChanged();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        this.f19805a.notifyChanged();
    }

    public void c(DataSetObserver dataSetObserver) {
        synchronized (this) {
            this.f19806d = dataSetObserver;
        }
    }
}
