###### Class gc.c (gc.c)
.class public final Lgc/c;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f;
.implements Ljava/io/Serializable;


# instance fields
.field public final a:Lgc/f;

.field public final b:Lgc/f$b;


# direct methods
.method public constructor <init>(Lgc/f;Lgc/f$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgc/c;->a:Lgc/f;

    iput-object p2, p0, Lgc/c;->b:Lgc/f$b;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    if-eq p0, p1, :cond_5c

    instance-of v0, p1, Lgc/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_5b

    check-cast p1, Lgc/c;

    const/4 v0, 0x2

    move-object v2, p1

    const/4 v3, 0x2

    :goto_c
    iget-object v2, v2, Lgc/c;->a:Lgc/f;

    instance-of v4, v2, Lgc/c;

    const/4 v5, 0x0

    if-eqz v4, :cond_16

    check-cast v2, Lgc/c;

    goto :goto_17

    :cond_16
    move-object v2, v5

    :goto_17
    if-nez v2, :cond_58

    move-object v2, p0

    :goto_1a
    iget-object v2, v2, Lgc/c;->a:Lgc/f;

    instance-of v4, v2, Lgc/c;

    if-eqz v4, :cond_23

    check-cast v2, Lgc/c;

    goto :goto_24

    :cond_23
    move-object v2, v5

    :goto_24
    if-nez v2, :cond_55

    if-ne v3, v0, :cond_5b

    move-object v0, p0

    :goto_29
    iget-object v2, v0, Lgc/c;->b:Lgc/f$b;

    invoke-interface {v2}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v3

    invoke-virtual {p1, v3}, Lgc/c;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3b

    const/4 p1, 0x0

    goto :goto_52

    :cond_3b
    iget-object v0, v0, Lgc/c;->a:Lgc/f;

    instance-of v2, v0, Lgc/c;

    if-eqz v2, :cond_44

    check-cast v0, Lgc/c;

    goto :goto_29

    :cond_44
    check-cast v0, Lgc/f$b;

    invoke-interface {v0}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v2

    invoke-virtual {p1, v2}, Lgc/c;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    :goto_52
    if-eqz p1, :cond_5b

    goto :goto_5c

    :cond_55
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    :cond_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_5b
    return v1

    :cond_5c
    :goto_5c
    const/4 p1, 0x1

    return p1
.end method

.method public final fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lpc/p<",
            "-TR;-",
            "Lgc/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    iget-object v0, p0, Lgc/c;->a:Lgc/f;

    invoke-interface {v0, p1, p2}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lgc/c;->b:Lgc/f$b;

    invoke-interface {p2, p1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final get(Lgc/f$c;)Lgc/f$b;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    move-object v0, p0

    :goto_1
    iget-object v1, v0, Lgc/c;->b:Lgc/f$b;

    invoke-interface {v1, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-eqz v1, :cond_a

    return-object v1

    :cond_a
    iget-object v0, v0, Lgc/c;->a:Lgc/f;

    instance-of v1, v0, Lgc/c;

    if-eqz v1, :cond_13

    check-cast v0, Lgc/c;

    goto :goto_1

    :cond_13
    invoke-interface {v0, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    return-object p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lgc/c;->a:Lgc/f;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget-object v1, p0, Lgc/c;->b:Lgc/f$b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final minusKey(Lgc/f$c;)Lgc/f;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    iget-object v0, p0, Lgc/c;->b:Lgc/f$b;

    invoke-interface {v0, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    iget-object v2, p0, Lgc/c;->a:Lgc/f;

    if-eqz v1, :cond_b

    return-object v2

    :cond_b
    invoke-interface {v2, p1}, Lgc/f;->minusKey(Lgc/f$c;)Lgc/f;

    move-result-object p1

    if-ne p1, v2, :cond_12

    return-object p0

    :cond_12
    sget-object v1, Lgc/g;->a:Lgc/g;

    if-ne p1, v1, :cond_17

    return-object v0

    :cond_17
    new-instance v1, Lgc/c;

    invoke-direct {v1, p1, v0}, Lgc/c;-><init>(Lgc/f;Lgc/f$b;)V

    return-object v1
.end method

.method public final plus(Lgc/f;)Lgc/f;
    .registers 2

    invoke-static {p0, p1}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lfh/h0;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lfh/h0;-><init>(I)V

    const-string v2, ""

    invoke-virtual {p0, v2, v1}, Lgc/c;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0x5d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/x;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
