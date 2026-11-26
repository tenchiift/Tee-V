package androidx.mediarouter.app;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.app.w;
import androidx.mediarouter.media.v;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class l extends w {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final androidx.mediarouter.media.w f3239f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c f3240g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f3241h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public v f3242i;
    public ArrayList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public d f3243k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public RecyclerView f3244l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f3245m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public androidx.mediarouter.media.w.g f3246n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final long f3247o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f3248p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final a f3249q;

    public class a extends Handler {
        public a() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            if (message.what != 1) {
                return;
            }
            List list = (List) message.obj;
            long jUptimeMillis = SystemClock.uptimeMillis();
            l lVar = l.this;
            lVar.f3248p = jUptimeMillis;
            lVar.j.clear();
            lVar.j.addAll(list);
            lVar.f3243k.a();
        }
    }

    public class b implements View.OnClickListener {
        public b() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            l.this.dismiss();
        }
    }

    public final class c extends androidx.mediarouter.media.w.a {
        public c() {
        }

        @Override // androidx.mediarouter.media.w.a
        public final void d(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            l.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void e(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            l.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void f(androidx.mediarouter.media.w wVar, androidx.mediarouter.media.w.g gVar) {
            l.this.e();
        }

        @Override // androidx.mediarouter.media.w.a
        public final void g(androidx.mediarouter.media.w.g gVar) {
            l.this.dismiss();
        }
    }

    public final class d extends RecyclerView.f<RecyclerView.d0> {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final ArrayList<b> f3253i = new ArrayList<>();
        public final LayoutInflater j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final Drawable f3254k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public final Drawable f3255l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final Drawable f3256m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final Drawable f3257n;

        public class a extends RecyclerView.d0 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public TextView f3259b;
        }

        public class b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final Object f3260a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f3261b;

            public b(Object obj) {
                this.f3260a = obj;
                if (obj instanceof String) {
                    this.f3261b = 1;
                } else if (obj instanceof androidx.mediarouter.media.w.g) {
                    this.f3261b = 2;
                } else {
                    this.f3261b = 0;
                    Log.w("RecyclerAdapter", "Wrong type of data passed to Item constructor");
                }
            }
        }

        public class c extends RecyclerView.d0 {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final View f3262b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final ImageView f3263c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final ProgressBar f3264d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final TextView f3265e;

            public c(View view) {
                super(view);
                this.f3262b = view;
                this.f3263c = (ImageView) view.findViewById(R.id.mr_picker_route_icon);
                ProgressBar progressBar = (ProgressBar) view.findViewById(R.id.mr_picker_route_progress_bar);
                this.f3264d = progressBar;
                this.f3265e = (TextView) view.findViewById(R.id.mr_picker_route_name);
                q.i(l.this.f3241h, progressBar);
            }
        }

        public d() {
            Context context = l.this.f3241h;
            this.j = LayoutInflater.from(context);
            this.f3254k = q.d(R.attr.mediaRouteDefaultIconDrawable, context);
            this.f3255l = q.d(R.attr.mediaRouteTvIconDrawable, context);
            this.f3256m = q.d(R.attr.mediaRouteSpeakerIconDrawable, context);
            this.f3257n = q.d(R.attr.mediaRouteSpeakerGroupIconDrawable, context);
            a();
        }

        public final void a() {
            ArrayList<b> arrayList = this.f3253i;
            arrayList.clear();
            l lVar = l.this;
            arrayList.add(new b(lVar.f3241h.getString(R.string.mr_chooser_title)));
            ArrayList arrayList2 = lVar.j;
            int size = arrayList2.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList2.get(i10);
                i10++;
                arrayList.add(new b((androidx.mediarouter.media.w.g) obj));
            }
            notifyDataSetChanged();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemCount() {
            return this.f3253i.size();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final int getItemViewType(int i10) {
            return this.f3253i.get(i10).f3261b;
        }

        /* JADX WARN: Code duplicated, block: B:15:0x006c  */
        /* JADX WARN: Code duplicated, block: B:17:0x0070 A[DONT_INVERT] */
        /* JADX WARN: Code duplicated, block: B:18:0x0072  */
        /* JADX WARN: Code duplicated, block: B:20:0x0078  */
        /* JADX WARN: Code duplicated, block: B:22:0x007c  */
        /* JADX WARN: Code duplicated, block: B:23:0x007f  */
        /* JADX WARN: Code duplicated, block: B:24:0x0082  */
        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
            Drawable drawableCreateFromStream;
            int i11;
            Drawable drawable;
            int itemViewType = getItemViewType(i10);
            b bVar = this.f3253i.get(i10);
            if (itemViewType == 1) {
                a aVar = (a) d0Var;
                aVar.getClass();
                aVar.f3259b.setText(bVar.f3260a.toString());
                return;
            }
            if (itemViewType != 2) {
                Log.w("RecyclerAdapter", "Cannot bind item to ViewHolder because of wrong view type");
                return;
            }
            c cVar = (c) d0Var;
            cVar.getClass();
            androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) bVar.f3260a;
            View view = cVar.f3262b;
            view.setVisibility(0);
            cVar.f3264d.setVisibility(4);
            view.setOnClickListener(new m(cVar, gVar));
            cVar.f3265e.setText(gVar.f3613d);
            ImageView imageView = cVar.f3263c;
            d dVar = d.this;
            Uri uri = gVar.f3615f;
            if (uri != null) {
                try {
                    drawableCreateFromStream = Drawable.createFromStream(l.this.f3241h.getContentResolver().openInputStream(uri), null);
                    if (drawableCreateFromStream == null) {
                        i11 = gVar.f3621m;
                        if (i11 != 1) {
                            drawable = dVar.f3255l;
                        } else if (i11 != 2) {
                            drawable = dVar.f3256m;
                        } else if (gVar.d()) {
                            drawable = dVar.f3257n;
                        } else {
                            drawable = dVar.f3254k;
                        }
                        drawableCreateFromStream = drawable;
                    }
                } catch (IOException e10) {
                    Log.w("RecyclerAdapter", "Failed to load " + uri, e10);
                }
            } else {
                i11 = gVar.f3621m;
                if (i11 != 1) {
                    drawable = dVar.f3255l;
                } else if (i11 != 2) {
                    drawable = dVar.f3256m;
                } else if (gVar.d()) {
                    drawable = dVar.f3257n;
                } else {
                    drawable = dVar.f3254k;
                }
                drawableCreateFromStream = drawable;
            }
            imageView.setImageDrawable(drawableCreateFromStream);
        }

        @Override // androidx.recyclerview.widget.RecyclerView.f
        public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
            LayoutInflater layoutInflater = this.j;
            if (i10 != 1) {
                if (i10 == 2) {
                    return new c(layoutInflater.inflate(R.layout.mr_picker_route_item, viewGroup, false));
                }
                Log.w("RecyclerAdapter", "Cannot create ViewHolder because of wrong view type");
                return null;
            }
            View viewInflate = layoutInflater.inflate(R.layout.mr_picker_header_item, viewGroup, false);
            a aVar = new a(viewInflate);
            aVar.f3259b = (TextView) viewInflate.findViewById(R.id.mr_picker_header_name);
            return aVar;
        }
    }

    public static final class e implements Comparator<androidx.mediarouter.media.w.g> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final e f3267a = new e();

        @Override // java.util.Comparator
        public final int compare(androidx.mediarouter.media.w.g gVar, androidx.mediarouter.media.w.g gVar2) {
            return gVar.f3613d.compareToIgnoreCase(gVar2.f3613d);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public l(Context context) {
        ContextThemeWrapper contextThemeWrapperA = q.a(context, false);
        int iG = q.g(R.attr.mediaRouteTheme, contextThemeWrapperA);
        super(contextThemeWrapperA, iG == 0 ? q.e(contextThemeWrapperA) : iG);
        this.f3242i = v.f3534c;
        this.f3249q = new a();
        Context context2 = getContext();
        this.f3239f = androidx.mediarouter.media.w.c(context2);
        this.f3240g = new c();
        this.f3241h = context2;
        this.f3247o = context2.getResources().getInteger(R.integer.mr_update_routes_delay_ms);
    }

    public final void e() {
        if (this.f3246n == null && this.f3245m) {
            this.f3239f.getClass();
            androidx.mediarouter.media.w.b();
            ArrayList arrayList = new ArrayList(androidx.mediarouter.media.w.f3556d.f3567e);
            int size = arrayList.size();
            while (true) {
                int i10 = size - 1;
                if (size <= 0) {
                    break;
                }
                androidx.mediarouter.media.w.g gVar = (androidx.mediarouter.media.w.g) arrayList.get(i10);
                if (gVar.c() || !gVar.f3616g || !gVar.g(this.f3242i)) {
                    arrayList.remove(i10);
                }
                size = i10;
            }
            Collections.sort(arrayList, e.f3267a);
            long jUptimeMillis = SystemClock.uptimeMillis() - this.f3248p;
            long j = this.f3247o;
            if (jUptimeMillis < j) {
                a aVar = this.f3249q;
                aVar.removeMessages(1);
                aVar.sendMessageAtTime(aVar.obtainMessage(1, arrayList), this.f3248p + j);
            } else {
                this.f3248p = SystemClock.uptimeMillis();
                this.j.clear();
                this.j.addAll(arrayList);
                this.f3243k.a();
            }
        }
    }

    public final void f(v vVar) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        if (this.f3242i.equals(vVar)) {
            return;
        }
        this.f3242i = vVar;
        if (this.f3245m) {
            androidx.mediarouter.media.w wVar = this.f3239f;
            c cVar = this.f3240g;
            wVar.g(cVar);
            wVar.a(vVar, cVar, 1);
        }
        e();
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f3245m = true;
        this.f3239f.a(this.f3242i, this.f3240g, 1);
        e();
    }

    @Override // androidx.appcompat.app.w, e.k, android.app.Dialog
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.mr_picker_dialog);
        View decorView = getWindow().getDecorView();
        Context context = this.f3241h;
        decorView.setBackgroundColor(j0.a.b(q.h(context) ? R.color.mr_dynamic_dialog_background_light : R.color.mr_dynamic_dialog_background_dark, context));
        this.j = new ArrayList();
        ((ImageButton) findViewById(R.id.mr_picker_close_button)).setOnClickListener(new b());
        this.f3243k = new d();
        RecyclerView recyclerView = (RecyclerView) findViewById(R.id.mr_picker_list);
        this.f3244l = recyclerView;
        recyclerView.setAdapter(this.f3243k);
        this.f3244l.setLayoutManager(new LinearLayoutManager(1));
        getWindow().setLayout(!context.getResources().getBoolean(R.bool.is_tablet) ? -1 : k.a(context), context.getResources().getBoolean(R.bool.is_tablet) ? -2 : -1);
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f3245m = false;
        this.f3239f.g(this.f3240g);
        this.f3249q.removeMessages(1);
    }
}
