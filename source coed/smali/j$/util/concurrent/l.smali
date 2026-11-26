###### Class j$.util.concurrent.l (j$.util.concurrent.l)
.class public Lj$/util/concurrent/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Map$Entry;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/Object;

.field public volatile c:Ljava/lang/Object;

.field public volatile d:Lj$/util/concurrent/l;


# direct methods
.method public constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lj$/util/concurrent/l;->a:I

    iput-object p2, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iput-object p3, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(ILjava/lang/Object;Ljava/lang/Object;Lj$/util/concurrent/l;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lj$/util/concurrent/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object p4, p0, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    return-void
.end method


# virtual methods
.method public a(ILjava/lang/Object;)Lj$/util/concurrent/l;
    .registers 5

    move-object v0, p0

    :cond_1
    iget v1, v0, Lj$/util/concurrent/l;->a:I

    if-ne v1, p1, :cond_12

    iget-object v1, v0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v1, p2, :cond_11

    if-eqz v1, :cond_12

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    :cond_11
    return-object v0

    :cond_12
    iget-object v0, v0, Lj$/util/concurrent/l;->d:Lj$/util/concurrent/l;

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_28

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object v1, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    if-eq v0, v1, :cond_1c

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_1c
    iget-object v0, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    if-eq p1, v0, :cond_26

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    :cond_26
    const/4 p1, 0x1

    return p1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    return-object v0
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lj$/util/concurrent/l;->b:Ljava/lang/Object;

    iget-object v1, p0, Lj$/util/concurrent/l;->c:Ljava/lang/Object;

    invoke-static {v0, v1}, Lj$/com/android/tools/r8/a;->C(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
