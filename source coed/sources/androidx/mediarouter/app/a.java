package androidx.mediarouter.app;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.app.w;
import androidx.mediarouter.media.v;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class a extends w {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final androidx.mediarouter.media.w f3153f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final b f3154g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TextView f3155h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public v f3156i;
    public ArrayList<androidx.mediarouter.media.w.g> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public c f3157k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ListView f3158l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f3159m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f3160n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HandlerC0027a f3161o;

    /* JADX INFO: renamed from: androidx.mediarouter.app.a$a, reason: collision with other inner class name */
    public class HandlerC0027a extends Handler {
        public HandlerC0027a() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message.what != 1) {
                return;
            }
            List list = (List) message.obj;
            long jUptimeMillis = SystemClock.uptimeMillis();
            a aVar = a.this;
            aVar.f3160n = jUptimeMillis;
            aVar.j.clear();
            aVar.j.addAll(list);
            aVar.f3157k.notifyDataSetChanged();
        }
    }

    public final class b extends androidx.mediarouter.media.w.a {
        public b() {
        }

        @Override // androidx.mediarouter.media.w.a
        public final void d(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            a.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            a.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void f(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            a.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void g(androidx.mediarouter.media.w.g gVar) {
            a.this.dismiss();
        }
    }

    public static final class c extends ArrayAdapter<androidx.mediarouter.media.w.g> implements AdapterView.OnItemClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final LayoutInflater f3164a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Drawable f3165b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Drawable f3166c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Drawable f3167d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Drawable f3168e;

        public c(Context context, ArrayList arrayList) {
            super(context, 0, arrayList);
            this.f3164a = LayoutInflater.from(context);
            TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(new int[]{R.attr.mediaRouteDefaultIconDrawable, R.attr.mediaRouteTvIconDrawable, R.attr.mediaRouteSpeakerIconDrawable, R.attr.mediaRouteSpeakerGroupIconDrawable});
            this.f3165b = typedArrayObtainStyledAttributes.getDrawable(0);
            this.f3166c = typedArrayObtainStyledAttributes.getDrawable(1);
            this.f3167d = typedArrayObtainStyledAttributes.getDrawable(2);
            this.f3168e = typedArrayObtainStyledAttributes.getDrawable(3);
            typedArrayObtainStyledAttributes.recycle();
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public final boolean areAllItemsEnabled() {
            return false;
        }

        /* JADX WARN: Code duplicated, block: B:21:0x0090  */
        /* JADX WARN: Code duplicated, block: B:23:0x0094 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:24:0x0096  */
        /* JADX WARN: Code duplicated, block: B:26:0x009c  */
        /* JADX WARN: Code duplicated, block: B:28:0x00a0  */
        /* JADX WARN: Code duplicated, block: B:29:0x00a3  */
        /* JADX WARN: Code duplicated, block: B:30:0x00a6  */
        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            Drawable drawableCreateFromStream;
            int i11;
            Drawable drawable;
            if (view == null) {
                view = this.f3164a.inflate(R.layout.mr_chooser_list_item, viewGroup, false);
            }
            androidx.mediarouter.media.w.g item = getItem(i10);
            TextView textView = (TextView) view.findViewById(R.id.mr_chooser_route_name);
            TextView textView2 = (TextView) view.findViewById(R.id.mr_chooser_route_desc);
            textView.setText(item.f3613d);
            String str = item.f3614e;
            int i12 = item.f3617h;
            if ((i12 == 2 || i12 == 1) && !TextUtils.isEmpty(str)) {
                textView.setGravity(80);
                textView2.setVisibility(0);
                textView2.setText(str);
            } else {
                textView.setGravity(16);
                textView2.setVisibility(8);
                textView2.setText("");
            }
            view.setEnabled(item.f3616g);
            ImageView imageView = (ImageView) view.findViewById(R.id.mr_chooser_route_icon);
            if (imageView != null) {
                Uri uri = item.f3615f;
                if (uri != null) {
                    try {
                        drawableCreateFromStream = Drawable.createFromStream(getContext().getContentResolver().openInputStream(uri), null);
                        if (drawableCreateFromStream == null) {
                            i11 = item.f3621m;
                            if (i11 != 1) {
                                drawable = this.f3166c;
                            } else if (i11 != 2) {
                                drawable = this.f3167d;
                            } else if (item.d()) {
                                drawable = this.f3168e;
                            } else {
                                drawable = this.f3165b;
                            }
                            drawableCreateFromStream = drawable;
                        }
                    } catch (IOException e10) {
                        Log.w("MediaRouteChooserDialog", "Failed to load " + uri, e10);
                    }
                } else {
                    i11 = item.f3621m;
                    if (i11 != 1) {
                        drawable = this.f3166c;
                    } else if (i11 != 2) {
                        drawable = this.f3167d;
                    } else if (item.d()) {
                        drawable = this.f3168e;
                    } else {
                        drawable = this.f3165b;
                    }
                    drawableCreateFromStream = drawable;
                }
                imageView.setImageDrawable(drawableCreateFromStream);
            }
            return view;
        }

        @Override // android.widget.BaseAdapter, android.widget.ListAdapter
        public final boolean isEnabled(int i10) {
            return getItem(i10).f3616g;
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public final void onItemClick(AdapterView<?> adapterView, View view, int i10, long j) {
            androidx.mediarouter.media.w.g item = getItem(i10);
            if (item.f3616g) {
                ImageView imageView = (ImageView) view.findViewById(R.id.mr_chooser_route_icon);
                ProgressBar progressBar = (ProgressBar) view.findViewById(R.id.mr_chooser_route_progress_bar);
                imageView.setVisibility(8);
                progressBar.setVisibility(0);
                androidx.mediarouter.media.w.b();
                androidx.mediarouter.media.w.f3556d.h(item, 3);
            }
        }
    }

    public static final class d implements Comparator<androidx.mediarouter.media.w.g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f3169a = new d();

        @Override // java.util.Comparator
        public final int compare(androidx.mediarouter.media.w.g gVar, androidx.mediarouter.media.w.g gVar2) {
            return gVar.f3613d.compareToIgnoreCase(gVar2.f3613d);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public a(Context context) {
        ContextThemeWrapper contextThemeWrapperA = q.a(context, false);
        int iG = q.g(R.attr.mediaRouteTheme, contextThemeWrapperA);
        super(contextThemeWrapperA, iG == 0 ? q.e(contextThemeWrapperA) : iG);
        this.f3156i = v.f3534c;
        this.f3161o = new HandlerC0027a();
        this.f3153f = androidx.mediarouter.media.w.c(getContext());
        this.f3154g = new b();
    }

    public final void e() {
        if (this.f3159m) {
            this.f3153f.getClass();
            androidx.mediarouter.media.w.b();
            ArrayList arrayList = new ArrayList(androidx.mediarouter.media.w.f3556d.f3567e);
            int size = arrayList.size();
            while (true) {
                int i10 = size - 1;
                if (size <= 0) {
                    break;
                }
                androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) arrayList.get(i10);
                if (gVar.c() || !gVar.f3616g || !gVar.g(this.f3156i)) {
                    arrayList.remove(i10);
                }
                size = i10;
            }
            Collections.sort(arrayList, d.f3169a);
            if (SystemClock.uptimeMillis() - this.f3160n < 300) {
                HandlerC0027a handlerC0027a = this.f3161o;
                handlerC0027a.removeMessages(1);
                handlerC0027a.sendMessageAtTime(handlerC0027a.obtainMessage(1, arrayList), this.f3160n + 300);
            } else {
                this.f3160n = SystemClock.uptimeMillis();
                this.j.clear();
                this.j.addAll(arrayList);
                this.f3157k.notifyDataSetChanged();
            }
        }
    }

    public final void f(v vVar) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (this.f3156i.equals(vVar)) {
            return;
        }
        this.f3156i = vVar;
        if (this.f3159m) {
            androidx.mediarouter.media.w wVar = this.f3153f;
            b bVar = this.f3154g;
            wVar.g(bVar);
            wVar.a(vVar, bVar, 1);
        }
        e();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f3159m = true;
        this.f3153f.a(this.f3156i, this.f3154g, 1);
        e();
    }

    @Override // androidx.appcompat.app.w, e.k, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.mr_chooser_dialog);
        this.j = new ArrayList<>();
        this.f3157k = new c(getContext(), this.j);
        ListView listView = (ListView) findViewById(R.id.mr_chooser_list);
        this.f3158l = listView;
        listView.setAdapter((ListAdapter) this.f3157k);
        this.f3158l.setOnItemClickListener(this.f3157k);
        this.f3158l.setEmptyView(findViewById(android.R.id.empty));
        this.f3155h = (TextView) findViewById(R.id.mr_chooser_title);
        getWindow().setLayout(k.a(getContext()), -2);
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        this.f3159m = false;
        this.f3153f.g(this.f3154g);
        this.f3161o.removeMessages(1);
        super.onDetachedFromWindow();
    }

    @Override // androidx.appcompat.app.w, android.app.Dialog
    public final void setTitle(int i10) {
        this.f3155h.setText(i10);
    }

    @Override // androidx.appcompat.app.w, android.app.Dialog
    public final void setTitle(CharSequence charSequence) {
        this.f3155h.setText(charSequence);
    }
}
