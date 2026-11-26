###### Class studio.scillarium.ottnavigator.AppStd (studio.scillarium.ottnavigator.AppStd)
.class public final Lstudio/scillarium/ottnavigator/AppStd;
.super Lstudio/scillarium/ottnavigator/b;

# interfaces
.implements Lze/c;


# static fields
.field public static final synthetic j:I


# instance fields
.field public final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lze/l;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/b;-><init>()V

    sget-object v0, Lyh/a;->a:Ljava/util/List;

    sget-object v0, Lyh/a;->a:Ljava/util/List;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/AppStd;->i:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final b()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lze/l;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/AppStd;->i:Ljava/util/List;

    return-object v0
.end method

.method public final d()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6304ffff409a10bcL

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6304ffe0409a10bcL    # 9.906422837257825E168

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final g()[I
    .registers 4

    const/16 v0, 0x1745

    const/16 v1, 0x1c3d

    const/16 v2, 0x1afb

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method public final h()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6304ffc6409a10bcL    # 9.906235682443972E168

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6304ffd2409a10bcL    # 9.906322061588827E168

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .registers 4

    const-wide v0, 0x6304ffce409a10bcL    # 9.906293268540542E168

    sget-object v2, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final m()V
    .registers 10

    const/4 v0, 0x1

    sput-boolean v0, Lkg/v0$a;->i:Z

    sput-boolean v0, Lkg/v0$a;->l:Z

    sget-boolean v1, Lkg/a;->a:Z

    const-wide v1, 0x6304ffc3409a10bcL    # 9.906214087657758E168

    sget-object v3, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lkg/a;->b:Ljava/lang/String;

    const-wide v1, 0x6304ffa7409a10bcL    # 9.906012536319762E168

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lkg/a;->d:Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-object v2, Lkg/g3;->x:Lkg/g3;

    iget-object v2, v2, Lkg/g3;->a:Ljava/lang/String;

    const-wide v4, 0x6304ff85409a10bcL    # 9.905767795409339E168

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    new-instance v1, Lfh/v;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lfh/v;-><init>(I)V

    sput-object v1, Lhg/b;->b:Lfh/v;

    const-wide v4, 0x6304ff80409a10bcL    # 9.905731804098983E168

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x6304ff70409a10bcL    # 9.905616631905842E168

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    sget-object v4, Lsc/d;->a:Lsc/d$a;

    invoke-static {v1, v4}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v4, Log/h;->d:Lah/n1;

    const-wide v4, 0x6304ff63409a10bcL    # 9.905523054498916E168

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x6304ff5c409a10bcL    # 9.905472666664417E168

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x6304ff57409a10bcL    # 9.90543667535406E168

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v5, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-wide v4, 0x205300000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sput-object v3, Log/h;->i:Ljava/util/List;

    new-instance v3, Lah/n1;

    invoke-direct {v3, v1, v0}, Lah/n1;-><init>(Ljava/lang/String;I)V

    sput-object v3, Log/h;->d:Lah/n1;

    sget-object v3, Lcg/z;->m:Lag/z;

    new-array v3, v2, [Lcg/z;

    sget-object v4, Log/h;->l:Lcg/z;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Log/h;->k:Lcg/z;

    aput-object v4, v3, v0

    invoke-static {v3}, Lcg/z$a;->b([Lcg/z;)V

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_b8

    new-instance v3, Lfh/e;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, Lfh/e;-><init>(I)V

    sput-object v3, Lkg/v0;->a:Lfh/e;

    :cond_b8
    new-instance v3, Ljg/b;

    invoke-direct {v3, v1, v5}, Ljg/b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Log/h;->f:Ljg/b;

    new-instance v3, Lah/a3;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Lah/a3;-><init>(I)V

    const-wide v7, 0x204300000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sput-object v3, Log/h;->g:Lpc/a;

    new-instance v3, Lah/s;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Lah/s;-><init>(I)V

    const-wide v7, 0x204b00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sput-object v3, Log/h;->h:Lpc/a;

    new-instance v3, Lah/r4;

    invoke-direct {v3, v1, v0}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    sput-object v3, Log/h;->j:Lah/r4;

    new-instance v1, Lwh/s0;

    new-instance v3, Lah/j;

    invoke-direct {v3, v2}, Lah/j;-><init>(I)V

    invoke-direct {v1, v3}, Lwh/s0;-><init>(Lah/j;)V

    sput-object v1, Lwh/p0;->a:Lwh/s0;

    new-array v3, v4, [Lcg/z;

    sget-object v7, Lwh/p0$a;->a:Lcg/z;

    aput-object v7, v3, v5

    sget-object v7, Lwh/p0$a;->b:Lcg/z;

    aput-object v7, v3, v0

    sget-object v7, Lwh/p0$a;->c:Lcg/z;

    aput-object v7, v3, v2

    invoke-static {v3}, Lcg/z$a;->b([Lcg/z;)V

    new-instance v2, Lgh/j;

    const/16 v3, 0x13

    invoke-direct {v2, v3}, Lgh/j;-><init>(I)V

    sput-object v2, Lkg/v0;->c:Lpc/a;

    new-instance v2, Lwh/n0;

    invoke-direct {v2, v5}, Lwh/n0;-><init>(I)V

    sput-object v2, Lkg/v0;->d:Lwh/n0;

    new-instance v2, Lah/e;

    const/16 v3, 0x16

    invoke-direct {v2, v3}, Lah/e;-><init>(I)V

    sput-object v2, Lkg/v0;->b:Lah/e;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v2, :cond_149

    new-instance v3, Lah/i4;

    const/16 v7, 0xf

    invoke-direct {v3, v1, v7}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v3}, Lcc/n;-><init>(Lpc/a;)V

    const-wide v7, 0x16ab00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, v2, Ldh/j;->e:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldh/j$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v7, 0x180200000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v2, v1, Ldh/j$a;->a:Ldh/j;

    :cond_149
    new-instance v1, La4/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lkg/a;->o:La4/c;

    sget-object v1, Lvf/a;->a:Lag/w;

    new-instance v1, Lwf/a;

    sget-object v2, Lxf/b;->a:Lxf/b$a;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sget-object v3, Lyf/b;->a:Lyf/b$a;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lwf/a;-><init>(Ljava/util/List;Ljava/util/List;)V

    sput-object v1, Lvf/a;->a:Lag/w;

    sput-boolean v0, Lvf/a;->b:Z

    sget-object v1, Lag/g0;->c:Lcc/n;

    sget-object v1, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v6, 0x3e8

    mul-long v1, v1, v6

    invoke-static {v4, v1, v2}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v3, v6

    cmp-long v6, v1, v3

    if-gez v6, :cond_18b

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v1

    if-eqz v1, :cond_18c

    :cond_18b
    const/4 v0, 0x0

    :cond_18c
    sput-boolean v0, Lvf/a;->b:Z

    const-wide v0, 0x19d4099f116L

    const/16 v2, 0xe

    invoke-static {v2, v0, v1}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-gez v4, :cond_1a5

    return-void

    :cond_1a5
    sget-object v0, Log/v;->p:Log/v$a;

    new-instance v1, Lag/d;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lag/d;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sput-object v1, Log/v;->q:Lag/d;

    return-void
.end method

.method public final n()V
    .registers 4

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lzh/e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lzh/e;->a:Z

    sget-object v2, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lyh/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean v1, v0, Lyh/b;->a:Z

    invoke-virtual {v2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
