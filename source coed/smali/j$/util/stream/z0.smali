###### Class j$.util.stream.z0 (j$.util.stream.z0)
.class public abstract Lj$/util/stream/z0;
.super Lj$/util/stream/b1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lj$/util/stream/b1;

    return-void
.end method


# virtual methods
.method public final P0()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final parallel()Lj$/util/stream/IntStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/a;->h:Lj$/util/stream/a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lj$/util/stream/a;->r:Z

    return-object p0
.end method

.method public final sequential()Lj$/util/stream/IntStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/a;->h:Lj$/util/stream/a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lj$/util/stream/a;->r:Z

    return-object p0
.end method

.method public final bridge synthetic spliterator()Lj$/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/b1;->spliterator()Lj$/util/y0;

    move-result-object v0

    return-object v0
.end method

.method public final unordered()Lj$/util/stream/g;
    .registers 4

    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p0, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-nez v0, :cond_b

    return-object p0

    :cond_b
    new-instance v0, Lj$/util/stream/u;

    sget v1, Lj$/util/stream/z6;->r:I

    const/4 v2, 0x2

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/u;-><init>(Lj$/util/stream/a;II)V

    return-object v0
.end method
