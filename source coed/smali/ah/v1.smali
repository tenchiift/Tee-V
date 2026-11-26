###### Class ah.v1 (ah.v1)
.class public final Lah/v1;
.super Lah/p;


# instance fields
.field public b:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lah/m1;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lah/r;",
            ">;"
        }
    .end annotation
.end field

.field public final d:J

.field public e:J

.field public final f:Lah/v1$a;

.field public final g:Lah/v1$a;


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Lah/p;-><init>()V

    new-instance v0, Lag/z;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Lah/v1;->b:Lag/z;

    new-instance v0, Lag/z;

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    iput-object v0, p0, Lah/v1;->c:Lag/z;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lah/v1;->d:J

    new-instance v0, Lah/v1$a;

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lah/p1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2, v3}, Lah/v1$a;-><init>(JLpc/a;)V

    iput-object v0, p0, Lah/v1;->f:Lah/v1$a;

    new-instance v0, Lah/v1$a;

    const/16 v1, 0xfa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lah/q1;

    invoke-direct {v3, p0, v4}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v1, v2, v3}, Lah/v1$a;-><init>(JLpc/a;)V

    iput-object v0, p0, Lah/v1;->g:Lah/v1$a;

    return-void
.end method

.method public static e(IZLng/c;)Lng/e;
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p0, :cond_cd

    const/16 v2, 0x2710

    if-ge p0, v2, :cond_cd

    sget-boolean v2, Lvh/c0;->b:Z

    const/16 v3, 0x3e

    const/4 v4, 0x0

    if-eqz v2, :cond_42

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_42

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    sget-object v5, Lng/b;->a:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/c;

    invoke-static {v2, v5, v4, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    add-int/lit8 v6, p0, -0x1

    if-ltz v6, :cond_42

    if-ge v6, v5, :cond_42

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lng/e;

    return-object p0

    :cond_42
    sget-boolean v2, Lvh/c0;->a:Z

    if-eqz v2, :cond_72

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_72

    if-eqz p2, :cond_72

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-static {p1, p2, v4, v3}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    sub-int/2addr p0, v1

    if-ltz p0, :cond_cd

    if-ge p0, p2, :cond_cd

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lng/e;

    return-object p0

    :cond_72
    new-instance p2, Lah/r1;

    invoke-direct {p2, v4}, Lah/r1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, p2}, Lcc/n;-><init>(Lpc/a;)V

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_86
    :goto_86
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/e;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    iget-object v3, v3, Lah/m1;->i:Ljava/lang/Integer;

    if-nez v3, :cond_9c

    goto :goto_86

    :cond_9c
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, p0, :cond_86

    goto :goto_a4

    :cond_a3
    move-object v2, v0

    :goto_a4
    check-cast v2, Lng/e;

    if-eqz v2, :cond_a9

    return-object v2

    :cond_a9
    if-eqz p1, :cond_cd

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lng/e;

    iget v1, v1, Lng/e;->p:I

    if-ne v1, p0, :cond_b5

    goto :goto_c8

    :cond_c7
    move-object p2, v0

    :goto_c8
    check-cast p2, Lng/e;

    if-eqz p2, :cond_cd

    return-object p2

    :cond_cd
    return-object v0
.end method

.method public static f(Lng/e;)I
    .registers 3

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_b

    iget p0, p0, Lng/e;->o:I

    return p0

    :cond_b
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    iget v0, v0, Lng/e;->o:I

    :cond_1d
    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    iget v1, v1, Lng/e;->o:I

    if-le v0, v1, :cond_1d

    move v0, v1

    goto :goto_1d

    :cond_2f
    return v0

    :cond_30
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static g(Lng/e;)Ljava/lang/Integer;
    .registers 5

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object p0

    iget-object p0, p0, Lah/m1;->h:Ljava/lang/Integer;

    return-object p0

    :cond_f
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->h:Ljava/lang/Integer;

    const v1, 0x7fffffff

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_32

    :cond_2f
    const v0, 0x7fffffff

    :goto_32
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    iget-object v2, v2, Lah/m1;->h:Ljava/lang/Integer;

    if-eqz v2, :cond_4f

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_52

    :cond_4f
    const v2, 0x7fffffff

    :goto_52
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_36

    move-object v0, v2

    goto :goto_36

    :cond_5e
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-eq p0, v1, :cond_65

    return-object v0

    :cond_65
    const/4 p0, 0x0

    return-object p0

    :cond_67
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static h(Lng/e;)Z
    .registers 3

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object p0

    iget-object p0, p0, Lah/m1;->r:Ljava/lang/Boolean;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_15
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_3c

    :cond_1c
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_20
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->r:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_3c
    :goto_3c
    const/4 p0, 0x0

    return p0
.end method

.method public static i(Lng/e;Z)V
    .registers 5

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_14

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :cond_14
    iput-object v1, p0, Lah/m1;->r:Ljava/lang/Boolean;

    sget-object p0, Lcc/r;->a:Lcc/r;

    sget-object p0, Lah/e2;->a:Lah/e2;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lah/e2;->i:Lah/v1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p0, p0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p0}, Lah/v1$a;->a()V

    return-void

    :cond_2a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_46

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_47

    :cond_46
    move-object v2, v1

    :goto_47
    iput-object v2, v0, Lah/m1;->r:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    goto :goto_2e

    :cond_5d
    return-void
.end method

.method public static j(Lah/v1;Lng/e;Lng/c;I)I
    .registers 7

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_c

    const/4 p3, 0x1

    goto :goto_d

    :cond_c
    const/4 p3, 0x0

    :goto_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p0

    if-eqz p3, :cond_27

    sget-boolean v0, Lvh/c0;->a:Z

    if-eqz v0, :cond_27

    if-eqz p0, :cond_27

    invoke-virtual {p1, p2}, Lng/e;->v(Lng/c;)I

    move-result p0

    return p0

    :cond_27
    if-eqz p3, :cond_3c

    sget-boolean p3, Lvh/c0;->b:Z

    if-eqz p3, :cond_3c

    if-eqz p0, :cond_3c

    if-eqz p2, :cond_37

    iget-object p0, p2, Lng/c;->a:Log/i;

    sget-object p3, Log/i;->q:Log/i;

    if-ne p0, p3, :cond_3c

    :cond_37
    invoke-virtual {p1, p2}, Lng/e;->v(Lng/c;)I

    move-result p0

    return p0

    :cond_3c
    sget-object p0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_48

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :cond_48
    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_de

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object p2

    iget-object p2, p2, Lah/m1;->i:Ljava/lang/Integer;

    const p3, 0x7fffffff

    if-eqz p2, :cond_6a

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_6d

    :cond_6a
    const p2, 0x7fffffff

    :goto_6d
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_71
    :goto_71
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_99

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->i:Ljava/lang/Integer;

    if-eqz v0, :cond_8a

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_8d

    :cond_8a
    const v0, 0x7fffffff

    :goto_8d
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_71

    move-object p2, v0

    goto :goto_71

    :cond_99
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-eq p1, p3, :cond_a0

    move-object v1, p2

    :cond_a0
    if-eqz v1, :cond_a7

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_a7
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/e;

    iget p1, p1, Lng/e;->p:I

    const/16 p2, 0x2710

    if-eqz p1, :cond_be

    goto :goto_c0

    :cond_be
    const/16 p1, 0x2710

    :cond_c0
    :goto_c0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_d7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lng/e;

    iget p3, p3, Lng/e;->p:I

    if-eqz p3, :cond_d1

    goto :goto_d3

    :cond_d1
    const/16 p3, 0x2710

    :goto_d3
    if-le p1, p3, :cond_c0

    move p1, p3

    goto :goto_c0

    :cond_d7
    return p1

    :cond_d8
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_de
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static o(Lng/e;)I
    .registers 4

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {p0}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    invoke-virtual {p0}, Lng/e;->q()Lah/m1;

    move-result-object p0

    iget-object p0, p0, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz p0, :cond_16

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_16
    return v1

    :cond_17
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v0, v0, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_35

    :cond_34
    const/4 v0, 0x0

    :cond_35
    :goto_35
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    iget-object v2, v2, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz v2, :cond_4e

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_4f

    :cond_4e
    const/4 v2, 0x0

    :goto_4f
    if-ge v0, v2, :cond_35

    move v0, v2

    goto :goto_35

    :cond_53
    return v0

    :cond_54
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final a()V
    .registers 6

    :try_start_0
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {}, Lah/b3;->c()V

    invoke-virtual {p0}, Lah/v1;->l()V

    sget-object v0, Lah/v1$b;->a:Lah/v1$b;

    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    const/4 v3, 0x5

    invoke-static {p0, v1, v2, v0, v3}, Lah/p;->d(Lah/p;JLjava/lang/Runnable;I)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1e} :catch_1f

    return-void

    :catch_1f
    move-exception v0

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    return-void
.end method

.method public final c()V
    .registers 6

    sget-object v0, Lah/v1$b;->a:Lah/v1$b;

    const/16 v1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    const/4 v3, 0x5

    invoke-static {p0, v1, v2, v0, v3}, Lah/p;->d(Lah/p;JLjava/lang/Runnable;I)V

    return-void
.end method

.method public final k(Lng/c;)Lah/r;
    .registers 5

    if-nez p1, :cond_a

    new-instance p1, Lah/r;

    const-string v0, "?"

    invoke-direct {p1, v0}, Lah/r;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_a
    iget-object v0, p1, Lng/c;->a:Log/i;

    invoke-virtual {v0}, Log/i;->k()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object p1, p1, Lng/c;->a:Log/i;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/sys/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_25

    :cond_23
    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    :goto_25
    iget-object v0, p0, Lah/v1;->c:Lag/z;

    new-instance v1, Lah/n1;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lah/n1;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, p1, v1}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lah/r;

    return-object p1
.end method

.method public final l()V
    .registers 11

    sget-object v0, Lcg/l;->o:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    sget-object v2, Ldc/v;->a:Ldc/v;

    if-eqz v0, :cond_12

    iget-object v0, v0, Lcg/w;->c:Ljava/util/Map;

    if-nez v0, :cond_13

    :cond_12
    move-object v0, v2

    :cond_13
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    const-string v6, ""

    if-eqz v4, :cond_93

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    sget-object v7, Lah/m1;->v:Lcc/n;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    :try_start_37
    new-instance v8, Lah/m1;

    invoke-direct {v8, v6}, Lah/m1;-><init>(Ljava/lang/String;)V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    sget-object v9, Lag/k;->a:Lcc/n;

    invoke-static {v7}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v7
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_47} :catch_68

    :try_start_47
    new-instance v9, Lah/e1;

    invoke-direct {v9, v8, v7, v6, v5}, Lah/e1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v7, v9}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v5, Lcc/r;->a:Lcc/r;
    :try_end_51
    .catchall {:try_start_47 .. :try_end_51} :catchall_6a

    :try_start_51
    invoke-virtual {v7}, Landroid/util/JsonReader;->close()V

    invoke-virtual {v6}, Ljava/util/HashMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5b

    move-object v6, v2

    :cond_5b
    iput-object v6, v8, Lah/m1;->u:Ljava/lang/Object;

    iget-object v5, v8, Lah/m1;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_63} :catch_68

    if-lez v5, :cond_66

    goto :goto_75

    :cond_66
    :goto_66
    move-object v8, v1

    goto :goto_75

    :catch_68
    move-exception v5

    goto :goto_71

    :catchall_6a
    move-exception v5

    :try_start_6b
    throw v5
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6c

    :catchall_6c
    move-exception v6

    :try_start_6d
    invoke-static {v7, v5}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v6
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_71} :catch_68

    :goto_71
    invoke-static {v5, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_66

    :goto_75
    if-eqz v8, :cond_8c

    invoke-virtual {v8}, Lah/m1;->c()Z

    move-result v5

    if-nez v5, :cond_7e

    goto :goto_7f

    :cond_7e
    move-object v8, v1

    :goto_7f
    if-nez v8, :cond_82

    goto :goto_8c

    :cond_82
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_8d

    :cond_8c
    :goto_8c
    move-object v5, v1

    :goto_8d
    if-eqz v5, :cond_20

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_93
    invoke-static {v3}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    new-instance v3, Lag/z;

    invoke-direct {v3, v0}, Lag/z;-><init>(Ljava/util/Map;)V

    iput-object v3, p0, Lah/v1;->b:Lag/z;

    sget-object v0, Lcg/l;->p:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-eqz v0, :cond_af

    iget-object v0, v0, Lcg/w;->c:Ljava/util/Map;

    if-nez v0, :cond_ae

    goto :goto_af

    :cond_ae
    move-object v2, v0

    :cond_af
    :goto_af
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_bc
    :goto_bc
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    :try_start_ce
    new-instance v7, Lah/r;

    invoke-direct {v7, v6}, Lah/r;-><init>(Ljava/lang/String;)V

    sget-object v8, Lag/k;->a:Lcc/n;

    invoke-static {v4}, Lag/k;->f(Ljava/lang/String;)Landroid/util/JsonReader;

    move-result-object v4
    :try_end_d9
    .catch Ljava/lang/Exception; {:try_start_ce .. :try_end_d9} :catch_f1

    :try_start_d9
    new-instance v8, Lah/q;

    invoke-direct {v8, v5, v7, v4}, Lah/q;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v4, v8}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v8, Lcc/r;->a:Lcc/r;
    :try_end_e3
    .catchall {:try_start_d9 .. :try_end_e3} :catchall_f3

    :try_start_e3
    invoke-virtual {v4}, Landroid/util/JsonReader;->close()V

    iget-object v4, v7, Lah/r;->a:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_ec
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_ec} :catch_f1

    if-lez v4, :cond_ef

    goto :goto_fe

    :cond_ef
    :goto_ef
    move-object v7, v1

    goto :goto_fe

    :catch_f1
    move-exception v4

    goto :goto_fa

    :catchall_f3
    move-exception v7

    :try_start_f4
    throw v7
    :try_end_f5
    .catchall {:try_start_f4 .. :try_end_f5} :catchall_f5

    :catchall_f5
    move-exception v8

    :try_start_f6
    invoke-static {v4, v7}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v8
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_f6 .. :try_end_fa} :catch_f1

    :goto_fa
    invoke-static {v4, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_ef

    :goto_fe
    if-eqz v7, :cond_115

    invoke-virtual {v7}, Lah/r;->a()Z

    move-result v4

    if-nez v4, :cond_107

    goto :goto_108

    :cond_107
    move-object v7, v1

    :goto_108
    if-nez v7, :cond_10b

    goto :goto_115

    :cond_10b
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_116

    :cond_115
    :goto_115
    move-object v4, v1

    :goto_116
    if-eqz v4, :cond_bc

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_bc

    :cond_11c
    invoke-static {v0}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Lag/z;

    invoke-direct {v1, v0}, Lag/z;-><init>(Ljava/util/Map;)V

    iput-object v1, p0, Lah/v1;->c:Lag/z;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lah/v1;->e:J

    return-void
.end method

.method public final m()V
    .registers 2

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, p0, Lah/v1;->g:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    return-void
.end method

.method public final n(ILng/e;)V
    .registers 7

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2a

    :cond_d
    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1a

    goto :goto_2a

    :cond_1a
    sget-object v1, Lah/r0;->a:Lah/r0$b;

    iget-object v1, v1, Lah/r0$b;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/r0$a;

    if-eqz v0, :cond_2a

    iget-object v0, v0, Lah/r0$a;->a:Lng/e;

    if-nez v0, :cond_2b

    :cond_2a
    :goto_2a
    move-object v0, p2

    :cond_2b
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v2, p1, :cond_34

    const/16 v2, 0x2710

    if-ge p1, v2, :cond_34

    goto :goto_35

    :cond_34
    const/4 p1, 0x0

    :goto_35
    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v2}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v2

    if-ne v2, p1, :cond_3e

    goto :goto_a4

    :cond_3e
    invoke-static {p1, v1, v3}, Lah/v1;->e(IZLng/c;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_67

    invoke-virtual {v1, v0}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_67

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    iget-object v2, v1, Lah/m1;->i:Ljava/lang/Integer;

    if-eqz v2, :cond_67

    iput-object v3, v1, Lah/m1;->i:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    :cond_67
    invoke-static {p2}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object p2

    if-nez p2, :cond_71

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    :cond_71
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_77
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Lah/m1;->i:Ljava/lang/Integer;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    goto :goto_77

    :cond_a4
    :goto_a4
    return-void
.end method

###### Class ah.v1.a (ah.v1$a)
.class public final Lah/v1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public volatile c:J


# direct methods
.method public constructor <init>(JLpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lah/v1$a;->a:J

    iput-object p3, p0, Lah/v1$a;->b:Lpc/a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    iget-wide v0, p0, Lah/v1$a;->c:J

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_10

    return-void

    :cond_10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lah/v1$a;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lah/v1$a;->c:J

    iget-wide v0, p0, Lah/v1$a;->a:J

    new-instance v2, Lah/u1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

###### Class ah.v1.b (ah.v1$b)
.class public final Lah/v1$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final a:Lah/v1$b;

.field public static b:I

.field public static final c:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/v1$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lah/v1$b;->a:Lah/v1$b;

    new-instance v0, Lag/e0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lag/e0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/v1$b;->c:Lcc/n;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lstudio/scillarium/ottnavigator/a$a$a;

    iget-wide v3, v3, Lstudio/scillarium/ottnavigator/a$a$a;->d:J

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_b

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_2b
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_3a
    if-ge v4, v2, :cond_4a

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lstudio/scillarium/ottnavigator/a$a$a;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_4a
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_51

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    :goto_52
    if-eqz v0, :cond_6b

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_5b
    if-ge v2, v1, :cond_6b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v4}, Lstudio/scillarium/ottnavigator/a$a;->b(Ljava/lang/String;)V

    goto :goto_5b

    :cond_6b
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v1

    const v4, 0xf4240

    int-to-long v5, v4

    div-long/2addr v1, v5

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v7

    div-long/2addr v7, v5

    sub-long/2addr v1, v7

    long-to-double v0, v1

    const-wide/high16 v5, 0x4034000000000000L    # 20.0

    div-double/2addr v0, v5

    sget-object v2, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    sget v5, Lr9/b;->a:I

    invoke-static {v0, v1}, Ljava/lang/Math;->getExponent(D)I

    move-result v5

    const/16 v6, 0x3ff

    if-gt v5, v6, :cond_1a2

    sget-object v5, Lr9/b$a;->a:[I

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    const-wide/16 v7, 0x1

    const-wide/16 v9, 0x0

    const-wide/high16 v11, 0x3fe0000000000000L    # 0.5

    packed-switch v5, :pswitch_data_1aa

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0

    :pswitch_a6
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v7

    sub-double v9, v0, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpl-double v5, v9, v11

    if-nez v5, :cond_107

    goto :goto_fe

    :pswitch_b5
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v7

    sub-double v9, v0, v7

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpl-double v5, v9, v11

    if-nez v5, :cond_107

    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->copySign(DD)D

    move-result-wide v7

    add-double/2addr v7, v0

    goto :goto_107

    :pswitch_c9
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v7

    goto :goto_107

    :pswitch_ce
    invoke-static {v0, v1}, Lr9/b;->a(D)Z

    move-result v5

    if-eqz v5, :cond_d5

    goto :goto_fe

    :cond_d5
    double-to-long v7, v0

    cmpl-double v5, v0, v9

    if-lez v5, :cond_dc

    const/4 v5, 0x1

    goto :goto_dd

    :cond_dc
    const/4 v5, -0x1

    :goto_dd
    int-to-long v9, v5

    add-long/2addr v7, v9

    long-to-double v7, v7

    goto :goto_107

    :pswitch_e1
    cmpg-double v5, v0, v9

    if-lez v5, :cond_fe

    invoke-static {v0, v1}, Lr9/b;->a(D)Z

    move-result v5

    if-eqz v5, :cond_ec

    goto :goto_fe

    :cond_ec
    double-to-long v9, v0

    add-long/2addr v9, v7

    :goto_ee
    long-to-double v7, v9

    goto :goto_107

    :pswitch_f0
    cmpl-double v5, v0, v9

    if-gez v5, :cond_fe

    invoke-static {v0, v1}, Lr9/b;->a(D)Z

    move-result v5

    if-eqz v5, :cond_fb

    goto :goto_fe

    :cond_fb
    double-to-long v9, v0

    sub-long/2addr v9, v7

    goto :goto_ee

    :cond_fe
    :goto_fe
    :pswitch_fe
    move-wide v7, v0

    goto :goto_107

    :pswitch_100
    invoke-static {v0, v1}, Lr9/b;->a(D)Z

    move-result v5

    if-eqz v5, :cond_19a

    goto :goto_fe

    :cond_107
    :goto_107
    const-wide v9, -0x3e1fffffffe00000L    # -2.147483649E9

    cmpl-double v5, v7, v9

    if-lez v5, :cond_112

    const/4 v5, 0x1

    goto :goto_113

    :cond_112
    const/4 v5, 0x0

    :goto_113
    const-wide/high16 v9, 0x41e0000000000000L    # 2.147483648E9

    cmpg-double v11, v7, v9

    if-gez v11, :cond_11a

    const/4 v3, 0x1

    :cond_11a
    and-int/2addr v3, v5

    if-eqz v3, :cond_17e

    double-to-int v0, v7

    sget v1, Lah/v1$b;->b:I

    if-eq v0, v1, :cond_17d

    sput v0, Lah/v1$b;->b:I

    const-string v1, "Mb"

    invoke-static {v0, v1}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-wide v2, 0xbb1500000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "used_ram"

    invoke-static {v7, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v6, v1}, Lxh/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    mul-int v4, v4, v0

    int-to-double v6, v4

    sget-object v1, Lah/v1$b;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    const-wide v10, 0x3fe3333333333333L    # 0.6

    mul-double v8, v8, v10

    cmpl-double v4, v6, v8

    if-lez v4, :cond_17d

    const v4, 0x5f5e100

    mul-int v0, v0, v4

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    div-int/2addr v0, v1

    const-string v1, "%"

    invoke-static {v0, v1}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "high_ram_usage"

    invoke-static {v2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v1, v0}, Lxh/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_17d
    return-void

    :cond_17e
    new-instance v3, Ljava/lang/ArithmeticException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "rounded value is out of range for input "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " and rounding mode "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_19a
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "mode was UNNECESSARY, but rounding was necessary"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1a2
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "input is infinite or NaN"

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_1aa
    .packed-switch 0x1
        :pswitch_100
        :pswitch_f0
        :pswitch_e1
        :pswitch_fe
        :pswitch_ce
        :pswitch_c9
        :pswitch_b5
        :pswitch_a6
    .end packed-switch
.end method
