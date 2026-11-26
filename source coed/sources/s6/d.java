package s6;

import c5.y;
import d7.j0;
import e8.m;
import java.util.ArrayDeque;
import java.util.PriorityQueue;
import r6.e;
import r6.f;
import r6.h;
import r6.i;

/* JADX INFO: loaded from: classes.dex */
public abstract class d implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayDeque<a> f32618a = new ArrayDeque<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayDeque<i> f32619b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final PriorityQueue<a> f32620c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f32621d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f32622e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f32623f;

    public static final class a extends h implements Comparable<a> {
        public long j;

        @Override // java.lang.Comparable
        public final int compareTo(a aVar) {
            a aVar2 = aVar;
            if (g(4) != aVar2.g(4)) {
                return g(4) ? 1 : -1;
            }
            long j = this.f22715e - aVar2.f22715e;
            if (j == 0) {
                j = this.j - aVar2.j;
                if (j == 0) {
                    return 0;
                }
            }
            return j > 0 ? 1 : -1;
        }
    }

    public static final class b extends i {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public y f32624f;

        public b() {
            throw null;
        }

        @Override // f5.i
        public final void h() {
            d dVar = (d) this.f32624f.f5340b;
            f();
            dVar.f32619b.add(this);
        }
    }

    public d() {
        for (int i10 = 0; i10 < 10; i10++) {
            this.f32618a.add(new a());
        }
        this.f32619b = new ArrayDeque<>();
        for (int i11 = 0; i11 < 2; i11++) {
            ArrayDeque<i> arrayDeque = this.f32619b;
            y yVar = new y(this, 4);
            b bVar = new b();
            bVar.f32624f = yVar;
            arrayDeque.add(bVar);
        }
        this.f32620c = new PriorityQueue<>();
    }

    @Override // r6.e
    public final void a(long j) {
        this.f32622e = j;
    }

    public abstract m b();

    public abstract void c(a aVar);

    @Override // f5.d
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public i dequeueOutputBuffer() throws f {
        ArrayDeque<i> arrayDeque = this.f32619b;
        if (arrayDeque.isEmpty()) {
            return null;
        }
        while (true) {
            PriorityQueue<a> priorityQueue = this.f32620c;
            if (priorityQueue.isEmpty()) {
                return null;
            }
            a aVarPeek = priorityQueue.peek();
            int i10 = j0.f21513a;
            if (aVarPeek.f22715e > this.f32622e) {
                return null;
            }
            a aVarPoll = priorityQueue.poll();
            boolean zG = aVarPoll.g(4);
            ArrayDeque<a> arrayDeque2 = this.f32618a;
            if (zG) {
                i iVarPollFirst = arrayDeque.pollFirst();
                iVarPollFirst.c(4);
                aVarPoll.f();
                arrayDeque2.add(aVarPoll);
                return iVarPollFirst;
            }
            c(aVarPoll);
            if (e()) {
                m mVarB = b();
                i iVarPollFirst2 = arrayDeque.pollFirst();
                long j = aVarPoll.f22715e;
                iVarPollFirst2.f22724b = j;
                iVarPollFirst2.f32083d = mVarB;
                iVarPollFirst2.f32084e = j;
                aVarPoll.f();
                arrayDeque2.add(aVarPoll);
                return iVarPollFirst2;
            }
            aVarPoll.f();
            arrayDeque2.add(aVarPoll);
        }
    }

    @Override // f5.d
    public final Object dequeueInputBuffer() throws f5.f {
        d7.a.d(this.f32621d == null);
        ArrayDeque<a> arrayDeque = this.f32618a;
        if (arrayDeque.isEmpty()) {
            return null;
        }
        a aVarPollFirst = arrayDeque.pollFirst();
        this.f32621d = aVarPollFirst;
        return aVarPollFirst;
    }

    public abstract boolean e();

    @Override // f5.d
    public void flush() {
        ArrayDeque<a> arrayDeque;
        this.f32623f = 0L;
        this.f32622e = 0L;
        while (true) {
            PriorityQueue<a> priorityQueue = this.f32620c;
            boolean zIsEmpty = priorityQueue.isEmpty();
            arrayDeque = this.f32618a;
            if (zIsEmpty) {
                break;
            }
            a aVarPoll = priorityQueue.poll();
            int i10 = j0.f21513a;
            aVarPoll.f();
            arrayDeque.add(aVarPoll);
        }
        a aVar = this.f32621d;
        if (aVar != null) {
            aVar.f();
            arrayDeque.add(aVar);
            this.f32621d = null;
        }
    }

    @Override // f5.d
    public final void queueInputBuffer(Object obj) throws f5.f {
        h hVar = (h) obj;
        d7.a.b(hVar == this.f32621d);
        a aVar = (a) hVar;
        if (aVar.g(Integer.MIN_VALUE)) {
            aVar.f();
            this.f32618a.add(aVar);
        } else {
            long j = this.f32623f;
            this.f32623f = 1 + j;
            aVar.j = j;
            this.f32620c.add(aVar);
        }
        this.f32621d = null;
    }

    @Override // f5.d
    public void release() {
    }
}
