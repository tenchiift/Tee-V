###### Class ah.b3 (ah.b3)
.class public final Lah/b3;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ldg/a;",
            ">;"
        }
    .end annotation
.end field

.field public static b:Ldg/a;

.field public static final c:Z

.field public static final d:I

.field public static final e:I

.field public static final f:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Ldg/a;

    const-string v1, "default"

    const/16 v2, 0x18

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v1, v3, v2, v4}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    sput-object v0, Lah/b3;->b:Ldg/a;

    sget-boolean v0, Lkg/v0$a;->k:Z

    sput-boolean v0, Lah/b3;->c:Z

    const/16 v0, 0x8

    sput v0, Lah/b3;->d:I

    const/16 v0, 0x824

    sput v0, Lah/b3;->e:I

    new-instance v0, Lah/z;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lah/z;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/b3;->f:Lcc/n;

    return-void
.end method

.method public static a()Z
    .registers 2

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public static b(Ldg/a;)I
    .registers 2

    iget-boolean v0, p0, Ldg/a;->f:Z

    if-eqz v0, :cond_7

    sget p0, Lah/b3;->d:I

    return p0

    :cond_7
    sget-object v0, Lah/b3;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iget-object p0, p0, Ldg/a;->d:Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_1e
    sget p0, Lah/b3;->e:I

    return p0
.end method

.method public static c()V
    .registers 8

    sget-boolean v0, Lah/b3;->c:Z

    if-nez v0, :cond_14

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v1, Lah/b3;->b:Ldg/a;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void

    :cond_14
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v1, Lcg/l;->n:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    const/16 v3, 0x18

    const-string v4, "default"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v1, :cond_2e

    iget-object v1, v1, Lcg/w;->d:Lcg/r;

    check-cast v1, Lcg/u;

    if-nez v1, :cond_3c

    :cond_2e
    new-instance v1, Lcg/u;

    new-instance v7, Ldg/a;

    invoke-direct {v7, v4, v5, v3, v6}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v1, v7}, Lcg/u;-><init>(Ljava/util/List;)V

    :cond_3c
    iget-object v1, v1, Lcg/u;->b:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ldg/a;

    iget-boolean v7, v7, Ldg/a;->c:Z

    if-eqz v7, :cond_49

    goto :goto_5c

    :cond_5b
    move-object v1, v2

    :goto_5c
    check-cast v1, Ldg/a;

    if-nez v1, :cond_70

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ldg/a;

    if-nez v1, :cond_70

    new-instance v1, Ldg/a;

    invoke-direct {v1, v4, v5, v3, v6}, Ldg/a;-><init>(Ljava/lang/String;IIZ)V

    :cond_70
    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    iget-boolean v0, v1, Ldg/a;->f:Z

    if-eqz v0, :cond_77

    goto :goto_7d

    :cond_77
    iget v0, v1, Ldg/a;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_7d
    sput-object v2, Lcg/k;->d:Ljava/lang/String;

    sget-object v0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    sget-object v0, Lcg/k;->c:Lag/z;

    invoke-virtual {v0}, Lag/z;->a()V

    sput-object v1, Lah/b3;->b:Ldg/a;

    invoke-static {}, Lah/b3;->a()Z

    move-result v0

    if-eqz v0, :cond_9b

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/w2;

    invoke-direct {v0, v5}, Lah/w2;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_9b
    return-void
.end method

.method public static d(Log/a0$a;)Z
    .registers 3

    iget-object p0, p0, Log/a0$a;->m:Lag/z;

    const-string v0, "prf"

    invoke-virtual {p0, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_11

    goto :goto_45

    :cond_11
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_45

    :cond_1c
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldg/a;

    iget v1, v1, Ldg/a;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    sget-object v0, Lah/b3;->b:Ldg/a;

    iget v0, v0, Ldg/a;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_45
    :goto_45
    const/4 p0, 0x1

    return p0
.end method

.method public static e(Ldg/a;)V
    .registers 6

    sget-boolean v0, Lah/b3;->c:Z

    if-eqz v0, :cond_4d

    iget-boolean v0, p0, Ldg/a;->f:Z

    if-eqz v0, :cond_9

    goto :goto_4d

    :cond_9
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ldg/a;

    iget v3, v3, Ldg/a;->a:I

    iget v4, p0, Ldg/a;->a:I

    if-eq v3, v4, :cond_14

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_2b
    invoke-static {v1, p0}, Ldc/s;->m0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object p0, Lcg/l;->n:Lcg/l;

    new-instance v0, Lcg/w;

    new-instance v1, Lcg/u;

    sget-object v2, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Lcg/u;-><init>(Ljava/util/List;)V

    const/4 v2, 0x7

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p0, v0}, Lcg/l;->a(Lcg/w;)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method public static f(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v1, Ldg/a;->b:Ljava/lang/String;

    iget-boolean v4, v1, Ldg/a;->f:Z

    new-instance v5, Lsh/h;

    const/4 v6, 0x0

    const/4 v7, 0x6

    invoke-direct {v5, v3, v6, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v3, 0x1

    iput-boolean v3, v5, Lsh/h;->b:Z

    new-instance v3, Lah/b3$b;

    invoke-direct {v3, v0, v2}, Lah/b3$b;-><init>(Landroid/app/Activity;Lpc/a;)V

    iput-object v3, v5, Lsh/h;->m:Lpc/a;

    iget-boolean v3, v1, Ldg/a;->c:Z

    if-nez v3, :cond_4c

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f130066

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    sget-object v16, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lah/b3$c;

    invoke-direct {v3, v1}, Lah/b3$c;-><init>(Ldg/a;)V

    const v22, 0xfbfe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_4c
    if-nez v4, :cond_e1

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f130136

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v3, 0x454

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lah/b3$d;

    invoke-direct {v3, v0, v1, v2}, Lah/b3$d;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const v22, 0xffae

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f130140

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1}, Lah/b3;->b(Ldg/a;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lah/b3$e;

    invoke-direct {v3, v0, v1, v2}, Lah/b3$e;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v3, v1, Ldg/a;->e:Ljava/lang/String;

    if-nez v3, :cond_ae

    const v3, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_ac
    move-object v7, v3

    goto :goto_ba

    :cond_ae
    const v3, 0x7f130535

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_ac

    :goto_ba
    new-instance v11, Lgg/a;

    const/16 v3, 0x28

    invoke-direct {v11, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/b3$f;

    invoke-direct {v3, v0, v1, v2}, Lah/b3$f;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const v22, 0xffcc

    const-string v6, "PIN"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_e1
    if-nez v4, :cond_119

    iget-boolean v3, v1, Ldg/a;->c:Z

    if-nez v3, :cond_119

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f13006a

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v3, 0x681

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lah/b3$g;

    invoke-direct {v3, v0, v1, v2}, Lah/b3$g;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const v22, 0xffae

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_119
    if-nez v4, :cond_152

    iget-boolean v3, v1, Ldg/a;->c:Z

    if-nez v3, :cond_152

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130170

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v3, 0x26

    invoke-direct {v11, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/b3$h;

    invoke-direct {v3, v1}, Lah/b3$h;-><init>(Ldg/a;)V

    const v22, 0xffde

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_152
    new-instance v1, Lah/b3$i;

    invoke-direct {v1, v0, v2}, Lah/b3$i;-><init>(Landroid/app/Activity;Lpc/a;)V

    iput-object v1, v5, Lsh/h;->o:Lpc/a;

    invoke-virtual {v5, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static g(Landroidx/fragment/app/FragmentActivity;)V
    .registers 22

    move-object/from16 v0, p0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13051f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lsh/h;

    new-instance v3, Lah/f0;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v4}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2, v1, v4, v3}, Lsh/h;-><init>(Ljava/lang/String;ZLpc/a;)V

    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Lah/k3;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lah/k3;-><init>(I)V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_32
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldg/a;

    iget-object v5, v3, Ldg/a;->b:Ljava/lang/String;

    invoke-static {v3}, Lah/b3;->b(Ldg/a;)I

    move-result v6

    move v7, v6

    iget-boolean v6, v3, Ldg/a;->c:Z

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v7, Lah/t2;

    invoke-direct {v7, v4, v3, v0}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffb6

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v3, v5

    const/4 v8, 0x0

    const/4 v5, 0x0

    move-object/from16 v18, v7

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v4, 0x0

    goto :goto_32

    :cond_77
    invoke-virtual {v2, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static h(Landroid/app/Activity;Lpc/a;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13051f

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    invoke-direct {v2, v3, v1, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v3, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v3}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Lah/b3$j;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-static {v3, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_2e
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_65

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldg/a;

    iget-object v5, v3, Ldg/a;->b:Ljava/lang/String;

    invoke-static {v3}, Lah/b3;->b(Ldg/a;)I

    move-result v6

    move v7, v6

    iget-boolean v6, v3, Ldg/a;->c:Z

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-instance v7, Lah/x2;

    invoke-direct {v7, v3, v0, v1, v4}, Lah/x2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v19, 0xffa6

    const/4 v4, 0x0

    move-object v3, v5

    const/4 v5, 0x0

    move-object/from16 v18, v7

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2e

    :cond_65
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130026

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x702

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v5, Lah/y2;

    invoke-direct {v5, v4, v0, v1}, Lah/y2;-><init>(ILandroid/app/Activity;Lpc/a;)V

    const v18, 0xffae

    move-object v1, v2

    move-object v2, v3

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/4 v0, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130336

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v2

    if-nez v2, :cond_f3

    invoke-static {}, Lah/b3;->a()Z

    move-result v2

    if-eqz v2, :cond_f3

    const v2, 0x7f1300dc

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lkg/f3;->R:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->a()Z

    move-result v3

    new-instance v4, Lah/z2;

    invoke-direct {v4, v0}, Lah/z2;-><init>(I)V

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v3, Lah/a3;

    invoke-direct {v3, v0}, Lah/a3;-><init>(I)V

    const v18, 0xfbfa

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_f3
    move-object/from16 v0, p0

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static i(Ldg/a;Lpc/a;)V
    .registers 8

    sget-boolean v0, Lah/b3;->c:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldg/a;

    iget v3, v1, Ldg/a;->a:I

    iget v4, p0, Ldg/a;->a:I

    if-ne v3, v4, :cond_1f

    const/4 v2, 0x1

    :cond_1f
    iput-boolean v2, v1, Ldg/a;->c:Z

    goto :goto_b

    :cond_22
    sget-object v0, Lcg/l;->n:Lcg/l;

    new-instance v1, Lcg/w;

    new-instance v3, Lcg/u;

    sget-object v4, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v4}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Lcg/u;-><init>(Ljava/util/List;)V

    const/4 v4, 0x7

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v3, v4}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v0, v1}, Lcg/l;->a(Lcg/w;)V

    sput-object p0, Lah/b3;->b:Ldg/a;

    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    iget-boolean v0, p0, Ldg/a;->f:Z

    if-eqz v0, :cond_42

    goto :goto_48

    :cond_42
    iget p0, p0, Ldg/a;->a:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    :goto_48
    sput-object v5, Lcg/k;->d:Ljava/lang/String;

    sget-object p0, Lcg/k;->b:Lcg/k$a;

    invoke-virtual {p0}, Landroid/util/LruCache;->evictAll()V

    sget-object p0, Lcg/k;->c:Lag/z;

    invoke-virtual {p0}, Lag/z;->a()V

    sget-object p0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object p0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    new-instance p0, Lah/r2;

    invoke-direct {p0, p1, v2}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

###### Class ah.b3.a (ah.b3$a)
.class public final Lah/b3$a;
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

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcc/j;

    iget-object p2, p2, Lcc/j;->a:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class ah.b3.b (ah.b3$b)
.class public final Lah/b3$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$b;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/b3$b;->b:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/b3$b;->a:Landroid/app/Activity;

    iget-object v1, p0, Lah/b3$b;->b:Lpc/a;

    invoke-static {v0, v1}, Lah/b3;->h(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.c (ah.b3$c)
.class public final Lah/b3$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ldg/a;


# direct methods
.method public constructor <init>(Ldg/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$c;->a:Ldg/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lah/q2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lah/q2;-><init>(I)V

    iget-object v1, p0, Lah/b3$c;->a:Ldg/a;

    invoke-static {v1, v0}, Lah/b3;->i(Ldg/a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.d (ah.b3$d)
.class public final Lah/b3$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/b3$d;->a:Ldg/a;

    iput-object p1, p0, Lah/b3$d;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/b3$d;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130136

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, p0, Lah/b3$d;->a:Ldg/a;

    iget-object v2, v1, Ldg/a;->b:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-static {v0, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v2, Lah/c3;

    iget-object v3, p0, Lah/b3$d;->c:Lpc/a;

    iget-object v5, p0, Lah/b3$d;->b:Landroid/app/Activity;

    invoke-direct {v2, v5, v1, v3}, Lah/c3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    invoke-virtual {v0, v5, v4, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.e (ah.b3$e)
.class public final Lah/b3$e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Ldg/a;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ldg/a;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$e;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/b3$e;->b:Ldg/a;

    iput-object p3, p0, Lah/b3$e;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130140

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/d3;

    iget-object v4, v0, Lah/b3$e;->a:Landroid/app/Activity;

    iget-object v5, v0, Lah/b3$e;->b:Ldg/a;

    iget-object v6, v0, Lah/b3$e;->c:Lpc/a;

    invoke-direct {v3, v4, v5, v6}, Lah/d3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const/4 v7, 0x4

    invoke-direct {v1, v2, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lah/b3;->f:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_30
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8b

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v7, v5, Ldg/a;->d:Ljava/lang/String;

    invoke-static {v7, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-instance v2, Lah/e3;

    invoke-direct {v2, v5, v3, v4, v6}, Lah/e3;-><init>(Ldg/a;Ljava/lang/String;Landroid/app/Activity;Lpc/a;)V

    const v18, 0xffb6

    move-object/from16 v17, v2

    move-object v2, v3

    const/4 v3, 0x0

    move-object v9, v4

    const/4 v4, 0x0

    move-object v10, v6

    const/4 v6, 0x0

    move-object v11, v5

    move v5, v7

    const/4 v7, 0x0

    move-object v12, v9

    const/4 v9, 0x0

    move-object v13, v10

    const/4 v10, 0x0

    move-object v14, v11

    const/4 v11, 0x0

    move-object v15, v12

    const/4 v12, 0x0

    move-object/from16 v16, v13

    const/4 v13, 0x0

    move-object/from16 v20, v14

    const/4 v14, 0x0

    move-object/from16 v21, v15

    const/4 v15, 0x0

    move-object/from16 v22, v16

    const/16 v16, 0x0

    move-object/from16 v0, v21

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object v4, v0

    move-object/from16 v5, v20

    move-object/from16 v6, v22

    move-object/from16 v0, p0

    goto :goto_30

    :cond_8b
    move-object v0, v4

    invoke-virtual {v1, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.f (ah.b3$f)
.class public final Lah/b3$f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ldg/a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/b3$f;->a:Ldg/a;

    iput-object p1, p0, Lah/b3$f;->b:Landroid/app/Activity;

    iput-object p3, p0, Lah/b3$f;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lsh/a3;

    const/4 v1, 0x0

    const/16 v2, 0xc

    const-string v3, "PIN"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v1, p0, Lah/b3$f;->a:Ldg/a;

    iget-object v2, v1, Ldg/a;->e:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-static {v0, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v2, Lah/f3;

    iget-object v3, p0, Lah/b3$f;->b:Landroid/app/Activity;

    iget-object v4, p0, Lah/b3$f;->c:Lpc/a;

    invoke-direct {v2, v3, v1, v4}, Lah/f3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    new-instance v5, Lah/g3;

    invoke-direct {v5, v3, v1, v4}, Lah/g3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    invoke-virtual {v0, v3, v2, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.g (ah.b3$g)
.class public final Lah/b3$g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Ldg/a;

.field public final synthetic c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ldg/a;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$g;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/b3$g;->b:Ldg/a;

    iput-object p3, p0, Lah/b3$g;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13006a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lah/h3;

    iget-object v0, p0, Lah/b3$g;->a:Landroid/app/Activity;

    iget-object v1, p0, Lah/b3$g;->b:Ldg/a;

    iget-object v2, p0, Lah/b3$g;->c:Lpc/a;

    invoke-direct {v7, v0, v1, v2}, Lah/h3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    new-instance v8, Lah/i3;

    invoke-direct {v8, v0, v1, v2}, Lah/i3;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const/16 v9, 0x1c

    iget-object v2, p0, Lah/b3$g;->a:Landroid/app/Activity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v9}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.h (ah.b3$h)
.class public final Lah/b3$h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ldg/a;


# direct methods
.method public constructor <init>(Ldg/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$h;->a:Ldg/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    iget-object v0, p0, Lah/b3$h;->a:Ldg/a;

    iget v0, v0, Ldg/a;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcg/z;->m:Lag/z;

    new-instance v1, Lah/z2;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lah/z2;-><init>(I)V

    invoke-static {v1}, Lcg/z$a;->a(Lpc/l;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcg/z;

    invoke-static {v2, v0}, Lcg/k;->d(Lcg/z;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcg/k;->k(Lcg/z;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1c

    :cond_31
    sget-object v0, Lcg/k;->c:Lag/z;

    invoke-virtual {v0}, Lag/z;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.i (ah.b3$i)
.class public final Lah/b3$i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/a;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$i;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/b3$i;->b:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/b3$i;->a:Landroid/app/Activity;

    iget-object v1, p0, Lah/b3$i;->b:Lpc/a;

    invoke-static {v0, v1}, Lah/b3;->h(Landroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class ah.b3.j (ah.b3$j)
.class public final Lah/b3$j;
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

    check-cast p1, Ldg/a;

    iget-object p1, p1, Ldg/a;->b:Ljava/lang/String;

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
    check-cast p2, Ldg/a;

    iget-object p2, p2, Ldg/a;->b:Ljava/lang/String;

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

###### Class ah.b3.k (ah.b3$k)
.class public final Lah/b3$k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Ldg/a;

.field public final synthetic c:Lpc/a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$k;->a:Landroid/app/Activity;

    iput-object p2, p0, Lah/b3$k;->b:Ldg/a;

    iput-object p3, p0, Lah/b3$k;->c:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    sget-object v0, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lah/b3$k;->a:Landroid/app/Activity;

    iget-object v1, p0, Lah/b3$k;->b:Ldg/a;

    iget-object v2, p0, Lah/b3$k;->c:Lpc/a;

    invoke-static {v0, v1, v2}, Lah/b3;->f(Landroid/app/Activity;Ldg/a;Lpc/a;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class ah.b3.l (ah.b3$l)
.class public final Lah/b3$l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpc/a;


# direct methods
.method public constructor <init>(Lpc/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/b3$l;->a:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lah/b3$l;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
