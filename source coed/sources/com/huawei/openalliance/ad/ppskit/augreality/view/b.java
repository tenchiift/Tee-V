package com.huawei.openalliance.ad.ppskit.augreality.view;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.ay;
import com.huawei.openalliance.ad.ppskit.constant.ac;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.uriaction.p;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.xe;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13974a = "HorizontalScrollViewAdapter";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f13975b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LayoutInflater f13976c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ContentRecord f13977d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Map<String, String> f13978e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private List<com.huawei.openalliance.ad.ppskit.augreality.view.a> f13979f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private ay f13980g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f13981h = true;

    public class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ImageView f13984a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        TextView f13985b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        TextView f13986c;

        private a() {
        }
    }

    public b(Context context, List<com.huawei.openalliance.ad.ppskit.augreality.view.a> list, ContentRecord contentRecord, Map<String, String> map) {
        this.f13978e = new HashMap();
        this.f13979f = new ArrayList();
        this.f13975b = context;
        this.f13976c = LayoutInflater.from(context);
        this.f13979f = list;
        this.f13977d = contentRecord;
        this.f13978e = map;
        this.f13980g = new ao(this.f13975b);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (this.f13981h) {
            this.f13981h = false;
            lw.b(f13974a, "onClick");
            if (!c()) {
                lw.c(f13974a, "ENTER DETAIL FAILED");
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.augreality.view.b.2
                @Override // java.lang.Runnable
                public void run() {
                    b.this.f13981h = true;
                }
            }, 500L);
        }
    }

    private boolean c() {
        xe xeVarA = p.a(this.f13975b, this.f13977d, this.f13978e, false);
        this.f13980g.d(this.f13977d.ac(), this.f13977d, ac.f14093b);
        return xeVarA.a();
    }

    public int a() {
        return this.f13979f.size();
    }

    public View a(int i10, View view, ViewGroup viewGroup) {
        View viewInflate;
        a aVar;
        if (view == null) {
            aVar = new a();
            viewInflate = this.f13976c.inflate(R.layout.hiad_ar_item_detail, viewGroup, false);
            aVar.f13984a = (ImageView) viewInflate.findViewById(R.id.hiad_ar_item_prv);
            aVar.f13985b = (TextView) viewInflate.findViewById(R.id.hiad_ar_item_title);
            aVar.f13986c = (TextView) viewInflate.findViewById(R.id.hiad_ar_btn_cta);
            if (s.a(this.f13975b).f()) {
                aVar.f13986c.setBackground(this.f13975b.getResources().getDrawable(R.drawable.hiad_ar_detail_card_button_hm));
            }
            viewInflate.setTag(aVar);
        } else {
            viewInflate = view;
            aVar = (a) view.getTag();
        }
        aVar.f13984a.setImageDrawable(this.f13979f.get(i10).c());
        aVar.f13985b.setText(this.f13979f.get(i10).e());
        aVar.f13986c.setText(this.f13979f.get(i10).f());
        if (de.a(this.f13979f.get(i10).f())) {
            aVar.f13986c.setVisibility(8);
        }
        aVar.f13986c.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.augreality.view.b.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                b.this.b();
            }
        });
        return viewInflate;
    }

    public Object a(int i10) {
        return this.f13979f.get(i10);
    }

    public long b(int i10) {
        return i10;
    }
}
