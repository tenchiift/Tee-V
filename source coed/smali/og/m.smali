###### Class og.m (og.m)
.class public abstract Log/m;
.super Ljava/lang/Object;


# instance fields
.field public a:Log/a0$a;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static D(Ljava/util/Map;Ljava/util/Map;)Lng/c;
    .registers 6

    sget-object v0, Lfh/g$b;->g:Lfh/g$b;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_c

    const-string v0, "Unsorted"

    :cond_c
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_60

    sget-object v1, Lng/d;->f:Lng/d$a;

    invoke-static {v1, v0}, Lng/d$a;->b(Lng/d$a;Ljava/lang/String;)Lng/d;

    move-result-object v1

    if-nez v1, :cond_32

    sget-object v2, Lfh/g$b;->i:Lfh/g$b;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_30

    sget-object v2, Lfh/g$b;->x:Lfh/g$b;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "1"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    :cond_30
    sget-object v1, Lng/d;->p:Lng/d;

    :cond_32
    if-eqz v1, :cond_3d

    new-instance v2, Lng/c;

    iget-object v1, v1, Lng/d;->a:Log/i;

    invoke-direct {v2, v1, v0, v0}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    move-object v1, v2

    goto :goto_44

    :cond_3d
    new-instance v1, Lng/c;

    sget-object v2, Log/i;->e:Log/i;

    invoke-direct {v1, v2, v0, v0}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    :goto_44
    sget-object v2, Lfh/g$b;->h:Lfh/g$b;

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_5d

    const-string v2, "://"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_58

    goto :goto_59

    :cond_58
    const/4 p0, 0x0

    :goto_59
    if-eqz p0, :cond_5d

    iput-object p0, v1, Lng/c;->d:Ljava/lang/String;

    :cond_5d
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_60
    check-cast v1, Lng/c;

    return-object v1
.end method


# virtual methods
.method public final A()V
    .registers 7

    sget-object v0, Log/a0;->a:Log/a0;

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    monitor-enter v0

    :try_start_9
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Log/a0;->b:Ljava/lang/Object;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/a0$a;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :catchall_2a
    move-exception v1

    goto :goto_46

    :cond_2c
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_30
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    sget-object v1, Lag/g0;->c:Lcc/n;

    :cond_38
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Log/a0;->r(Ljava/util/ArrayList;Landroid/content/SharedPreferences;)V
    :try_end_44
    .catchall {:try_start_9 .. :try_end_44} :catchall_2a

    monitor-exit v0

    return-void

    :goto_46
    :try_start_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_2a

    throw v1
.end method

.method public B(Ljh/j;Lrh/p;)V
    .registers 3

    return-void
.end method

.method public C(Lng/e;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public E(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public abstract F()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end method

.method public G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 4

    return-void
.end method

.method public I()V
    .registers 1

    return-void
.end method

.method public J()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public K()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public L()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public M()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public a()Log/m$a;
    .registers 4

    new-instance v0, Log/m$a;

    const/4 v1, 0x0

    const/16 v2, 0xf

    invoke-direct {v0, v1, v1, v2}, Log/m$a;-><init>(Ljava/lang/Integer;Ljava/lang/String;I)V

    return-object v0
.end method

.method public b()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public d()D
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public e()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public abstract f(Lng/e;)Ljava/lang/String;
.end method

.method public g()Lpc/p;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/p<",
            "Lng/e;",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lfg/c;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public h(Lhh/o;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public i(Lhh/o;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lhh/o;",
            ")",
            "Ljava/util/List<",
            "Lhh/z;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Log/m;->h(Lhh/o;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/String;

    new-instance v2, Lhh/z;

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_27

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    iget v1, v1, Log/a0$a;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const/4 v8, 0x0

    const/16 v9, 0xf8

    const/4 v3, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_3f
    return-object v0
.end method

.method public final j(Lng/e;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const-string v1, "ref"

    if-eqz p1, :cond_a

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    :cond_a
    move-object p1, v0

    :goto_b
    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_22

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_16

    move-object v0, p1

    :cond_16
    iget-object p1, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {p1, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_22
    return-object p1
.end method

.method public k()Lpc/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/r<",
            "Ljava/lang/Integer;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public l(JLng/e;)Ljava/lang/String;
    .registers 4

    const/4 p1, 0x0

    return-object p1
.end method

.method public m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 4

    const-string p1, ""

    return-object p1
.end method

.method public n()Z
    .registers 2

    instance-of v0, p0, Lvg/m0;

    return v0
.end method

.method public o()Z
    .registers 2

    instance-of v0, p0, Lvg/m0;

    return v0
.end method

.method public p(Lng/e;)Ljava/lang/String;
    .registers 5

    const-string v0, "ua"

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    :cond_a
    move-object p1, v1

    :goto_b
    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_38

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_16

    goto :goto_17

    :cond_16
    move-object p1, v1

    :goto_17
    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-string v2, "uacnt"

    invoke-virtual {p1, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_38

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_2c

    move-object v1, p1

    :cond_2c
    iget-object p1, v1, Log/a0$a;->m:Lag/z;

    invoke-virtual {p1, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_38
    return-object p1
.end method

.method public q(Ljh/j;)Ljava/lang/String;
    .registers 2

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    return-object p1
.end method

.method public r()Z
    .registers 2

    instance-of v0, p0, Lvg/t;

    return v0
.end method

.method public s()Z
    .registers 6

    invoke-virtual {p0}, Log/m;->d()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public t()Z
    .registers 4

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->e:Ljava/lang/String;

    if-nez v2, :cond_29

    if-eqz v0, :cond_10

    move-object v2, v0

    goto :goto_11

    :cond_10
    move-object v2, v1

    :goto_11
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-nez v2, :cond_29

    if-eqz v0, :cond_19

    move-object v2, v0

    goto :goto_1a

    :cond_19
    move-object v2, v1

    :goto_1a
    iget-object v2, v2, Log/a0$a;->g:Ljava/lang/String;

    if-nez v2, :cond_29

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    move-object v0, v1

    :goto_22
    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-eqz v0, :cond_27

    goto :goto_29

    :cond_27
    const/4 v0, 0x0

    return v0

    :cond_29
    :goto_29
    const/4 v0, 0x1

    return v0
.end method

.method public u(Ljh/j;)Ljh/j;
    .registers 2

    return-object p1
.end method

.method public v(Ljh/j;)Ljh/j;
    .registers 2

    return-object p1
.end method

.method public final w()I
    .registers 3

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-string v1, "cnn"

    invoke-virtual {v0, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1f

    const/16 v1, 0xa

    invoke-static {v1, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_23

    :cond_1f
    invoke-virtual {p0}, Log/m;->J()I

    move-result v0

    :goto_23
    const/4 v1, 0x1

    if-lt v0, v1, :cond_27

    return v0

    :cond_27
    const/16 v0, 0x64

    return v0
.end method

.method public x()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public y()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public z(Lsh/h;Lvh/r0;Ljava/lang/String;)V
    .registers 4

    return-void
.end method

###### Class og.m.a (og.m$a)
.class public final Log/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/Integer;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Integer;Ljava/lang/String;I)V
    .registers 6

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    const/4 p3, 0x0

    invoke-direct {p0, p3, p1, v1, p2}, Log/m$a;-><init>(ZLjava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ZLjava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Log/m$a;->a:Z

    iput-object p2, p0, Log/m$a;->b:Ljava/lang/Integer;

    iput-object p3, p0, Log/m$a;->c:Ljava/lang/String;

    iput-object p4, p0, Log/m$a;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v1, p0, Log/m$a;->a:Z

    if-eqz v1, :cond_19

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130502

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    iget-object v1, p0, Log/m$a;->b:Ljava/lang/Integer;

    if-eqz v1, :cond_4e

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1301d5

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v3, v1

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-static {v3, v4}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4e
    iget-object v1, p0, Log/m$a;->c:Ljava/lang/String;

    if-eqz v1, :cond_55

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_55
    iget-object v1, p0, Log/m$a;->d:Ljava/lang/String;

    if-eqz v1, :cond_5c

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5c
    const/4 v4, 0x0

    const/16 v5, 0x3f

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class og.m.b (og.m$b)
.class public final synthetic Log/m$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "b"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lfh/a;->values()[Lfh/a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lfh/a;->j:Lfh/a$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    sput-object v0, Log/m$b;->a:[I

    return-void
.end method
