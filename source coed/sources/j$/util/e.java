package j$.util;

import java.util.Arrays;
import java.util.Iterator;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import java.util.Optional;
import java.util.OptionalDouble;
import java.util.OptionalInt;
import java.util.OptionalLong;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;
import java.util.function.IntConsumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public abstract /* synthetic */ class e {
    public static void a(v0 v0Var, Consumer consumer) {
        if (consumer instanceof DoubleConsumer) {
            v0Var.forEachRemaining((DoubleConsumer) consumer);
        } else {
            if (v1.f25430a) {
                v1.a(v0Var.getClass(), "{0} calling Spliterator.OfDouble.forEachRemaining((DoubleConsumer) action::accept)");
                throw null;
            }
            Objects.requireNonNull(consumer);
            v0Var.forEachRemaining((DoubleConsumer) new f0(consumer, 0));
        }
    }

    public static void b(y0 y0Var, Consumer consumer) {
        if (consumer instanceof IntConsumer) {
            y0Var.forEachRemaining((IntConsumer) consumer);
        } else {
            if (v1.f25430a) {
                v1.a(y0Var.getClass(), "{0} calling Spliterator.OfInt.forEachRemaining((IntConsumer) action::accept)");
                throw null;
            }
            Objects.requireNonNull(consumer);
            y0Var.forEachRemaining((IntConsumer) new j0(consumer, 0));
        }
    }

    public static void c(b1 b1Var, Consumer consumer) {
        if (consumer instanceof LongConsumer) {
            b1Var.forEachRemaining((LongConsumer) consumer);
        } else {
            if (v1.f25430a) {
                v1.a(b1Var.getClass(), "{0} calling Spliterator.OfLong.forEachRemaining((LongConsumer) action::accept)");
                throw null;
            }
            Objects.requireNonNull(consumer);
            b1Var.forEachRemaining((LongConsumer) new n0(consumer, 0));
        }
    }

    public static long d(Spliterator spliterator) {
        if ((spliterator.characteristics() & 64) == 0) {
            return -1L;
        }
        return spliterator.estimateSize();
    }

    public static boolean e(Spliterator spliterator, int i10) {
        return (spliterator.characteristics() & i10) == i10;
    }

    public static boolean f(v0 v0Var, Consumer consumer) {
        if (consumer instanceof DoubleConsumer) {
            return v0Var.tryAdvance((DoubleConsumer) consumer);
        }
        if (v1.f25430a) {
            v1.a(v0Var.getClass(), "{0} calling Spliterator.OfDouble.tryAdvance((DoubleConsumer) action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        return v0Var.tryAdvance((DoubleConsumer) new f0(consumer, 0));
    }

    public static boolean g(y0 y0Var, Consumer consumer) {
        if (consumer instanceof IntConsumer) {
            return y0Var.tryAdvance((IntConsumer) consumer);
        }
        if (v1.f25430a) {
            v1.a(y0Var.getClass(), "{0} calling Spliterator.OfInt.tryAdvance((IntConsumer) action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        return y0Var.tryAdvance((IntConsumer) new j0(consumer, 0));
    }

    public static boolean h(b1 b1Var, Consumer consumer) {
        if (consumer instanceof LongConsumer) {
            return b1Var.tryAdvance((LongConsumer) consumer);
        }
        if (v1.f25430a) {
            v1.a(b1Var.getClass(), "{0} calling Spliterator.OfLong.tryAdvance((LongConsumer) action::accept)");
            throw null;
        }
        Objects.requireNonNull(consumer);
        return b1Var.tryAdvance((LongConsumer) new n0(consumer, 0));
    }

    public static b0 i(Optional optional) {
        if (optional == null) {
            return null;
        }
        return optional.isPresent() ? new b0(optional.get()) : b0.f24848b;
    }

    public static c0 j(OptionalDouble optionalDouble) {
        if (optionalDouble == null) {
            return null;
        }
        return optionalDouble.isPresent() ? new c0(optionalDouble.getAsDouble()) : c0.f24852c;
    }

    public static d0 k(OptionalInt optionalInt) {
        if (optionalInt == null) {
            return null;
        }
        return optionalInt.isPresent() ? new d0(optionalInt.getAsInt()) : d0.f24930c;
    }

    public static e0 l(OptionalLong optionalLong) {
        if (optionalLong == null) {
            return null;
        }
        return optionalLong.isPresent() ? new e0(optionalLong.getAsLong()) : e0.f24934c;
    }

    public static Optional m(b0 b0Var) {
        if (b0Var == null) {
            return null;
        }
        Object obj = b0Var.f24849a;
        if (obj == null) {
            return Optional.empty();
        }
        if (obj != null) {
            return Optional.of(obj);
        }
        throw new NoSuchElementException("No value present");
    }

    public static OptionalDouble n(c0 c0Var) {
        if (c0Var == null) {
            return null;
        }
        boolean z10 = c0Var.f24853a;
        if (!z10) {
            return OptionalDouble.empty();
        }
        if (z10) {
            return OptionalDouble.of(c0Var.f24854b);
        }
        throw new NoSuchElementException("No value present");
    }

    public static OptionalInt o(d0 d0Var) {
        if (d0Var == null) {
            return null;
        }
        boolean z10 = d0Var.f24931a;
        if (!z10) {
            return OptionalInt.empty();
        }
        if (z10) {
            return OptionalInt.of(d0Var.f24932b);
        }
        throw new NoSuchElementException("No value present");
    }

    public static OptionalLong p(e0 e0Var) {
        if (e0Var == null) {
            return null;
        }
        boolean z10 = e0Var.f24935a;
        if (!z10) {
            return OptionalLong.empty();
        }
        if (z10) {
            return OptionalLong.of(e0Var.f24936b);
        }
        throw new NoSuchElementException("No value present");
    }

    public static void q(Iterator it, Consumer consumer) {
        if (it instanceof z) {
            ((z) it).forEachRemaining(consumer);
            return;
        }
        Objects.requireNonNull(consumer);
        while (it.hasNext()) {
            consumer.accept(it.next());
        }
    }

    public static void r(java.util.List list, java.util.Comparator comparator) {
        if (list instanceof List) {
            ((List) list).sort(comparator);
            return;
        }
        Object[] array = list.toArray();
        Arrays.sort(array, comparator);
        ListIterator listIterator = list.listIterator();
        for (Object obj : array) {
            listIterator.next();
            listIterator.set(obj);
        }
    }

    public static /* synthetic */ java.util.Comparator s(java.util.Comparator comparator, java.util.Comparator comparator2) {
        return comparator instanceof Comparator ? ((Comparator) comparator).thenComparing(comparator2) : Comparator.CC.$default$thenComparing(comparator, comparator2);
    }

    public int characteristics() {
        return 16448;
    }

    public long estimateSize() {
        return 0L;
    }

    public void forEachRemaining(Object obj) {
        Objects.requireNonNull(obj);
    }

    public boolean tryAdvance(Object obj) {
        Objects.requireNonNull(obj);
        return false;
    }

    public Spliterator trySplit() {
        return null;
    }
}
