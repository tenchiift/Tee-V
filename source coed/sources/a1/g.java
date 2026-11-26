package a1;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.datastore.core.DataMigrationInitializer$Companion$runMigrations$2", f = "DataMigrationInitializer.kt", l = {44, 46}, m = "invokeSuspend")
public final class g extends ic.i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Iterator f176a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public d f177b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f178c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f179d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f180e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ List<d<Object>> f181f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ ArrayList f182g;

    @ic.e(c = "androidx.datastore.core.DataMigrationInitializer$Companion$runMigrations$2$1$1", f = "DataMigrationInitializer.kt", l = {45}, m = "invokeSuspend")
    public static final class a extends ic.i implements pc.l<gc.d<? super cc.r>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f183a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ d<Object> f184b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(d<Object> dVar, gc.d<? super a> dVar2) {
            super(1, dVar2);
            this.f184b = dVar;
        }

        @Override // ic.a
        public final gc.d<cc.r> create(gc.d<?> dVar) {
            return new a(this.f184b, dVar);
        }

        @Override // pc.l
        public final Object invoke(Object obj) {
            return ((a) create((gc.d) obj)).invokeSuspend(cc.r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f183a;
            if (i10 == 0) {
                cc.l.a(obj);
                this.f183a = 1;
                Object objCleanUp = this.f184b.cleanUp(this);
                hc.a aVar = hc.a.f23978a;
                if (objCleanUp == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
            }
            return cc.r.f5602a;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(List list, ArrayList arrayList, gc.d dVar) {
        super(2, dVar);
        this.f181f = list;
        this.f182g = arrayList;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        g gVar = new g(this.f181f, this.f182g, dVar);
        gVar.f180e = obj;
        return gVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create(obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0044  */
    /* JADX WARN: Code duplicated, block: B:16:0x005b  */
    /* JADX WARN: Code duplicated, block: B:19:0x0068  */
    /* JADX WARN: Code duplicated, block: B:22:0x0082  */
    /* JADX WARN: Code duplicated, block: B:23:0x0084  */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // ic.a
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            r9 = this;
            int r0 = r9.f179d
            r1 = 2
            r2 = 1
            hc.a r3 = hc.a.f23978a
            if (r0 == 0) goto L2f
            if (r0 == r2) goto L1e
            if (r0 != r1) goto L16
            java.util.Iterator r0 = r9.f176a
            java.lang.Object r4 = r9.f180e
            java.util.List r4 = (java.util.List) r4
            cc.l.a(r10)
            goto L3e
        L16:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r0)
            throw r10
        L1e:
            java.lang.Object r0 = r9.f178c
            a1.d r4 = r9.f177b
            java.util.Iterator r5 = r9.f176a
            java.lang.Object r6 = r9.f180e
            java.util.List r6 = (java.util.List) r6
            cc.l.a(r10)
            r8 = r6
            r6 = r4
            r4 = r8
            goto L60
        L2f:
            cc.l.a(r10)
            java.lang.Object r10 = r9.f180e
            java.util.List<a1.d<java.lang.Object>> r0 = r9.f181f
            java.lang.Iterable r0 = (java.lang.Iterable) r0
            java.util.Iterator r0 = r0.iterator()
            java.util.ArrayList r4 = r9.f182g
        L3e:
            boolean r5 = r0.hasNext()
            if (r5 == 0) goto L86
            java.lang.Object r5 = r0.next()
            a1.d r5 = (a1.d) r5
            r9.f180e = r4
            r9.f176a = r0
            r9.f177b = r5
            r9.f178c = r10
            r9.f179d = r2
            java.lang.Object r6 = r5.shouldMigrate(r10, r9)
            if (r6 != r3) goto L5b
            goto L81
        L5b:
            r8 = r0
            r0 = r10
            r10 = r6
            r6 = r5
            r5 = r8
        L60:
            java.lang.Boolean r10 = (java.lang.Boolean) r10
            boolean r10 = r10.booleanValue()
            if (r10 == 0) goto L84
            a1.g$a r10 = new a1.g$a
            r7 = 0
            r10.<init>(r6, r7)
            r4.add(r10)
            r9.f180e = r4
            r9.f176a = r5
            r9.f177b = r7
            r9.f178c = r7
            r9.f179d = r1
            java.lang.Object r10 = r6.migrate(r0, r9)
            if (r10 != r3) goto L82
        L81:
            return r3
        L82:
            r0 = r5
            goto L3e
        L84:
            r10 = r0
            goto L82
        L86:
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: a1.g.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
