###### Class gh.l (gh.l)
.class public final Lgh/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final i:Ljava/util/concurrent/Semaphore;

.field public static final j:Lcc/n;

.field public static final k:Lcc/n;

.field public static final l:Lcc/n;

.field public static final m:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public c:J

.field public d:J

.field public final e:Z

.field public final f:Log/a0$a;

.field public g:I

.field public h:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    new-instance v0, Lah/q2;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lah/q2;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lgh/l;->j:Lcc/n;

    new-instance v0, Lgh/j;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lgh/l;->k:Lcc/n;

    new-instance v0, Lag/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lgh/l;->l:Lcc/n;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lgh/l;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public constructor <init>(Lpc/l;ZLog/a0$a;I)V
    .registers 8

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p4, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    const/4 p2, 0x1

    :cond_c
    and-int/lit8 v0, p4, 0x10

    if-eqz v0, :cond_11

    const/4 v2, 0x0

    :cond_11
    and-int/lit8 p4, p4, 0x20

    if-eqz p4, :cond_16

    move-object p3, v1

    :cond_16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/l;->a:Lpc/l;

    iput-boolean p2, p0, Lgh/l;->b:Z

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lgh/l;->c:J

    iput-wide p1, p0, Lgh/l;->d:J

    iput-boolean v2, p0, Lgh/l;->e:Z

    iput-object p3, p0, Lgh/l;->f:Log/a0$a;

    const/4 p1, 0x5

    iput p1, p0, Lgh/l;->h:I

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .registers 5

    iget-object v0, p0, Lgh/l;->f:Log/a0$a;

    if-eqz v0, :cond_9

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_b

    :cond_9
    sget-object v0, Log/a0;->c:Ljava/util/List;

    :goto_b
    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Log/a0$a;

    invoke-virtual {v3}, Log/a0$a;->c()Z

    move-result v3

    if-nez v3, :cond_16

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_2d
    return-object v1
.end method

.method public final b(Log/a0$a;)Lcc/j;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Log/a0$a;",
            ")",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lng/e;",
            ">;>;"
        }
    .end annotation

    const-string v0, "1"

    const-string v1, "\u2026\u26a0ERR\u2026"

    iget-object v2, p0, Lgh/l;->a:Lpc/l;

    const-string v3, "prov_"

    const-string v4, "\u26a0 "

    const-string v5, "0 "

    const/4 v6, 0x0

    const/4 v7, 0x0

    :try_start_e
    iput-boolean v7, p1, Log/a0$a;->n:Z

    iget-object v8, p1, Log/a0$a;->m:Lag/z;

    invoke-virtual {p0, p1}, Lgh/l;->c(Log/a0$a;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_56

    if-eqz v2, :cond_56

    iget-object v10, p1, Log/a0$a;->d:Ljava/lang/String;

    iget-object v11, p1, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_25

    goto :goto_26

    :cond_25
    move-object v11, v6

    :goto_26
    invoke-virtual {v11}, Log/m;->y()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_41

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    const v12, 0x7f13005c

    invoke-virtual {v11, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_41

    :catch_3e
    move-exception v0

    goto/16 :goto_129

    :cond_41
    :goto_41
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_56
    iget-object v5, p1, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_5b

    goto :goto_5c

    :cond_5b
    move-object v5, v6

    :goto_5c
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v5, v5, Lvg/k;

    if-nez v5, :cond_cf

    sget-object v5, Lkg/g3;->V2:Lkg/g3;

    const/4 v10, 0x1

    invoke-virtual {v5, v10}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_cf

    iget-object v5, p1, Log/a0$a;->j:Log/m;

    if-eqz v5, :cond_71

    goto :goto_72

    :cond_71
    move-object v5, v6

    :goto_72
    invoke-virtual {v5}, Log/m;->M()Z

    move-result v5

    if-nez v5, :cond_cf

    move-object v5, v9

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_98

    new-instance v4, Lmg/t$c;

    iget v5, p1, Log/a0$a;->a:I

    invoke-direct {v4, v5}, Lmg/t$c;-><init>(I)V

    sget-object v5, Lmg/t;->a:Ljava/util/Set;

    iget-object v5, v4, Lmg/t$a;->a:Ljava/lang/String;

    new-instance v10, Lah/m3;

    const/4 v11, 0x4

    invoke-direct {v10, v11, v4, v9}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v7, v10}, Lmg/t;->b(Ljava/lang/String;ZLpc/l;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    goto :goto_cf

    :cond_98
    new-instance v5, Lmg/t$c;

    iget v7, p1, Log/a0$a;->a:I

    invoke-direct {v5, v7}, Lmg/t$c;-><init>(I)V

    invoke-virtual {v5}, Lmg/t$c;->a()Ljava/util/ArrayList;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_cf

    iput-boolean v10, p1, Log/a0$a;->n:Z

    if-eqz v2, :cond_cf

    iget-object v5, p1, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u2026reused "

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " channels from cache, might not work due to provider is not responding"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_cf
    :goto_cf
    const-string v4, "nocat"

    invoke-virtual {v8, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_106

    new-instance v4, Lng/c;

    iget v5, p1, Log/a0$a;->a:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p1, Log/a0$a;->d:Ljava/lang/String;

    invoke-direct {v4, v3, v5}, Lng/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v3, v9

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_f7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_106

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iput-object v4, v5, Lng/e;->f:Lng/c;

    goto :goto_f7

    :cond_106
    const-string v3, "abc"

    invoke-virtual {v8, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11d

    check-cast v9, Ljava/lang/Iterable;

    new-instance v0, Lgh/l$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v9, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v9

    :cond_11d
    iget v0, p1, Log/a0$a;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_128} :catch_3e

    return-object v3

    :goto_129
    if-eqz v2, :cond_146

    iget-object p1, p1, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_146
    invoke-static {v0, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v6
.end method

.method public final c(Log/a0$a;)Ljava/util/List;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Log/a0$a;",
            ")",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Log/a0$a;->j:Log/m;

    iget-object v3, v1, Log/a0$a;->m:Lag/z;

    if-eqz v2, :cond_b

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    invoke-virtual {v2}, Log/m;->t()Z

    move-result v2

    sget-object v5, Ldc/u;->a:Ldc/u;

    iget-object v6, v0, Lgh/l;->a:Lpc/l;

    if-nez v2, :cond_2f

    if-eqz v6, :cond_995

    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u2026NO LOGIN"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :cond_2f
    sget-object v2, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Lah/b3;->d(Log/a0$a;)Z

    move-result v2

    if-nez v2, :cond_65

    if-eqz v6, :cond_995

    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13051f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u2026DENY("

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v5

    :cond_65
    iget-boolean v2, v0, Lgh/l;->e:Z

    if-eqz v2, :cond_72

    iget-object v2, v1, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_6e

    goto :goto_6f

    :cond_6e
    const/4 v2, 0x0

    :goto_6f
    invoke-virtual {v2}, Log/m;->I()V

    :cond_72
    iget-object v2, v1, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_77

    goto :goto_78

    :cond_77
    const/4 v2, 0x0

    :goto_78
    invoke-virtual {v2}, Log/m;->F()Ljava/util/List;

    move-result-object v2

    new-instance v7, Lkotlin/jvm/internal/a0;

    invoke-direct {v7}, Lkotlin/jvm/internal/a0;-><init>()V

    iput-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v8, 0x1

    if-eqz v2, :cond_92

    iget-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    goto/16 :goto_950

    :cond_92
    const-string v2, "rncat"

    invoke-virtual {v3, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/16 v12, 0x2c

    if-eqz v2, :cond_17d

    new-array v13, v8, [C

    aput-char v12, v13, v11

    invoke-static {v2, v13, v10}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v13

    invoke-static {v13}, Ldc/a0;->c(I)I

    move-result v13

    const/16 v14, 0x10

    if-ge v13, v14, :cond_b8

    const/16 v13, 0x10

    :cond_b8
    new-instance v15, Ljava/util/LinkedHashMap;

    invoke-direct {v15, v13}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_df

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const/16 v16, 0x2c

    const/16 v12, 0x3d

    invoke-static {v13, v12}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v13, v13}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v15, v4, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v12, 0x2c

    goto :goto_c1

    :cond_df
    const/16 v16, 0x2c

    iget-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_ee
    :goto_ee
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_102

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lng/e;

    iget-object v12, v12, Lng/e;->f:Lng/c;

    if-eqz v12, :cond_ee

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ee

    :cond_102
    invoke-static {v4}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-static {v4}, Ldc/a0;->c(I)I

    move-result v4

    if-ge v4, v14, :cond_111

    goto :goto_112

    :cond_111
    move v14, v4

    :goto_112
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v14}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_12e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lng/c;

    iget-object v13, v13, Lng/c;->b:Ljava/lang/String;

    invoke-interface {v4, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11b

    :cond_12e
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iget-object v4, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_13b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_17a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lng/e;

    iget-object v13, v12, Lng/e;->f:Lng/c;

    if-nez v13, :cond_14c

    goto :goto_13b

    :cond_14c
    iget-object v13, v13, Lng/c;->b:Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-nez v13, :cond_157

    goto :goto_13b

    :cond_157
    invoke-virtual {v2, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-nez v14, :cond_175

    new-instance v14, Lng/c;

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v18

    if-nez v18, :cond_167

    move-object v9, v13

    goto :goto_16f

    :cond_167
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_16f
    invoke-direct {v14, v9, v13}, Lng/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_175
    check-cast v14, Lng/c;

    iput-object v14, v12, Lng/e;->f:Lng/c;

    goto :goto_13b

    :cond_17a
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_17f

    :cond_17d
    const/16 v16, 0x2c

    :goto_17f
    const-string v2, "oncat"

    invoke-virtual {v3, v2}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_204

    new-array v3, v8, [C

    aput-char v16, v3, v11

    invoke-static {v2, v3, v10}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1a0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1bf

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_1b3

    goto :goto_1bb

    :cond_1b3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_1bb
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a0

    :cond_1bf
    invoke-static {v3}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    iget-object v3, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1d0
    :goto_1d0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_200

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Lng/e;

    iget-object v12, v12, Lng/e;->f:Lng/c;

    if-eqz v12, :cond_1f5

    iget-object v12, v12, Lng/c;->b:Ljava/lang/String;

    if-eqz v12, :cond_1f5

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_1ec

    goto :goto_1f6

    :cond_1ec
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    goto :goto_1f6

    :cond_1f5
    const/4 v12, 0x0

    :goto_1f6
    invoke-static {v2, v12}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1d0

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d0

    :cond_200
    iput-object v4, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_204
    sget-object v2, Lkg/g3;->X2:Lkg/g3;

    invoke-virtual {v2, v8}, Lkg/g3;->l(Z)Z

    move-result v2

    sget-object v3, Lkg/g3;->Z2:Lkg/g3;

    invoke-virtual {v3, v8}, Lkg/g3;->l(Z)Z

    move-result v3

    const/16 v4, 0x3a

    const/16 v9, 0x20

    if-nez v2, :cond_218

    if-eqz v3, :cond_2b4

    :cond_218
    iget-object v12, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Iterable;

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_225
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2b2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lng/e;

    iget-object v15, v15, Lng/e;->c:Ljava/lang/String;

    if-eqz v3, :cond_29d

    invoke-static {v15, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v16

    if-eqz v16, :cond_29d

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v8, 0x5

    if-lt v10, v8, :cond_29d

    invoke-static {v15}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v8

    const/16 v10, 0x30

    if-gt v10, v8, :cond_25b

    if-ge v8, v4, :cond_25b

    invoke-static {v9, v15, v15}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v10, 0x2b

    invoke-static {v8, v10}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v8

    if-eqz v8, :cond_25b

    :goto_259
    const/4 v8, 0x1

    goto :goto_2a8

    :cond_25b
    invoke-static {v15}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v8

    const/16 v10, 0x29

    if-ne v8, v10, :cond_270

    invoke-static {v9, v15, v15}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "(+"

    invoke-static {v8, v10, v11}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_270

    goto :goto_259

    :cond_270
    const/4 v8, 0x0

    const/4 v10, 0x0

    :goto_272
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v8, v4, :cond_283

    invoke-virtual {v15, v8}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v9, :cond_280

    add-int/lit8 v10, v10, 0x1

    :cond_280
    add-int/lit8 v8, v8, 0x1

    goto :goto_272

    :cond_283
    const/4 v4, 0x2

    if-lt v10, v4, :cond_29d

    const-string v4, " +"

    invoke-static {v15, v4, v11}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-eqz v8, :cond_29d

    invoke-static {v15, v4}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v9}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroidx/lifecycle/s;->l(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_29d

    goto :goto_259

    :cond_29d
    if-eqz v2, :cond_2ad

    const-string v4, " sd"

    const/4 v8, 0x1

    invoke-static {v15, v4, v8}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2ae

    :goto_2a8
    const/16 v4, 0x3a

    const/4 v10, 0x6

    goto/16 :goto_225

    :cond_2ad
    const/4 v8, 0x1

    :cond_2ae
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a8

    :cond_2b2
    iput-object v13, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_2b4
    sget-object v2, Lkg/g3;->Y2:Lkg/g3;

    invoke-virtual {v2, v8}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_414

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v4, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2ce
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_362

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-object v10, v8, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_2e4

    move-object v12, v10

    goto :goto_2ec

    :cond_2e4
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_2ec
    invoke-static {v10, v9}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v13

    const-string v14, ""

    if-eqz v13, :cond_341

    sget-object v13, Lgh/l;->k:Lcc/n;

    invoke-virtual {v13}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v15

    invoke-interface {v13, v15}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v13

    :goto_304
    invoke-interface {v13}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v15

    if-eqz v15, :cond_31b

    invoke-interface {v13}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v15

    move-object v9, v15

    check-cast v9, Ljava/lang/String;

    invoke-static {v12, v9, v11}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_318

    goto :goto_31c

    :cond_318
    const/16 v9, 0x20

    goto :goto_304

    :cond_31b
    const/4 v15, 0x0

    :goto_31c
    check-cast v15, Ljava/lang/String;

    if-eqz v15, :cond_341

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v9, v12

    invoke-static {v9, v10}, Lxc/o;->r0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_335

    :goto_333
    move-object v12, v9

    goto :goto_33e

    :cond_335
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_333

    :goto_33e
    sget-object v9, Lcc/r;->a:Lcc/r;

    move-object v14, v15

    :cond_341
    invoke-virtual {v2, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_34f

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2, v12, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_34f
    check-cast v9, Ljava/util/List;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v8, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v8, v8, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v3, v8, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v9, 0x20

    goto/16 :goto_2ce

    :cond_362
    iget-object v4, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_36f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_412

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lng/e;

    iget-object v12, v10, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v3, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-nez v12, :cond_38c

    :cond_386
    :goto_386
    move-object/from16 v19, v2

    move-object/from16 v22, v3

    goto/16 :goto_40e

    :cond_38c
    invoke-virtual {v2, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    if-nez v12, :cond_395

    goto :goto_386

    :cond_395
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    const/4 v14, 0x1

    if-le v13, v14, :cond_386

    check-cast v12, Ljava/lang/Iterable;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_3ae

    move-object/from16 v19, v2

    move-object/from16 v22, v3

    const/4 v13, 0x0

    goto :goto_3f3

    :cond_3ae
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-nez v14, :cond_3bd

    move-object/from16 v19, v2

    move-object/from16 v22, v3

    goto :goto_3f3

    :cond_3bd
    move-object v14, v13

    check-cast v14, Lcc/j;

    sget-object v15, Lgh/l;->j:Lcc/n;

    invoke-virtual {v15}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v11, v19

    check-cast v11, Ljava/util/List;

    iget-object v14, v14, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v11, v14}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v11

    :goto_3d0
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v19, v2

    move-object v2, v14

    check-cast v2, Lcc/j;

    invoke-virtual {v15}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v22, v3

    move-object/from16 v3, v21

    check-cast v3, Ljava/util/List;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v3, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    if-ge v11, v2, :cond_3ed

    move v11, v2

    move-object v13, v14

    :cond_3ed
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_409

    :goto_3f3
    check-cast v13, Lcc/j;

    if-eqz v13, :cond_40e

    iget-object v2, v13, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v2, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_406

    :goto_3ff
    move-object/from16 v2, v19

    move-object/from16 v3, v22

    const/4 v11, 0x0

    goto/16 :goto_36f

    :cond_406
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_40e

    :cond_409
    move-object/from16 v2, v19

    move-object/from16 v3, v22

    goto :goto_3d0

    :cond_40e
    :goto_40e
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3ff

    :cond_412
    iput-object v8, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_414
    sget-object v2, Lkg/g3;->T2:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v2, v14}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    if-eqz v2, :cond_4d3

    const/4 v4, 0x2

    new-array v8, v4, [C

    fill-array-data v8, :array_9f6

    const/4 v4, 0x6

    invoke-static {v2, v8, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_435
    :goto_435
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_45a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_448

    goto :goto_450

    :cond_448
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_450
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_435

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_435

    :cond_45a
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_461

    goto :goto_462

    :cond_461
    const/4 v4, 0x0

    :goto_462
    if-nez v4, :cond_465

    goto :goto_4d1

    :cond_465
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_473
    if-ge v9, v8, :cond_490

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_473

    :cond_490
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_49e
    if-ge v10, v9, :cond_4b8

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49e

    :cond_4b8
    iget-object v4, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Iterable;

    new-instance v9, Ldc/r;

    invoke-direct {v9, v4}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v4, Lgh/g;

    const/4 v10, 0x0

    invoke-direct {v4, v10, v2, v8}, Lgh/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v9, v4}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    invoke-static {v2}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :goto_4d1
    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_4d3
    sget-object v2, Lkg/g3;->U2:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v2, v14}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_659

    const/4 v4, 0x2

    new-array v8, v4, [C

    fill-array-data v8, :array_9fc

    const/4 v4, 0x6

    invoke-static {v2, v8, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4f2
    :goto_4f2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_517

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_505

    goto :goto_50d

    :cond_505
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_50d
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4f2

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4f2

    :cond_517
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_51e

    goto :goto_51f

    :cond_51e
    const/4 v4, 0x0

    :goto_51f
    if-nez v4, :cond_523

    goto/16 :goto_657

    :cond_523
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_531
    if-ge v9, v8, :cond_54e

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_531

    :cond_54e
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_55c
    if-ge v10, v9, :cond_576

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_55c

    :cond_576
    iget-object v3, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ldc/r;

    invoke-direct {v4, v3}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v3, Lah/o5;

    const/4 v9, 0x3

    invoke-direct {v3, v9}, Lah/o5;-><init>(I)V

    invoke-static {v4, v3}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v3

    new-instance v4, Lwc/f$a;

    invoke-direct {v4, v3}, Lwc/f$a;-><init>(Lwc/f;)V

    :cond_58e
    :goto_58e
    invoke-virtual {v4}, Lwc/f$a;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_657

    invoke-virtual {v4}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    iget-object v9, v3, Lng/e;->c:Ljava/lang/String;

    new-instance v10, Lkotlin/jvm/internal/a0;

    invoke-direct {v10}, Lkotlin/jvm/internal/a0;-><init>()V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_5a9

    move-object v11, v9

    goto :goto_5b1

    :cond_5a9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    :goto_5b1
    iput-object v11, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v11, Ldc/r;

    invoke-direct {v11, v2}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v12, Lgh/h;

    const/4 v13, 0x0

    invoke-direct {v12, v10, v13}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11, v12}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v11

    new-instance v12, Lwc/f$a;

    invoke-direct {v12, v11}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_5c7
    invoke-virtual {v12}, Lwc/f$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5fa

    invoke-virtual {v12}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    invoke-static {v13, v9}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v13, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    invoke-static {v11, v13}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_5c7

    :cond_5fa
    new-instance v11, Ldc/r;

    invoke-direct {v11, v8}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v12, Lgh/i;

    const/4 v13, 0x0

    invoke-direct {v12, v10, v13}, Lgh/i;-><init>(Lkotlin/jvm/internal/a0;I)V

    invoke-static {v11, v12}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v11

    new-instance v12, Lwc/f$a;

    invoke-direct {v12, v11}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_60e
    invoke-virtual {v12}, Lwc/f$a;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_641

    invoke-virtual {v12}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    invoke-static {v13, v9}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v13, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    invoke-static {v11, v13}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_60e

    :cond_641
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_58e

    iget-object v10, v3, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_58e

    iput-object v9, v3, Lng/e;->c:Ljava/lang/String;

    const/4 v10, 0x0

    invoke-virtual {v3, v10, v9}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_58e

    :cond_657
    :goto_657
    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_659
    sget-object v2, Lkg/g3;->o1:Lkg/g3;

    const/4 v14, 0x1

    invoke-virtual {v2, v14}, Lkg/g3;->l(Z)Z

    move-result v2

    const/16 v3, 0x7c

    const/16 v4, 0x5b

    const/16 v8, 0x5d

    if-eqz v2, :cond_771

    iget-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_670
    :goto_670
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_771

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lng/e;

    iget-object v10, v9, Lng/e;->c:Ljava/lang/String;

    const/16 v11, 0x3a

    const/4 v12, 0x6

    const/4 v13, 0x0

    invoke-static {v10, v11, v13, v12}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v14

    if-lez v14, :cond_6e8

    add-int/lit8 v11, v14, -0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-eqz v11, :cond_6a6

    add-int/lit8 v11, v14, 0x1

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_6a6

    invoke-virtual {v10, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isDigit(C)Z

    move-result v11

    if-nez v11, :cond_6e8

    :cond_6a6
    const/4 v13, 0x0

    invoke-virtual {v10, v13, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    :goto_6b4
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v12, v13, :cond_6c8

    invoke-virtual {v11, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isDigit(C)Z

    move-result v13

    if-eqz v13, :cond_6c5

    goto :goto_6e8

    :cond_6c5
    add-int/lit8 v12, v12, 0x1

    goto :goto_6b4

    :cond_6c8
    add-int/lit8 v11, v14, 0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_6e3

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-le v12, v14, :cond_6e3

    goto :goto_6e4

    :cond_6e3
    const/4 v11, 0x0

    :goto_6e4
    if-nez v11, :cond_6e7

    goto :goto_6e8

    :cond_6e7
    move-object v10, v11

    :cond_6e8
    :goto_6e8
    const/4 v12, 0x6

    const/4 v13, 0x0

    invoke-static {v10, v3, v13, v12}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result v11

    if-ltz v11, :cond_710

    add-int/lit8 v12, v11, 0x1

    invoke-virtual {v10, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_70b

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-le v13, v11, :cond_70b

    goto :goto_70c

    :cond_70b
    const/4 v12, 0x0

    :goto_70c
    if-nez v12, :cond_70f

    goto :goto_710

    :cond_70f
    move-object v10, v12

    :cond_710
    :goto_710
    invoke-static {v10, v8}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v11

    if-eqz v11, :cond_759

    const/4 v12, 0x6

    const/4 v13, 0x0

    invoke-static {v10, v4, v13, v12}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result v11

    if-lez v11, :cond_759

    add-int/lit8 v12, v11, 0x1

    const/4 v14, 0x1

    invoke-static {v14, v12, v10}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v13

    if-lez v13, :cond_759

    const/4 v13, 0x0

    :goto_72c
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v13, v14, :cond_740

    invoke-virtual {v12, v13}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isDigit(C)Z

    move-result v14

    if-eqz v14, :cond_73d

    goto :goto_759

    :cond_73d
    add-int/lit8 v13, v13, 0x1

    goto :goto_72c

    :cond_740
    const/4 v13, 0x0

    invoke-virtual {v10, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_754

    goto :goto_755

    :cond_754
    const/4 v11, 0x0

    :goto_755
    if-nez v11, :cond_758

    goto :goto_759

    :cond_758
    move-object v10, v11

    :cond_759
    :goto_759
    iget-object v11, v9, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_670

    invoke-static {v10}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_670

    iput-object v10, v9, Lng/e;->c:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-virtual {v9, v11, v10}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v9, Lcc/r;->a:Lcc/r;

    goto/16 :goto_670

    :cond_771
    const/4 v11, 0x0

    sget-object v2, Lkg/f3;->X:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->a()Z

    move-result v2

    if-eqz v2, :cond_94c

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v9, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Iterable;

    new-instance v10, Ldc/r;

    invoke-direct {v10, v9}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v9, Lch/b;

    const/4 v12, 0x2

    invoke-direct {v9, v12}, Lch/b;-><init>(I)V

    invoke-static {v10, v9}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v9

    new-instance v10, Lwc/f$a;

    invoke-direct {v10, v9}, Lwc/f$a;-><init>(Lwc/f;)V

    invoke-virtual {v10}, Lwc/f$a;->hasNext()Z

    move-result v9

    if-nez v9, :cond_7a0

    sget-object v9, Ldc/w;->a:Ldc/w;

    goto :goto_7c6

    :cond_7a0
    invoke-virtual {v10}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v10}, Lwc/f$a;->hasNext()Z

    move-result v12

    if-nez v12, :cond_7af

    invoke-static {v9}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    goto :goto_7c6

    :cond_7af
    new-instance v12, Ljava/util/LinkedHashSet;

    invoke-direct {v12}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v12, v9}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    :goto_7b7
    invoke-virtual {v10}, Lwc/f$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7c5

    invoke-virtual {v10}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v12, v9}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_7b7

    :cond_7c5
    move-object v9, v12

    :goto_7c6
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7ca
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_923

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/c;

    iget-object v12, v10, Lng/c;->b:Ljava/lang/String;

    invoke-static {v12, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v13

    if-eqz v13, :cond_819

    const/4 v14, 0x1

    new-array v13, v14, [C

    const/16 v20, 0x0

    aput-char v3, v13, v20

    const/4 v14, 0x2

    invoke-static {v12, v13, v14}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    new-instance v13, Ljava/util/ArrayList;

    invoke-static {v12}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_7f9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_811

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7f9

    :cond_811
    move-object v3, v13

    const/16 v13, 0x3a

    :goto_814
    const/4 v14, 0x6

    const/16 v17, 0x5b

    goto/16 :goto_8a6

    :cond_819
    const/16 v13, 0x3a

    invoke-static {v12, v13}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v14

    if-eqz v14, :cond_856

    const/4 v14, 0x1

    new-array v15, v14, [C

    const/16 v20, 0x0

    aput-char v13, v15, v20

    const/4 v14, 0x2

    invoke-static {v12, v15, v14}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v12

    check-cast v12, Ljava/lang/Iterable;

    new-instance v14, Ljava/util/ArrayList;

    invoke-static {v12}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_83c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_854

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v15}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_83c

    :cond_854
    move-object v3, v14

    goto :goto_814

    :cond_856
    invoke-static {v12, v8}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v14

    if-eqz v14, :cond_8a3

    const/4 v14, 0x6

    const/4 v15, 0x0

    invoke-static {v12, v4, v15, v14}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v16

    if-lez v16, :cond_8a0

    const/4 v3, 0x1

    invoke-static {v3, v12}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/16 v17, 0x5b

    new-array v4, v3, [C

    aput-char v17, v4, v15

    const/4 v3, 0x2

    invoke-static {v12, v4, v3}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v12

    invoke-direct {v3, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_883
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_89b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_883

    :cond_89b
    invoke-static {v3}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_8a6

    :cond_8a0
    :goto_8a0
    const/16 v17, 0x5b

    goto :goto_8a5

    :cond_8a3
    const/4 v14, 0x6

    goto :goto_8a0

    :goto_8a5
    move-object v3, v11

    :goto_8a6
    if-eqz v3, :cond_919

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v12, 0x2

    if-ne v4, v12, :cond_8d7

    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    instance-of v12, v4, Ljava/util/Collection;

    if-eqz v12, :cond_8c0

    move-object v12, v4

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_8c0

    goto :goto_8d8

    :cond_8c0
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8c4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8d8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_8d7

    goto :goto_8c4

    :cond_8d7
    move-object v3, v11

    :cond_8d8
    :goto_8d8
    if-eqz v3, :cond_919

    const/4 v15, 0x0

    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v12, 0x1

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    if-nez v12, :cond_8f0

    move-object v12, v3

    goto :goto_8f8

    :cond_8f0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_8f8
    iget-object v8, v10, Lng/c;->a:Log/i;

    new-instance v11, Lng/c;

    invoke-direct {v11, v8, v12, v3}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->i:Lah/v1;

    invoke-virtual {v3, v11}, Lah/v1;->k(Lng/c;)Lah/r;

    move-result-object v8

    iget-object v10, v8, Lah/r;->g:Ljava/lang/String;

    if-nez v10, :cond_91a

    iput-object v4, v8, Lah/r;->g:Ljava/lang/String;

    sget-object v4, Lcc/r;->a:Lcc/r;

    invoke-virtual {v3}, Lah/v1;->m()V

    goto :goto_91a

    :cond_919
    const/4 v15, 0x0

    :cond_91a
    :goto_91a
    const/16 v3, 0x7c

    const/16 v4, 0x5b

    const/16 v8, 0x5d

    const/4 v11, 0x0

    goto/16 :goto_7ca

    :cond_923
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_94c

    iget-object v3, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_931
    :goto_931
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    iget-object v8, v4, Lng/e;->f:Lng/c;

    invoke-virtual {v2, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/c;

    if-eqz v8, :cond_931

    iput-object v8, v4, Lng/e;->f:Lng/c;

    sget-object v4, Lcc/r;->a:Lcc/r;

    goto :goto_931

    :cond_94c
    iget-object v2, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    :goto_950
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v4, "\u2026"

    if-eqz v3, :cond_996

    if-eqz v6, :cond_970

    iget-object v2, v1, Log/a0$a;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026\u26a0ERR"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_970
    iget-object v2, v1, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_975

    goto :goto_976

    :cond_975
    const/4 v2, 0x0

    :goto_976
    invoke-virtual {v2}, Log/m;->y()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_995

    if-eqz v6, :cond_995

    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_995
    return-object v5

    :cond_996
    if-eqz v6, :cond_9b3

    iget-object v3, v1, Log/a0$a;->d:Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9b3
    iget-object v3, v1, Log/a0$a;->j:Log/m;

    if-eqz v3, :cond_9b9

    move-object v4, v3

    goto :goto_9ba

    :cond_9b9
    const/4 v4, 0x0

    :goto_9ba
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v4, Lvg/k;

    if-nez v3, :cond_9dc

    sget-object v3, Lag/g0;->c:Lcc/n;

    const/16 v18, 0x2

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    new-instance v5, Lcg/d;

    const/4 v14, 0x1

    invoke-direct {v5, v1, v2, v0, v14}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, v4, v5}, Lag/g0;->c(JLpc/a;)V

    :cond_9dc
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9e3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9f4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    iget v5, v1, Log/a0$a;->a:I

    iput v5, v4, Lng/e;->m:I

    goto :goto_9e3

    :cond_9f4
    return-object v2

    nop

    :array_9f6
    .array-data 2
        0x2cs
        0x3bs
    .end array-data

    :array_9fc
    .array-data 2
        0x2cs
        0x3bs
    .end array-data
.end method

.method public final run()V
    .registers 22

    move-object/from16 v1, p0

    sget-object v0, Ldc/u;->a:Ldc/u;

    iget v2, v1, Lgh/l;->g:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, v1, Lgh/l;->g:I

    sget v2, Ljg/a;->b:I

    const/4 v4, 0x2

    and-int/2addr v2, v4

    const-wide/16 v5, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-ne v2, v4, :cond_1bb

    sget v2, Ljg/a;->b:I

    and-int/2addr v2, v7

    if-ne v2, v7, :cond_1e

    goto/16 :goto_1bb

    :cond_1e
    sget-boolean v2, Lkg/a;->n:Z

    if-eqz v2, :cond_31

    sget-object v2, Lkg/f3;->m0:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->a()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-static {}, Lvh/q1;->a()Z

    move-result v2

    if-nez v2, :cond_31

    goto :goto_95

    :cond_31
    sget-object v2, Lkg/f3;->V:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->a()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-static {}, Lvh/p;->h()Z

    move-result v2

    if-nez v2, :cond_40

    goto :goto_95

    :cond_40
    iget-object v2, v1, Lgh/l;->f:Log/a0$a;

    if-eqz v2, :cond_46

    goto/16 :goto_1bb

    :cond_46
    iget-boolean v2, v1, Lgh/l;->e:Z

    if-nez v2, :cond_65

    sget v2, Ljg/a;->b:I

    and-int/2addr v2, v8

    if-ne v2, v8, :cond_65

    iget v2, v1, Lgh/l;->g:I

    iget v11, v1, Lgh/l;->h:I

    rem-int/2addr v2, v11

    add-int/lit8 v12, v11, -0x1

    if-ne v2, v12, :cond_65

    int-to-double v11, v11

    const-wide v13, 0x3ff6666666666666L    # 1.4

    mul-double v11, v11, v13

    double-to-int v2, v11

    iput v2, v1, Lgh/l;->h:I

    goto/16 :goto_1bb

    :cond_65
    sget-object v2, Log/a0;->c:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    instance-of v11, v2, Ljava/util/Collection;

    if-eqz v11, :cond_77

    move-object v11, v2

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_77

    goto :goto_95

    :cond_77
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_95

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Log/a0$a;

    iget-object v11, v11, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_8c

    goto :goto_8d

    :cond_8c
    move-object v11, v9

    :goto_8d
    invoke-virtual {v11}, Log/m;->K()Z

    move-result v11

    if-eqz v11, :cond_7b

    goto/16 :goto_1bb

    :cond_95
    :goto_95
    sget-object v0, Lgh/l;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Lgh/l;->a()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v7, 0x0

    :cond_a5
    :goto_a5
    if-ge v7, v4, :cond_153

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Log/a0$a;

    sget-object v11, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v11

    if-eqz v11, :cond_ea

    iget-object v11, v8, Log/a0$a;->m:Lag/z;

    const-string v12, "rldmn"

    invoke-virtual {v11, v12}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_d9

    const/16 v12, 0xa

    invoke-static {v12, v11}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_d9

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v12

    if-lez v12, :cond_d6

    goto :goto_d7

    :cond_d6
    move-object v11, v9

    :goto_d7
    if-nez v11, :cond_fd

    :cond_d9
    iget-object v11, v8, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_de

    goto :goto_df

    :cond_de
    move-object v11, v9

    :goto_df
    invoke-virtual {v11}, Log/m;->e()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    if-lez v11, :cond_fc

    goto :goto_fa

    :cond_ea
    iget-object v11, v8, Log/a0$a;->j:Log/m;

    if-eqz v11, :cond_ef

    goto :goto_f0

    :cond_ef
    move-object v11, v9

    :goto_f0
    invoke-virtual {v11}, Log/m;->e()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    if-lez v11, :cond_fc

    :goto_fa
    move-object v11, v12

    goto :goto_fd

    :cond_fc
    move-object v11, v9

    :cond_fd
    :goto_fd
    if-eqz v11, :cond_14b

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_103
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_11d

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lcc/j;

    iget-object v14, v14, Lcc/j;->a:Ljava/lang/Object;

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    iget v15, v8, Log/a0$a;->a:I

    if-ne v14, v15, :cond_103

    goto :goto_11e

    :cond_11d
    move-object v13, v9

    :goto_11e
    check-cast v13, Lcc/j;

    if-eqz v13, :cond_12b

    iget-object v12, v13, Lcc/j;->b:Ljava/lang/Object;

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    goto :goto_12c

    :cond_12b
    move-wide v12, v5

    :goto_12c
    iget-wide v14, v1, Lgh/l;->c:J

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    sget-object v14, Lag/g0;->c:Lcc/n;

    invoke-static {v11}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v14

    add-long/2addr v14, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v16, Lag/g0;->a:J

    add-long v12, v12, v16

    cmp-long v16, v14, v12

    if-gez v16, :cond_14b

    new-instance v12, Lcc/j;

    invoke-direct {v12, v8, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_14c

    :cond_14b
    move-object v12, v9

    :goto_14c
    if-eqz v12, :cond_a5

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a5

    :cond_153
    sget-object v2, Lsc/d;->a:Lsc/d$a;

    invoke-static {v3, v2}, Ldc/s;->o0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-eqz v2, :cond_5c9

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Log/a0$a;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    sget-object v2, Lag/g0;->c:Lcc/n;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_173
    :goto_173
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_190

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcc/j;

    iget-object v6, v6, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget v7, v3, Log/a0$a;->a:I

    if-ne v6, v7, :cond_173

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_173

    :cond_190
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->removeAll(Ljava/util/Collection;)Z

    iget v2, v3, Log/a0$a;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lgh/k;

    invoke-direct {v0, v3, v10}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void

    :cond_1bb
    :goto_1bb
    sget v2, Ljg/a;->b:I

    and-int/lit8 v2, v2, -0x11

    sget v11, Ljg/a;->b:I

    if-eq v2, v11, :cond_1cf

    sput v2, Ljg/a;->b:I

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lbg/d;

    invoke-direct {v2, v4}, Lbg/d;-><init>(I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :cond_1cf
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "100"

    invoke-static {v2}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1e2

    goto :goto_1e8

    :cond_1e2
    :try_start_1e2
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_1e6
    .catch Ljava/lang/NumberFormatException; {:try_start_1e2 .. :try_end_1e6} :catch_1e7

    goto :goto_1e8

    :catch_1e7
    nop

    :goto_1e8
    iput-wide v5, v1, Lgh/l;->d:J

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-boolean v2, v1, Lgh/l;->e:Z

    if-nez v2, :cond_343

    iget-boolean v2, v1, Lgh/l;->b:Z

    if-eqz v2, :cond_343

    sget-object v2, Lkg/g3;->V2:Lkg/g3;

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_343

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v2

    if-eqz v2, :cond_343

    sget-object v2, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    sget-object v5, Lkg/g3;->L:Lkg/g3;

    invoke-virtual {v5, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v5

    const-string v6, "no"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_219

    goto/16 :goto_2bb

    :cond_219
    sget-object v5, Lcg/l;->f:Lcg/l;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v9}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v5

    if-nez v5, :cond_226

    goto/16 :goto_2bb

    :cond_226
    sget-object v5, Lcg/l;->g:Lcg/l;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v5, v9}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v5

    if-nez v5, :cond_233

    goto/16 :goto_2bb

    :cond_233
    iget-object v5, v5, Lcg/w;->d:Lcg/r;

    check-cast v5, Lcg/s;

    if-eqz v5, :cond_2bb

    iget-object v5, v5, Lcg/s;->b:[B

    if-eqz v5, :cond_2bb

    array-length v6, v5

    if-nez v6, :cond_241

    move-object v5, v9

    :cond_241
    if-nez v5, :cond_245

    goto/16 :goto_2bb

    :cond_245
    invoke-static {v5}, Loe/g;->c([B)Loe/m;

    move-result-object v5

    :try_start_249
    new-instance v6, Lag/m;

    invoke-direct {v6, v5}, Lag/m;-><init>(Loe/m;)V

    invoke-virtual {v5}, Loe/m;->v()B

    move-result v11

    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v6, v12, v11}, Lmg/v;->b(Lag/m;Ljava/util/HashMap;B)Lng/e;

    move-result-object v6

    sget-object v11, Log/a0;->c:Ljava/util/List;

    check-cast v11, Ljava/lang/Iterable;

    instance-of v12, v11, Ljava/util/Collection;

    if-eqz v12, :cond_270

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_270

    goto :goto_2b1

    :catchall_26d
    move-exception v0

    move-object v2, v0

    goto :goto_2b5

    :cond_270
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_274
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2b1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Log/a0$a;

    iget v12, v12, Log/a0$a;->a:I

    iget v13, v6, Lng/e;->m:I

    if-ne v12, v13, :cond_274

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v11
    :try_end_28a
    .catchall {:try_start_249 .. :try_end_28a} :catchall_26d

    if-eqz v11, :cond_2ab

    :try_start_28c
    sget-object v11, Lag/g0;->c:Lcc/n;

    sget-object v11, Lah/e2;->a:Lah/e2;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lah/e2;->e:Lah/i0;

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v11, v6, v3}, Lah/i0;->e(Ljava/util/List;Z)V

    invoke-static {v8, v3}, Ljg/a;->a(IZ)V

    invoke-static {v4, v3}, Ljg/a;->a(IZ)V
    :try_end_2a2
    .catchall {:try_start_28c .. :try_end_2a2} :catchall_2a6

    :try_start_2a2
    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_2ab

    :catchall_2a6
    move-exception v0

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0

    :cond_2ab
    :goto_2ab
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_2ad
    .catchall {:try_start_2a2 .. :try_end_2ad} :catchall_26d

    invoke-virtual {v5}, Loe/m;->close()V

    goto :goto_2bb

    :cond_2b1
    :goto_2b1
    invoke-virtual {v5}, Loe/m;->close()V

    goto :goto_2bb

    :goto_2b5
    :try_start_2b5
    throw v2
    :try_end_2b6
    .catchall {:try_start_2b5 .. :try_end_2b6} :catchall_2b6

    :catchall_2b6
    move-exception v0

    invoke-static {v5, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_2bb
    :goto_2bb
    sget-object v2, Log/a0;->c:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2cc
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2e2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Log/a0$a;

    iget v6, v6, Log/a0$a;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2cc

    :cond_2e2
    invoke-static {v5}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v2

    sget-object v5, Lmg/t$b;->e:Lmg/t$b;

    invoke-virtual {v5}, Lmg/t$b;->a()Ljava/util/ArrayList;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    :cond_2f6
    :goto_2f6
    if-ge v12, v11, :cond_313

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    move-object v14, v13

    check-cast v14, Lng/e;

    iget v14, v14, Lng/e;->m:I

    if-eqz v14, :cond_30f

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2f6

    :cond_30f
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2f6

    :cond_313
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_343

    sget-object v2, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v5

    if-eqz v5, :cond_343

    :try_start_321
    sget-object v5, Lag/g0;->c:Lcc/n;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    invoke-virtual {v5, v6, v3}, Lah/i0;->e(Ljava/util/List;Z)V

    invoke-static {v8, v3}, Ljg/a;->a(IZ)V

    invoke-static {v4, v3}, Ljg/a;->a(IZ)V

    sget-object v5, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V
    :try_end_338
    .catchall {:try_start_321 .. :try_end_338} :catchall_33c

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    goto :goto_343

    :catchall_33c
    move-exception v0

    sget-object v2, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0

    :cond_343
    :goto_343
    invoke-virtual {v1}, Lgh/l;->a()Ljava/util/ArrayList;

    move-result-object v2

    const/4 v5, 0x5

    invoke-static {v2, v5}, Ldc/s;->T(Ljava/lang/Iterable;I)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v11, 0x0

    :cond_351
    :goto_351
    const/4 v12, 0x3

    if-ge v11, v6, :cond_38d

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v11, v11, 0x1

    check-cast v13, Ljava/util/List;

    iget-object v14, v1, Lgh/l;->a:Lpc/l;

    if-eqz v14, :cond_351

    move-object v15, v13

    check-cast v15, Ljava/lang/Iterable;

    new-instance v13, Lcg/f;

    invoke-direct {v13, v12}, Lcg/f;-><init>(I)V

    const/16 v20, 0x1f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v13

    invoke-static/range {v15 .. v20}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v15, "\u226b "

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "\u2026"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v14, v12}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_351

    :cond_38d
    iget-object v5, v1, Lgh/l;->a:Lpc/l;

    if-eqz v5, :cond_3a6

    new-instance v5, Landroid/util/SparseIntArray;

    invoke-direct {v5}, Landroid/util/SparseIntArray;-><init>()V

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    new-instance v11, Lch/g;

    invoke-direct {v11, v5, v3}, Lch/g;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v6, v9, v11}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    goto :goto_3a7

    :cond_3a6
    move-object v5, v9

    :goto_3a7
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_560

    iget-object v2, v1, Lgh/l;->f:Log/a0$a;

    if-eqz v2, :cond_444

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    const/16 v7, 0x33

    invoke-static {v6, v9, v10, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Lgh/m;

    invoke-direct {v7, v10}, Lgh/m;-><init>(I)V

    invoke-static {v6, v7}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3d4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3fb

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lng/e;

    iget v11, v11, Lng/e;->m:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_3f5

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3f5
    check-cast v13, Ljava/util/List;

    invoke-interface {v13, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d4

    :cond_3fb
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6, v7}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    iget v7, v2, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v2}, Lgh/l;->b(Log/a0$a;)Lcc/j;

    move-result-object v2

    if-eqz v2, :cond_414

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_413

    goto :goto_414

    :cond_413
    move-object v0, v2

    :cond_414
    :goto_414
    invoke-interface {v6, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Log/a0;->c:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_424
    :goto_424
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_560

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Log/a0$a;

    iget v7, v7, Log/a0$a;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    if-eqz v7, :cond_424

    check-cast v7, Ljava/util/Collection;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_424

    :cond_444
    invoke-virtual {v1}, Lgh/l;->a()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v11, 0x0

    :goto_452
    if-ge v11, v6, :cond_4ca

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v11, v11, 0x1

    check-cast v13, Log/a0$a;

    iget-object v14, v13, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v14, :cond_477

    const-string v15, "://"

    invoke-static {v14, v15}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_477

    const-string v15, "/"

    invoke-static {v14, v15}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_477

    const-string v15, ":"

    invoke-static {v14, v15}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_478

    :cond_477
    move-object v14, v9

    :goto_478
    if-nez v14, :cond_48b

    new-array v14, v3, [Log/a0$a;

    aput-object v13, v14, v10

    invoke-static {v14}, Ldc/l;->J([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v13

    new-instance v14, Lcc/j;

    invoke-direct {v14, v9, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c7

    :cond_48b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v15

    const/4 v9, 0x0

    :goto_490
    if-ge v9, v15, :cond_4a7

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    add-int/lit8 v9, v9, 0x1

    move-object/from16 v4, v17

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v4, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a5

    goto :goto_4a9

    :cond_4a5
    const/4 v4, 0x2

    goto :goto_490

    :cond_4a7
    const/16 v17, 0x0

    :goto_4a9
    move-object/from16 v4, v17

    check-cast v4, Lcc/j;

    if-nez v4, :cond_4c0

    new-array v4, v3, [Log/a0$a;

    aput-object v13, v4, v10

    invoke-static {v4}, Ldc/l;->J([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    new-instance v9, Lcc/j;

    invoke-direct {v9, v14, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c7

    :cond_4c0
    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4c7
    const/4 v4, 0x2

    const/4 v9, 0x0

    goto :goto_452

    :cond_4ca
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v9, 0x0

    :goto_4d8
    if-ge v9, v6, :cond_4ea

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    check-cast v11, Lcc/j;

    iget-object v11, v11, Lcc/j;->b:Ljava/lang/Object;

    check-cast v11, Ljava/util/List;

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4d8

    :cond_4ea
    new-instance v2, Lag/y;

    invoke-direct {v2}, Lag/y;-><init>()V

    sget-object v6, Lah/e2;->a:Lah/e2;

    new-instance v9, Ldc/r;

    invoke-direct {v9, v4}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v11, Lgh/n;

    invoke-direct {v11, v1, v2}, Lgh/n;-><init>(Lgh/l;Lag/y;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v11, v4}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-static {v4}, Ldc/a0;->c(I)I

    move-result v4

    if-ge v4, v7, :cond_514

    goto :goto_515

    :cond_514
    move v7, v4

    :goto_515
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v7}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_51e
    move-object v6, v2

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_535

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    iget-object v7, v6, Lcc/j;->a:Ljava/lang/Object;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_51e

    :cond_535
    new-instance v2, Ljava/util/ArrayList;

    const/16 v6, 0x3e8

    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    :cond_541
    :goto_541
    if-ge v7, v6, :cond_55f

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v7, v7, 0x1

    check-cast v9, Log/a0$a;

    iget v9, v9, Log/a0$a;->a:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_541

    check-cast v9, Ljava/util/Collection;

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_541

    :cond_55f
    move-object v0, v2

    :cond_560
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v4, 0x100

    if-eqz v2, :cond_5bd

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {v4, v3}, Ljg/a;->a(IZ)V

    iget-boolean v2, v1, Lgh/l;->e:Z

    if-eqz v2, :cond_5ba

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    invoke-virtual {v2, v0, v10}, Lah/i0;->e(Ljava/util/List;Z)V

    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v2, v0, Ljava/util/Collection;

    if-eqz v2, :cond_58d

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_58d

    goto :goto_5a2

    :cond_58d
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_591
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget-boolean v2, v2, Log/a0$a;->n:Z

    if-nez v2, :cond_591

    const/4 v3, 0x0

    :cond_5a2
    :goto_5a2
    invoke-static {v8, v3}, Ljg/a;->a(IZ)V

    sget v0, Ljg/a;->b:I

    and-int/lit8 v0, v0, -0x3

    sget v2, Ljg/a;->b:I

    if-eq v0, v2, :cond_5ba

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    const/4 v2, 0x2

    invoke-direct {v0, v2}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_5ba
    iput-boolean v10, v1, Lgh/l;->b:Z

    return-void

    :cond_5bd
    sget-object v2, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v6

    if-nez v6, :cond_5d6

    iget-boolean v6, v1, Lgh/l;->e:Z

    if-nez v6, :cond_5ca

    :cond_5c9
    return-void

    :cond_5ca
    iget-object v6, v1, Lgh/l;->a:Lpc/l;

    if-eqz v6, :cond_5d3

    const-string v7, "db busy, waiting to apply data.."

    invoke-interface {v6, v7}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5d3
    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->acquire()V

    :cond_5d6
    :try_start_5d6
    iget-object v2, v1, Lgh/l;->a:Lpc/l;

    if-eqz v2, :cond_5e3

    const-string v6, "\ud83d\udcbe applying\u2026"

    invoke-interface {v2, v6}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5e3

    :catchall_5e0
    move-exception v0

    goto/16 :goto_6c3

    :cond_5e3
    :goto_5e3
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    invoke-virtual {v2, v0, v10}, Lah/i0;->e(Ljava/util/List;Z)V

    sget-object v2, Log/a0;->c:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    instance-of v6, v2, Ljava/util/Collection;

    if-eqz v6, :cond_600

    move-object v6, v2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_600

    :cond_5fe
    const/4 v2, 0x1

    goto :goto_615

    :cond_600
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_604
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5fe

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Log/a0$a;

    iget-boolean v6, v6, Log/a0$a;->n:Z

    if-nez v6, :cond_604

    const/4 v2, 0x0

    :goto_615
    if-ne v2, v3, :cond_61b

    sget v2, Ljg/a;->b:I

    or-int/2addr v2, v8

    goto :goto_621

    :cond_61b
    if-nez v2, :cond_6bd

    sget v2, Ljg/a;->b:I

    and-int/lit8 v2, v2, -0x5

    :goto_621
    sget v6, Ljg/a;->b:I

    if-eq v2, v6, :cond_632

    sput v2, Ljg/a;->b:I

    sget-object v2, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v2, Lbg/d;

    const/4 v6, 0x2

    invoke-direct {v2, v6}, Lbg/d;-><init>(I)V

    invoke-static {v2}, Lah/d1;->b(Lpc/l;)V

    :cond_632
    const/4 v2, 0x2

    invoke-static {v2, v3}, Ljg/a;->a(IZ)V

    invoke-static {v4, v10}, Ljg/a;->a(IZ)V
    :try_end_639
    .catchall {:try_start_5d6 .. :try_end_639} :catchall_5e0

    sget-object v4, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v4}, Ljava/util/concurrent/Semaphore;->release()V

    iget-object v4, v1, Lgh/l;->a:Lpc/l;

    if-eqz v4, :cond_64c

    if-eqz v5, :cond_64c

    new-instance v6, Lah/v;

    invoke-direct {v6, v2, v5, v4}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6}, Lag/g0;->d(Lpc/a;)V

    :cond_64c
    sget-object v4, Lmg/t$b;->e:Lmg/t$b;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Lah/z3;

    invoke-direct {v5, v2, v4, v0}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lgh/k;

    invoke-direct {v0, v5, v12}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    iput-wide v4, v1, Lgh/l;->c:J

    iget-boolean v0, v1, Lgh/l;->b:Z

    if-eqz v0, :cond_678

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/z2;

    invoke-direct {v0, v8}, Lah/z2;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    goto :goto_682

    :cond_678
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lfh/d;

    invoke-direct {v0, v3}, Lfh/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :goto_682
    sget-object v0, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    const/16 v0, 0x2710

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v4, Lah/s;

    invoke-direct {v4, v10}, Lah/s;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v4}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v0, Lah/s;

    invoke-direct {v0, v3}, Lah/s;-><init>(I)V

    invoke-static {v4, v5, v0}, Lag/g0;->c(JLpc/a;)V

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    iget-object v0, v1, Lgh/l;->a:Lpc/l;

    if-eqz v0, :cond_6ba

    const-string v2, "\ud83c\udfc1 finished"

    invoke-interface {v0, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6ba
    iput-boolean v10, v1, Lgh/l;->b:Z

    return-void

    :cond_6bd
    :try_start_6bd
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
    :try_end_6c3
    .catchall {:try_start_6bd .. :try_end_6c3} :catchall_5e0

    :goto_6c3
    sget-object v2, Lgh/l;->i:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0
.end method

###### Class gh.l.a (gh.l$a)
.class public final Lgh/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class gh.l.b (gh.l$b)
.class public final Lgh/l$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class gh.l.c (gh.l$c)
.class public final Lgh/l$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lng/e;

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_13

    :cond_b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_13
    check-cast p2, Lng/e;

    iget-object p2, p2, Lng/e;->c:Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_26

    :cond_1e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_26
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
