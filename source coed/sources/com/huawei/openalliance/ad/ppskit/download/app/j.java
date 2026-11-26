package com.huawei.openalliance.ad.ppskit.download.app;

import android.content.Context;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.inter.data.PermissionEntity;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.br;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
class j extends BaseAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int f15367a = 2;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f15368b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private List<PermissionEntity> f15369c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private LayoutInflater f15370d;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        TextView f15371a;

        public a(View view) {
            this.f15371a = (TextView) view.findViewById(R.id.hiad_permissions_dialog_child_tv);
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        TextView f15372a;

        public b(View view) {
            this.f15372a = (TextView) view.findViewById(R.id.hiad_permissions_dialog_parent_tv);
        }
    }

    public j(Context context, List<PermissionEntity> list) {
        this.f15368b = context;
        this.f15369c = list;
        this.f15370d = LayoutInflater.from(context);
    }

    @Override // android.widget.Adapter
    public int getCount() {
        if (br.a(this.f15369c)) {
            return 0;
        }
        return this.f15369c.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i10) {
        if (br.a(this.f15369c)) {
            return null;
        }
        return this.f15369c.get(i10);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i10) {
        if (br.a(this.f15369c)) {
            return 0L;
        }
        return i10;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getItemViewType(int i10) {
        if (br.a(this.f15369c) || this.f15369c.get(i10) == null) {
            return 0;
        }
        return this.f15369c.get(i10).getType();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0040 A[PHI: r0 r7 r8
      0x0040: PHI (r0v9 java.lang.String) = (r0v4 java.lang.String), (r0v11 java.lang.String) binds: [B:24:0x006d, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]
      0x0040: PHI (r7v6 android.view.View) = (r7v1 android.view.View), (r7v7 android.view.View) binds: [B:24:0x006d, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]
      0x0040: PHI (r8v9 android.widget.TextView) = (r8v4 android.widget.TextView), (r8v13 android.widget.TextView) binds: [B:24:0x006d, B:13:0x003d] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // android.widget.Adapter
    public View getView(int i10, View view, ViewGroup viewGroup) {
        b bVar;
        String name;
        TextView textView;
        a aVar;
        PermissionEntity permissionEntity = this.f15369c.get(i10);
        int itemViewType = getItemViewType(i10);
        String str = "";
        if (itemViewType == 0) {
            if (view == null) {
                view = this.f15370d.inflate(R.layout.hiad_adscore_permission_dialog_parent_item, viewGroup, false);
                bVar = new b(view);
                view.setTag(bVar);
            } else {
                bVar = (b) view.getTag();
            }
            name = permissionEntity != null ? permissionEntity.getName() : "";
            textView = bVar.f15372a;
            if (!TextUtils.isEmpty(name)) {
                str = name;
            }
            textView.setText(str);
        } else if (itemViewType == 1) {
            if (view == null) {
                view = this.f15370d.inflate(R.layout.hiad_adscore_permission_dialog_child_item, viewGroup, false);
                aVar = new a(view);
                view.setTag(aVar);
            } else {
                aVar = (a) view.getTag();
            }
            name = permissionEntity != null ? permissionEntity.getName() : "";
            textView = aVar.f15371a;
            if (!TextUtils.isEmpty(name)) {
                str = name;
            }
            textView.setText(str);
        }
        lw.a("AppPermissionsDialog", "getView, time:%s, position:%s", Long.valueOf(System.currentTimeMillis()), Integer.valueOf(i10));
        return view;
    }

    @Override // android.widget.BaseAdapter, android.widget.Adapter
    public int getViewTypeCount() {
        return 2;
    }

    @Override // android.widget.BaseAdapter, android.widget.ListAdapter
    public boolean isEnabled(int i10) {
        return false;
    }
}
