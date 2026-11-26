package androidx.activity;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.IntentSender;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.Trace;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.window.OnBackInvokedDispatcher;
import androidx.activity.ComponentActivity;
import androidx.activity.result.ActivityResult;
import androidx.activity.result.IntentSenderRequest;
import androidx.lifecycle.i0;
import androidx.lifecycle.k;
import androidx.lifecycle.l0;
import androidx.lifecycle.p;
import androidx.lifecycle.q0;
import androidx.lifecycle.s0;
import androidx.lifecycle.t;
import androidx.lifecycle.w0;
import androidx.lifecycle.x0;
import com.applovin.impl.adview.n;
import e.x;
import h0.r;
import h0.s;
import h0.u;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.jvm.internal.d0;
import kotlin.jvm.internal.m;
import studio.scillarium.ottnavigator.R;
import t0.l;

/* JADX INFO: loaded from: classes.dex */
public class ComponentActivity extends androidx.core.app.ComponentActivity implements x0, androidx.lifecycle.h, y1.e, x, g.h, j0.b, j0.c, r, s, t0.i {
    private static final String ACTIVITY_RESULT_TAG = "android:support:activity-result";
    private static final c Companion = new c();
    private w0 _viewModelStore;
    private final g.d activityResultRegistry;
    private int contentLayoutId;
    private final f.a contextAwareHelper;
    private final cc.e defaultViewModelProviderFactory$delegate;
    private boolean dispatchingOnMultiWindowModeChanged;
    private boolean dispatchingOnPictureInPictureModeChanged;
    private final cc.e fullyDrawnReporter$delegate;
    private final l menuHostHelper;
    private final AtomicInteger nextLocalRequestCode;
    private final cc.e onBackPressedDispatcher$delegate;
    private final CopyOnWriteArrayList<s0.b<Configuration>> onConfigurationChangedListeners;
    private final CopyOnWriteArrayList<s0.b<h0.i>> onMultiWindowModeChangedListeners;
    private final CopyOnWriteArrayList<s0.b<Intent>> onNewIntentListeners;
    private final CopyOnWriteArrayList<s0.b<u>> onPictureInPictureModeChangedListeners;
    private final CopyOnWriteArrayList<s0.b<Integer>> onTrimMemoryListeners;
    private final CopyOnWriteArrayList<Runnable> onUserLeaveHintListeners;
    private final e reportFullyDrawnExecutor;
    private final y1.d savedStateRegistryController;

    public static final class a implements p {
        public a() {
        }

        @Override // androidx.lifecycle.p
        public final void onStateChanged(androidx.lifecycle.r rVar, k.a aVar) {
            ComponentActivity componentActivity = ComponentActivity.this;
            componentActivity.ensureViewModelStore();
            componentActivity.getLifecycle().c(this);
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f1239a = new b();

        public final OnBackInvokedDispatcher a(Activity activity) {
            return activity.getOnBackInvokedDispatcher();
        }
    }

    public static final class c {
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Object f1240a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public w0 f1241b;
    }

    public interface e extends Executor {
        void k();

        void l(View view);
    }

    public final class f implements e, ViewTreeObserver.OnDrawListener, Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f1242a = SystemClock.uptimeMillis() + ((long) 10000);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Runnable f1243b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f1244c;

        public f() {
        }

        @Override // java.util.concurrent.Executor
        public final void execute(Runnable runnable) {
            this.f1243b = runnable;
            View decorView = ComponentActivity.this.getWindow().getDecorView();
            if (!this.f1244c) {
                decorView.postOnAnimation(new androidx.appcompat.widget.x0(this, 5));
            } else if (kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper())) {
                decorView.invalidate();
            } else {
                decorView.postInvalidate();
            }
        }

        @Override // androidx.activity.ComponentActivity.e
        public final void k() {
            ComponentActivity componentActivity = ComponentActivity.this;
            componentActivity.getWindow().getDecorView().removeCallbacks(this);
            componentActivity.getWindow().getDecorView().getViewTreeObserver().removeOnDrawListener(this);
        }

        @Override // androidx.activity.ComponentActivity.e
        public final void l(View view) {
            if (this.f1244c) {
                return;
            }
            this.f1244c = true;
            view.getViewTreeObserver().addOnDrawListener(this);
        }

        @Override // android.view.ViewTreeObserver.OnDrawListener
        public final void onDraw() {
            boolean z10;
            Runnable runnable = this.f1243b;
            if (runnable == null) {
                if (SystemClock.uptimeMillis() > this.f1242a) {
                    this.f1244c = false;
                    ComponentActivity.this.getWindow().getDecorView().post(this);
                    return;
                }
                return;
            }
            runnable.run();
            this.f1243b = null;
            e.l fullyDrawnReporter = ComponentActivity.this.getFullyDrawnReporter();
            synchronized (fullyDrawnReporter.f21881b) {
                z10 = fullyDrawnReporter.f21882c;
            }
            if (z10) {
                this.f1244c = false;
                ComponentActivity.this.getWindow().getDecorView().post(this);
            }
        }

        @Override // java.lang.Runnable
        public final void run() {
            ComponentActivity.this.getWindow().getDecorView().getViewTreeObserver().removeOnDrawListener(this);
        }
    }

    public static final class g extends g.d {
        public g() {
        }

        @Override // g.d
        public final void b(final int i10, h.a aVar, Object obj) {
            Bundle bundleExtra;
            final int i11;
            ComponentActivity componentActivity = ComponentActivity.this;
            final h.a.C0234a c0234aB = aVar.b(componentActivity, obj);
            if (c0234aB != null) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: e.i
                    /* JADX WARN: Type inference fix 'apply assigned field type' failed
                    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                     */
                    @Override // java.lang.Runnable
                    public final void run() {
                        T t10 = c0234aB.f23587a;
                        ComponentActivity.g gVar = this.f21871a;
                        String str = (String) gVar.f23040a.get(Integer.valueOf(i10));
                        if (str == null) {
                            return;
                        }
                        g.d.a aVar2 = (g.d.a) gVar.f23044e.get(str);
                        if ((aVar2 != null ? aVar2.f23047a : null) == null) {
                            gVar.f23046g.remove(str);
                            gVar.f23045f.put(str, t10);
                        } else {
                            g.a<O> aVar3 = aVar2.f23047a;
                            if (gVar.f23043d.remove(str)) {
                                aVar3.a(t10);
                            }
                        }
                    }
                });
                return;
            }
            Intent intentA = aVar.a(obj);
            if (intentA.getExtras() != null && intentA.getExtras().getClassLoader() == null) {
                intentA.setExtrasClassLoader(componentActivity.getClassLoader());
            }
            if (intentA.hasExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE")) {
                bundleExtra = intentA.getBundleExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
                intentA.removeExtra("androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE");
            } else {
                bundleExtra = null;
            }
            Bundle bundle = bundleExtra;
            if ("androidx.activity.result.contract.action.REQUEST_PERMISSIONS".equals(intentA.getAction())) {
                String[] stringArrayExtra = intentA.getStringArrayExtra("androidx.activity.result.contract.extra.PERMISSIONS");
                if (stringArrayExtra == null) {
                    stringArrayExtra = new String[0];
                }
                h0.a.f(componentActivity, stringArrayExtra, i10);
                return;
            }
            if (!"androidx.activity.result.contract.action.INTENT_SENDER_REQUEST".equals(intentA.getAction())) {
                componentActivity.startActivityForResult(intentA, i10, bundle);
                return;
            }
            IntentSenderRequest intentSenderRequest = (IntentSenderRequest) intentA.getParcelableExtra("androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST");
            try {
                i11 = i10;
                try {
                    componentActivity.startIntentSenderForResult(intentSenderRequest.f1253a, i11, intentSenderRequest.f1254b, intentSenderRequest.f1255c, intentSenderRequest.f1256d, 0, bundle);
                } catch (IntentSender.SendIntentException e10) {
                    e = e10;
                    final IntentSender.SendIntentException sendIntentException = e;
                    new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: e.j
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f21874a.a(i11, 0, new Intent().setAction("androidx.activity.result.contract.action.INTENT_SENDER_REQUEST").putExtra("androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION", sendIntentException));
                        }
                    });
                }
            } catch (IntentSender.SendIntentException e11) {
                e = e11;
                i11 = i10;
            }
        }
    }

    public static final class h extends m implements pc.a<l0> {
        public h() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() {
            ComponentActivity componentActivity = ComponentActivity.this;
            return new l0(componentActivity.getApplication(), componentActivity, componentActivity.getIntent() != null ? componentActivity.getIntent().getExtras() : null);
        }
    }

    public static final class i extends m implements pc.a<e.l> {
        public i() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() {
            ComponentActivity componentActivity = ComponentActivity.this;
            return new e.l(componentActivity.reportFullyDrawnExecutor, new androidx.activity.a(componentActivity));
        }
    }

    public static final class j extends m implements pc.a<e.u> {
        public j() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() {
            ComponentActivity componentActivity = ComponentActivity.this;
            e.u uVar = new e.u(new androidx.core.view.insets.b(componentActivity, 7));
            if (Build.VERSION.SDK_INT >= 33) {
                if (!kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper())) {
                    new Handler(Looper.getMainLooper()).post(new com.applovin.adview.a(3, componentActivity, uVar));
                    return uVar;
                }
                componentActivity.addObserverForBackInvoker(uVar);
            }
            return uVar;
        }
    }

    public ComponentActivity() {
        this.contextAwareHelper = new f.a();
        this.menuHostHelper = new l(new n(this, 5));
        y1.d dVar = new y1.d(this);
        this.savedStateRegistryController = dVar;
        this.reportFullyDrawnExecutor = createFullyDrawnExecutor();
        this.fullyDrawnReporter$delegate = new cc.n(new i());
        this.nextLocalRequestCode = new AtomicInteger();
        this.activityResultRegistry = new g();
        this.onConfigurationChangedListeners = new CopyOnWriteArrayList<>();
        this.onTrimMemoryListeners = new CopyOnWriteArrayList<>();
        this.onNewIntentListeners = new CopyOnWriteArrayList<>();
        this.onMultiWindowModeChangedListeners = new CopyOnWriteArrayList<>();
        this.onPictureInPictureModeChangedListeners = new CopyOnWriteArrayList<>();
        this.onUserLeaveHintListeners = new CopyOnWriteArrayList<>();
        if (getLifecycle() == null) {
            throw new IllegalStateException("getLifecycle() returned null in ComponentActivity's constructor. Please make sure you are lazily constructing your Lifecycle in the first call to getLifecycle() rather than relying on field initialization.");
        }
        getLifecycle().a(new p() { // from class: e.d
            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
                ComponentActivity._init_$lambda$2(this.f21865a, rVar, aVar);
            }
        });
        getLifecycle().a(new p() { // from class: e.e
            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
                ComponentActivity._init_$lambda$3(this.f21866a, rVar, aVar);
            }
        });
        getLifecycle().a(new a());
        dVar.a();
        i0.b(this);
        if (Build.VERSION.SDK_INT <= 23) {
            getLifecycle().a(new e.m(this));
        }
        getSavedStateRegistry().c(ACTIVITY_RESULT_TAG, new y1.c.b() { // from class: e.f
            @Override // y1.c.b
            public final Bundle a() {
                return ComponentActivity._init_$lambda$4(this.f21867a);
            }
        });
        addOnContextAvailableListener(new f.b() { // from class: e.g
            @Override // f.b
            public final void a(ComponentActivity componentActivity) {
                ComponentActivity._init_$lambda$5(this.f21868a, componentActivity);
            }
        });
        this.defaultViewModelProviderFactory$delegate = new cc.n(new h());
        this.onBackPressedDispatcher$delegate = new cc.n(new j());
    }

    public ComponentActivity(int i10) {
        this();
        this.contentLayoutId = i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _init_$lambda$2(ComponentActivity componentActivity, androidx.lifecycle.r rVar, k.a aVar) {
        Window window;
        View viewPeekDecorView;
        if (aVar != k.a.ON_STOP || (window = componentActivity.getWindow()) == null || (viewPeekDecorView = window.peekDecorView()) == null) {
            return;
        }
        viewPeekDecorView.cancelPendingInputEvents();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _init_$lambda$3(ComponentActivity componentActivity, androidx.lifecycle.r rVar, k.a aVar) {
        if (aVar == k.a.ON_DESTROY) {
            componentActivity.contextAwareHelper.f22629b = null;
            if (!componentActivity.isChangingConfigurations()) {
                componentActivity.getViewModelStore().a();
            }
            componentActivity.reportFullyDrawnExecutor.k();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Bundle _init_$lambda$4(ComponentActivity componentActivity) {
        Bundle bundle = new Bundle();
        g.d dVar = componentActivity.activityResultRegistry;
        dVar.getClass();
        LinkedHashMap linkedHashMap = dVar.f23041b;
        bundle.putIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS", new ArrayList<>(linkedHashMap.values()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS", new ArrayList<>(linkedHashMap.keySet()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS", new ArrayList<>(dVar.f23043d));
        bundle.putBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT", new Bundle(dVar.f23046g));
        return bundle;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _init_$lambda$5(ComponentActivity componentActivity, Context context) {
        Bundle bundleA = componentActivity.getSavedStateRegistry().a(ACTIVITY_RESULT_TAG);
        if (bundleA != null) {
            g.d dVar = componentActivity.activityResultRegistry;
            LinkedHashMap linkedHashMap = dVar.f23041b;
            LinkedHashMap linkedHashMap2 = dVar.f23040a;
            Bundle bundle = dVar.f23046g;
            ArrayList<Integer> integerArrayList = bundleA.getIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS");
            ArrayList<String> stringArrayList = bundleA.getStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS");
            if (stringArrayList == null || integerArrayList == null) {
                return;
            }
            ArrayList<String> stringArrayList2 = bundleA.getStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS");
            if (stringArrayList2 != null) {
                dVar.f23043d.addAll(stringArrayList2);
            }
            Bundle bundle2 = bundleA.getBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT");
            if (bundle2 != null) {
                bundle.putAll(bundle2);
            }
            int size = stringArrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                String str = stringArrayList.get(i10);
                if (linkedHashMap.containsKey(str)) {
                    Integer num = (Integer) linkedHashMap.remove(str);
                    if (bundle.containsKey(str)) {
                        continue;
                    } else {
                        if ((linkedHashMap2 instanceof qc.a) && !(linkedHashMap2 instanceof qc.d)) {
                            d0.d(linkedHashMap2, "kotlin.collections.MutableMap");
                            throw null;
                        }
                        linkedHashMap2.remove(num);
                    }
                }
                int iIntValue = integerArrayList.get(i10).intValue();
                String str2 = stringArrayList.get(i10);
                linkedHashMap2.put(Integer.valueOf(iIntValue), str2);
                dVar.f23041b.put(str2, Integer.valueOf(iIntValue));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addObserverForBackInvoker(final e.u uVar) {
        getLifecycle().a(new p(this) { // from class: e.h

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ ComponentActivity f21870b;

            {
                this.f21870b = this;
            }

            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar, androidx.lifecycle.k.a aVar) {
                ComponentActivity.addObserverForBackInvoker$lambda$7(uVar, this.f21870b, rVar, aVar);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addObserverForBackInvoker$lambda$7(e.u uVar, ComponentActivity componentActivity, androidx.lifecycle.r rVar, k.a aVar) {
        if (aVar == k.a.ON_CREATE) {
            uVar.f21907e = b.f1239a.a(componentActivity);
            uVar.d(uVar.f21909g);
        }
    }

    private final e createFullyDrawnExecutor() {
        return new f();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void ensureViewModelStore() {
        if (this._viewModelStore == null) {
            d dVar = (d) getLastNonConfigurationInstance();
            if (dVar != null) {
                this._viewModelStore = dVar.f1241b;
            }
            if (this._viewModelStore == null) {
                this._viewModelStore = new w0();
            }
        }
    }

    public static /* synthetic */ void getOnBackPressedDispatcher$annotations() {
    }

    private static /* synthetic */ void getSavedStateRegistryController$annotations() {
    }

    @Override // android.app.Activity
    public void addContentView(View view, ViewGroup.LayoutParams layoutParams) {
        initializeViewTreeOwners();
        this.reportFullyDrawnExecutor.l(getWindow().getDecorView());
        super.addContentView(view, layoutParams);
    }

    @Override // t0.i
    public void addMenuProvider(t0.n nVar) {
        l lVar = this.menuHostHelper;
        lVar.f33931b.add(nVar);
        lVar.f33930a.run();
    }

    public void addMenuProvider(final t0.n nVar, androidx.lifecycle.r rVar) {
        final l lVar = this.menuHostHelper;
        lVar.f33931b.add(nVar);
        lVar.f33930a.run();
        k lifecycle = rVar.getLifecycle();
        HashMap map = lVar.f33932c;
        l.a aVar = (l.a) map.remove(nVar);
        if (aVar != null) {
            aVar.f33933a.c(aVar.f33934b);
            aVar.f33934b = null;
        }
        map.put(nVar, new l.a(lifecycle, new p() { // from class: t0.k
            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar2, androidx.lifecycle.k.a aVar2) {
                androidx.lifecycle.k.a aVar3 = androidx.lifecycle.k.a.ON_DESTROY;
                l lVar2 = lVar;
                if (aVar2 == aVar3) {
                    lVar2.a(nVar);
                } else {
                    lVar2.getClass();
                }
            }
        }));
    }

    @SuppressLint({"LambdaLast"})
    public void addMenuProvider(final t0.n nVar, androidx.lifecycle.r rVar, final k.b bVar) {
        final l lVar = this.menuHostHelper;
        lVar.getClass();
        k lifecycle = rVar.getLifecycle();
        HashMap map = lVar.f33932c;
        l.a aVar = (l.a) map.remove(nVar);
        if (aVar != null) {
            aVar.f33933a.c(aVar.f33934b);
            aVar.f33934b = null;
        }
        map.put(nVar, new l.a(lifecycle, new p() { // from class: t0.j
            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar2, androidx.lifecycle.k.a aVar2) {
                androidx.lifecycle.k.a aVar3;
                l lVar2 = lVar;
                lVar2.getClass();
                Runnable runnable = lVar2.f33930a;
                CopyOnWriteArrayList<n> copyOnWriteArrayList = lVar2.f33931b;
                androidx.lifecycle.k.a.Companion.getClass();
                androidx.lifecycle.k.b bVar2 = bVar;
                int iOrdinal = bVar2.ordinal();
                androidx.lifecycle.k.a aVar4 = null;
                if (iOrdinal == 2) {
                    aVar3 = androidx.lifecycle.k.a.ON_CREATE;
                } else if (iOrdinal != 3) {
                    aVar3 = iOrdinal != 4 ? null : androidx.lifecycle.k.a.ON_RESUME;
                } else {
                    aVar3 = androidx.lifecycle.k.a.ON_START;
                }
                n nVar2 = nVar;
                if (aVar2 == aVar3) {
                    copyOnWriteArrayList.add(nVar2);
                    runnable.run();
                    return;
                }
                androidx.lifecycle.k.a aVar5 = androidx.lifecycle.k.a.ON_DESTROY;
                if (aVar2 == aVar5) {
                    lVar2.a(nVar2);
                    return;
                }
                int iOrdinal2 = bVar2.ordinal();
                if (iOrdinal2 == 2) {
                    aVar4 = aVar5;
                } else if (iOrdinal2 == 3) {
                    aVar4 = androidx.lifecycle.k.a.ON_STOP;
                } else if (iOrdinal2 == 4) {
                    aVar4 = androidx.lifecycle.k.a.ON_PAUSE;
                }
                if (aVar2 == aVar4) {
                    copyOnWriteArrayList.remove(nVar2);
                    runnable.run();
                }
            }
        }));
    }

    @Override // j0.b
    public final void addOnConfigurationChangedListener(s0.b<Configuration> bVar) {
        this.onConfigurationChangedListeners.add(bVar);
    }

    public final void addOnContextAvailableListener(f.b bVar) {
        f.a aVar = this.contextAwareHelper;
        ComponentActivity componentActivity = aVar.f22629b;
        if (componentActivity != null) {
            bVar.a(componentActivity);
        }
        aVar.f22628a.add(bVar);
    }

    @Override // h0.r
    public final void addOnMultiWindowModeChangedListener(s0.b<h0.i> bVar) {
        this.onMultiWindowModeChangedListeners.add(bVar);
    }

    public final void addOnNewIntentListener(s0.b<Intent> bVar) {
        this.onNewIntentListeners.add(bVar);
    }

    @Override // h0.s
    public final void addOnPictureInPictureModeChangedListener(s0.b<u> bVar) {
        this.onPictureInPictureModeChangedListeners.add(bVar);
    }

    @Override // j0.c
    public final void addOnTrimMemoryListener(s0.b<Integer> bVar) {
        this.onTrimMemoryListeners.add(bVar);
    }

    public final void addOnUserLeaveHintListener(Runnable runnable) {
        this.onUserLeaveHintListeners.add(runnable);
    }

    @Override // g.h
    public final g.d getActivityResultRegistry() {
        return this.activityResultRegistry;
    }

    @Override // androidx.lifecycle.h
    public m1.a getDefaultViewModelCreationExtras() {
        m1.b bVar = new m1.b(0);
        if (getApplication() != null) {
            bVar.a(q0.f2985a, getApplication());
        }
        bVar.a(i0.f2944a, this);
        bVar.a(i0.f2945b, this);
        Intent intent = getIntent();
        Bundle extras = intent != null ? intent.getExtras() : null;
        if (extras != null) {
            bVar.a(i0.f2946c, extras);
        }
        return bVar;
    }

    public s0 getDefaultViewModelProviderFactory() {
        return (s0) this.defaultViewModelProviderFactory$delegate.getValue();
    }

    public e.l getFullyDrawnReporter() {
        return (e.l) this.fullyDrawnReporter$delegate.getValue();
    }

    public Object getLastCustomNonConfigurationInstance() {
        d dVar = (d) getLastNonConfigurationInstance();
        if (dVar != null) {
            return dVar.f1240a;
        }
        return null;
    }

    @Override // androidx.core.app.ComponentActivity, androidx.lifecycle.r
    public k getLifecycle() {
        return super.getLifecycle();
    }

    @Override // e.x
    public final e.u getOnBackPressedDispatcher() {
        return (e.u) this.onBackPressedDispatcher$delegate.getValue();
    }

    @Override // y1.e
    public final y1.c getSavedStateRegistry() {
        return this.savedStateRegistryController.f36991b;
    }

    @Override // androidx.lifecycle.x0
    public w0 getViewModelStore() {
        if (getApplication() == null) {
            throw new IllegalStateException("Your activity is not yet attached to the Application instance. You can't request ViewModel before onCreate call.");
        }
        ensureViewModelStore();
        return this._viewModelStore;
    }

    public void initializeViewTreeOwners() {
        getWindow().getDecorView().setTag(R.id.view_tree_lifecycle_owner, this);
        getWindow().getDecorView().setTag(R.id.view_tree_view_model_store_owner, this);
        getWindow().getDecorView().setTag(R.id.view_tree_saved_state_registry_owner, this);
        getWindow().getDecorView().setTag(R.id.view_tree_on_back_pressed_dispatcher_owner, this);
        getWindow().getDecorView().setTag(R.id.report_drawn, this);
    }

    public void invalidateMenu() {
        invalidateOptionsMenu();
    }

    @Override // android.app.Activity
    public void onActivityResult(int i10, int i11, Intent intent) {
        if (this.activityResultRegistry.a(i10, i11, intent)) {
            return;
        }
        super.onActivityResult(i10, i11, intent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        getOnBackPressedDispatcher().c();
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        Iterator<s0.b<Configuration>> it = this.onConfigurationChangedListeners.iterator();
        while (it.hasNext()) {
            it.next().accept(configuration);
        }
    }

    @Override // androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        this.savedStateRegistryController.b(bundle);
        f.a aVar = this.contextAwareHelper;
        aVar.f22629b = this;
        Iterator it = aVar.f22628a.iterator();
        while (it.hasNext()) {
            ((f.b) it.next()).a(this);
        }
        super.onCreate(bundle);
        int i10 = androidx.lifecycle.d0.f2928b;
        androidx.lifecycle.d0.a.b(this);
        int i11 = this.contentLayoutId;
        if (i11 != 0) {
            setContentView(i11);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onCreatePanelMenu(int i10, Menu menu) {
        if (i10 != 0) {
            return true;
        }
        super.onCreatePanelMenu(i10, menu);
        l lVar = this.menuHostHelper;
        MenuInflater menuInflater = getMenuInflater();
        Iterator<t0.n> it = lVar.f33931b.iterator();
        while (it.hasNext()) {
            it.next().d(menu, menuInflater);
        }
        return true;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onMenuItemSelected(int i10, MenuItem menuItem) {
        if (super.onMenuItemSelected(i10, menuItem)) {
            return true;
        }
        if (i10 == 0) {
            Iterator<t0.n> it = this.menuHostHelper.f33931b.iterator();
            while (it.hasNext()) {
                if (it.next().c(menuItem)) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z10) {
        if (this.dispatchingOnMultiWindowModeChanged) {
            return;
        }
        Iterator<s0.b<h0.i>> it = this.onMultiWindowModeChangedListeners.iterator();
        while (it.hasNext()) {
            it.next().accept(new h0.i(z10));
        }
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z10, Configuration configuration) {
        this.dispatchingOnMultiWindowModeChanged = true;
        try {
            super.onMultiWindowModeChanged(z10, configuration);
            this.dispatchingOnMultiWindowModeChanged = false;
            Iterator<s0.b<h0.i>> it = this.onMultiWindowModeChangedListeners.iterator();
            while (it.hasNext()) {
                it.next().accept(new h0.i(z10));
            }
        } catch (Throwable th2) {
            this.dispatchingOnMultiWindowModeChanged = false;
            throw th2;
        }
    }

    @Override // android.app.Activity
    public void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        Iterator<s0.b<Intent>> it = this.onNewIntentListeners.iterator();
        while (it.hasNext()) {
            it.next().accept(intent);
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onPanelClosed(int i10, Menu menu) {
        Iterator<t0.n> it = this.menuHostHelper.f33931b.iterator();
        while (it.hasNext()) {
            it.next().a(menu);
        }
        super.onPanelClosed(i10, menu);
    }

    @Override // android.app.Activity
    public void onPictureInPictureModeChanged(boolean z10) {
        if (this.dispatchingOnPictureInPictureModeChanged) {
            return;
        }
        Iterator<s0.b<u>> it = this.onPictureInPictureModeChangedListeners.iterator();
        while (it.hasNext()) {
            it.next().accept(new u(z10));
        }
    }

    @Override // android.app.Activity
    public void onPictureInPictureModeChanged(boolean z10, Configuration configuration) {
        this.dispatchingOnPictureInPictureModeChanged = true;
        try {
            super.onPictureInPictureModeChanged(z10, configuration);
            this.dispatchingOnPictureInPictureModeChanged = false;
            Iterator<s0.b<u>> it = this.onPictureInPictureModeChangedListeners.iterator();
            while (it.hasNext()) {
                it.next().accept(new u(z10));
            }
        } catch (Throwable th2) {
            this.dispatchingOnPictureInPictureModeChanged = false;
            throw th2;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onPreparePanel(int i10, View view, Menu menu) {
        if (i10 != 0) {
            return true;
        }
        super.onPreparePanel(i10, view, menu);
        Iterator<t0.n> it = this.menuHostHelper.f33931b.iterator();
        while (it.hasNext()) {
            it.next().b(menu);
        }
        return true;
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i10, String[] strArr, int[] iArr) {
        if (this.activityResultRegistry.a(i10, -1, new Intent().putExtra("androidx.activity.result.contract.extra.PERMISSIONS", strArr).putExtra("androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS", iArr)) || Build.VERSION.SDK_INT < 23) {
            return;
        }
        super.onRequestPermissionsResult(i10, strArr, iArr);
    }

    public Object onRetainCustomNonConfigurationInstance() {
        return null;
    }

    @Override // android.app.Activity
    public final Object onRetainNonConfigurationInstance() {
        d dVar;
        Object objOnRetainCustomNonConfigurationInstance = onRetainCustomNonConfigurationInstance();
        w0 w0Var = this._viewModelStore;
        if (w0Var == null && (dVar = (d) getLastNonConfigurationInstance()) != null) {
            w0Var = dVar.f1241b;
        }
        if (w0Var == null && objOnRetainCustomNonConfigurationInstance == null) {
            return null;
        }
        d dVar2 = new d();
        dVar2.f1240a = objOnRetainCustomNonConfigurationInstance;
        dVar2.f1241b = w0Var;
        return dVar2;
    }

    @Override // androidx.core.app.ComponentActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        if (getLifecycle() instanceof t) {
            t tVar = (t) getLifecycle();
            tVar.e("setCurrentState");
            tVar.g(k.b.f2958c);
        }
        super.onSaveInstanceState(bundle);
        this.savedStateRegistryController.c(bundle);
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int i10) {
        super.onTrimMemory(i10);
        Iterator<s0.b<Integer>> it = this.onTrimMemoryListeners.iterator();
        while (it.hasNext()) {
            it.next().accept(Integer.valueOf(i10));
        }
    }

    @Override // android.app.Activity
    public void onUserLeaveHint() {
        super.onUserLeaveHint();
        Iterator<Runnable> it = this.onUserLeaveHintListeners.iterator();
        while (it.hasNext()) {
            it.next().run();
        }
    }

    public Context peekAvailableContext() {
        return this.contextAwareHelper.f22629b;
    }

    public final <I, O> g.b<I> registerForActivityResult(h.a<I, O> aVar, g.a<O> aVar2) {
        return registerForActivityResult(aVar, this.activityResultRegistry, aVar2);
    }

    public final <I, O> g.b<I> registerForActivityResult(final h.a<I, O> aVar, final g.d dVar, final g.a<O> aVar2) {
        final String str = "activity_rq#" + this.nextLocalRequestCode.getAndIncrement();
        LinkedHashMap linkedHashMap = dVar.f23042c;
        k lifecycle = getLifecycle();
        if (lifecycle.b().a(k.b.f2959d)) {
            throw new IllegalStateException(("LifecycleOwner " + this + " is attempting to register while current state is " + lifecycle.b() + ". LifecycleOwners must call register before they are STARTED.").toString());
        }
        dVar.d(str);
        g.d.b bVar = (g.d.b) linkedHashMap.get(str);
        if (bVar == null) {
            bVar = new g.d.b(lifecycle);
        }
        p pVar = new p() { // from class: g.c
            @Override // androidx.lifecycle.p
            public final void onStateChanged(androidx.lifecycle.r rVar, k.a aVar3) {
                d dVar2 = dVar;
                LinkedHashMap linkedHashMap2 = dVar2.f23044e;
                k.a aVar4 = k.a.ON_START;
                String str2 = str;
                if (aVar4 != aVar3) {
                    if (k.a.ON_STOP == aVar3) {
                        linkedHashMap2.remove(str2);
                        return;
                    } else {
                        if (k.a.ON_DESTROY == aVar3) {
                            dVar2.e(str2);
                            return;
                        }
                        return;
                    }
                }
                Bundle bundle = dVar2.f23046g;
                LinkedHashMap linkedHashMap3 = dVar2.f23045f;
                h.a aVar5 = aVar;
                a aVar6 = aVar2;
                linkedHashMap2.put(str2, new d.a(aVar5, aVar6));
                if (linkedHashMap3.containsKey(str2)) {
                    Object obj = linkedHashMap3.get(str2);
                    linkedHashMap3.remove(str2);
                    aVar6.a(obj);
                }
                ActivityResult activityResult = (ActivityResult) p0.b.a(bundle, str2);
                if (activityResult != null) {
                    bundle.remove(str2);
                    aVar6.a(aVar5.c(activityResult.f1251a, activityResult.f1252b));
                }
            }
        };
        bVar.f23049a.a(pVar);
        bVar.f23050b.add(pVar);
        linkedHashMap.put(str, bVar);
        return new g.f(dVar, str, aVar);
    }

    @Override // t0.i
    public void removeMenuProvider(t0.n nVar) {
        this.menuHostHelper.a(nVar);
    }

    @Override // j0.b
    public final void removeOnConfigurationChangedListener(s0.b<Configuration> bVar) {
        this.onConfigurationChangedListeners.remove(bVar);
    }

    public final void removeOnContextAvailableListener(f.b bVar) {
        this.contextAwareHelper.f22628a.remove(bVar);
    }

    @Override // h0.r
    public final void removeOnMultiWindowModeChangedListener(s0.b<h0.i> bVar) {
        this.onMultiWindowModeChangedListeners.remove(bVar);
    }

    public final void removeOnNewIntentListener(s0.b<Intent> bVar) {
        this.onNewIntentListeners.remove(bVar);
    }

    @Override // h0.s
    public final void removeOnPictureInPictureModeChangedListener(s0.b<u> bVar) {
        this.onPictureInPictureModeChangedListeners.remove(bVar);
    }

    @Override // j0.c
    public final void removeOnTrimMemoryListener(s0.b<Integer> bVar) {
        this.onTrimMemoryListeners.remove(bVar);
    }

    public final void removeOnUserLeaveHintListener(Runnable runnable) {
        this.onUserLeaveHintListeners.remove(runnable);
    }

    @Override // android.app.Activity
    public void reportFullyDrawn() {
        try {
            if (c2.a.b()) {
                c2.a.a("reportFullyDrawn() for ComponentActivity");
            }
            super.reportFullyDrawn();
            e.l fullyDrawnReporter = getFullyDrawnReporter();
            synchronized (fullyDrawnReporter.f21881b) {
                try {
                    fullyDrawnReporter.f21882c = true;
                    ArrayList arrayList = fullyDrawnReporter.f21883d;
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        ((pc.a) obj).invoke();
                    }
                    fullyDrawnReporter.f21883d.clear();
                    cc.r rVar = cc.r.f5602a;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            Trace.endSection();
        } catch (Throwable th3) {
            Trace.endSection();
            throw th3;
        }
    }

    @Override // android.app.Activity
    public void setContentView(int i10) {
        initializeViewTreeOwners();
        this.reportFullyDrawnExecutor.l(getWindow().getDecorView());
        super.setContentView(i10);
    }

    @Override // android.app.Activity
    public void setContentView(View view) {
        initializeViewTreeOwners();
        this.reportFullyDrawnExecutor.l(getWindow().getDecorView());
        super.setContentView(view);
    }

    @Override // android.app.Activity
    public void setContentView(View view, ViewGroup.LayoutParams layoutParams) {
        initializeViewTreeOwners();
        this.reportFullyDrawnExecutor.l(getWindow().getDecorView());
        super.setContentView(view, layoutParams);
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10) {
        super.startActivityForResult(intent, i10);
    }

    @Override // android.app.Activity
    public void startActivityForResult(Intent intent, int i10, Bundle bundle) {
        super.startActivityForResult(intent, i10, bundle);
    }

    @Override // android.app.Activity
    public void startIntentSenderForResult(IntentSender intentSender, int i10, Intent intent, int i11, int i12, int i13) throws IntentSender.SendIntentException {
        super.startIntentSenderForResult(intentSender, i10, intent, i11, i12, i13);
    }

    @Override // android.app.Activity
    public void startIntentSenderForResult(IntentSender intentSender, int i10, Intent intent, int i11, int i12, int i13, Bundle bundle) throws IntentSender.SendIntentException {
        super.startIntentSenderForResult(intentSender, i10, intent, i11, i12, i13, bundle);
    }
}
