###### Class j$.util.stream.d5 (j$.util.stream.d5)
.class public abstract Lj$/util/stream/d5;
.super Lj$/util/stream/e5;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lj$/util/stream/e5;

    return-void
.end method


# virtual methods
.method public final P0()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final unordered()Lj$/util/stream/g;
    .registers 3

    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p0, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-nez v0, :cond_b

    return-object p0

    :cond_b
    new-instance v0, Lj$/util/stream/a5;

    sget v1, Lj$/util/stream/z6;->r:I

    invoke-direct {v0, p0, v1}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-object v0
.end method
