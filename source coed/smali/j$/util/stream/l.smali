###### Class j$.util.stream.l (j$.util.stream.l)
.class public final Lj$/util/stream/l;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/Collector;


# instance fields
.field public final a:Ljava/util/function/Supplier;

.field public final b:Ljava/util/function/BiConsumer;

.field public final c:Ljava/util/function/BinaryOperator;

.field public final d:Lj$/time/format/b;

.field public final e:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/util/function/Supplier;Ljava/util/function/BiConsumer;Ljava/util/function/BinaryOperator;Ljava/util/Set;)V
    .registers 7

    sget-object v0, Lj$/util/stream/Collectors;->a:Ljava/util/Set;

    new-instance v0, Lj$/time/format/b;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lj$/time/format/b;-><init>(I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/l;->a:Ljava/util/function/Supplier;

    iput-object p2, p0, Lj$/util/stream/l;->b:Ljava/util/function/BiConsumer;

    iput-object p3, p0, Lj$/util/stream/l;->c:Ljava/util/function/BinaryOperator;

    iput-object v0, p0, Lj$/util/stream/l;->d:Lj$/time/format/b;

    iput-object p4, p0, Lj$/util/stream/l;->e:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final accumulator()Ljava/util/function/BiConsumer;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/l;->b:Ljava/util/function/BiConsumer;

    return-object v0
.end method

.method public final characteristics()Ljava/util/Set;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/l;->e:Ljava/util/Set;

    return-object v0
.end method

.method public final combiner()Ljava/util/function/BinaryOperator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/l;->c:Ljava/util/function/BinaryOperator;

    return-object v0
.end method

.method public final finisher()Ljava/util/function/Function;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/l;->d:Lj$/time/format/b;

    return-object v0
.end method

.method public final supplier()Ljava/util/function/Supplier;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/l;->a:Ljava/util/function/Supplier;

    return-object v0
.end method
