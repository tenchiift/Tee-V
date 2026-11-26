###### Class com.huawei.openalliance.ad.ppskit.handlers.i (com.huawei.openalliance.ad.ppskit.handlers.i)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/handlers/i;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ka;


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/kl;

.field protected b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Class;Landroid/content/ContentValues;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/content/ContentValues;",
            "Lcom/huawei/openalliance/ad/ppskit/handlers/ah;",
            "[",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_e
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->a()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_1e

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return p1

    :catchall_1e
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/huawei/openalliance/ad/ppskit/handlers/ah;",
            "[",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    if-nez p2, :cond_8

    const/4 p2, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->a()Ljava/lang/String;

    move-result-object p2

    :goto_c
    :try_start_c
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_14
    .catchall {:try_start_c .. :try_end_14} :catchall_18

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return p1

    :catchall_18
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/lang/Class;Landroid/content/ContentValues;)J
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/content/ContentValues;",
            ")J"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v0

    if-nez v0, :cond_b

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_f
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide p1
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_1b

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-wide p1

    :catchall_1b
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public abstract a()Ljava/lang/String;
.end method

.method public a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_50

    :try_start_a
    invoke-virtual {v2, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_49

    :goto_10
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_45

    if-eqz p2, :cond_49

    :try_start_16
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/database/Cursor;)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_23

    goto :goto_10

    :catchall_23
    move-exception p2

    :try_start_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "query:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_24 .. :try_end_44} :catchall_45

    goto :goto_10

    :catchall_45
    move-exception p1

    move-object p2, v1

    move-object v1, v2

    goto :goto_52

    :cond_49
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    goto :goto_6f

    :catchall_50
    move-exception p1

    move-object p2, v1

    :goto_52
    :try_start_52
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p3

    const-string v2, "query db exception: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_69
    .catchall {:try_start_52 .. :try_end_69} :catchall_70

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    :goto_6f
    return-object v0

    :catchall_70
    move-exception p1

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/lang/Class;[Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;[",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/handlers/ah;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-nez p3, :cond_a

    move-object v6, v2

    goto :goto_f

    :cond_a
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->a()Ljava/lang/String;

    move-result-object p3

    move-object v6, p3

    :goto_f
    :try_start_f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v3
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_64

    :try_start_13
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    move-object v5, p2

    move-object v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-virtual/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_5d

    :goto_22
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p2
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_58

    if-eqz p2, :cond_5d

    :try_start_28
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {p2, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/database/Cursor;)V

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_34
    .catchall {:try_start_28 .. :try_end_34} :catchall_35

    goto :goto_22

    :catchall_35
    move-exception v0

    move-object p2, v0

    :try_start_37
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "query:"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catchall {:try_start_37 .. :try_end_57} :catchall_58

    goto :goto_22

    :catchall_58
    move-exception v0

    move-object p1, v0

    move-object p2, v2

    move-object v2, v3

    goto :goto_67

    :cond_5d
    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    goto :goto_84

    :catchall_64
    move-exception v0

    move-object p1, v0

    move-object p2, v2

    :goto_67
    :try_start_67
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p3

    const-string p4, "query db exception: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v0, v3

    invoke-static {p3, p4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7e
    .catchall {:try_start_67 .. :try_end_7e} :catchall_85

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    :goto_84
    return-object v1

    :catchall_85
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :try_start_6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_37

    :try_start_a
    invoke-virtual {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_30

    :goto_10
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_22

    if-eqz p1, :cond_30

    :try_start_16
    invoke-interface {v1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {v1, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_21} :catch_26
    .catchall {:try_start_16 .. :try_end_21} :catchall_22

    goto :goto_10

    :catchall_22
    move-exception p1

    move-object p2, v1

    move-object v1, v2

    goto :goto_39

    :catch_26
    :try_start_26
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "query exception"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_22

    goto :goto_10

    :cond_30
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    goto :goto_56

    :catchall_37
    move-exception p1

    move-object p2, v1

    :goto_39
    :try_start_39
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p3

    const-string v2, "query db exception: %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {p3, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_50
    .catchall {:try_start_39 .. :try_end_50} :catchall_57

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    :goto_56
    return-object v0

    :catchall_57
    move-exception p1

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Landroid/database/Cursor;)V

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Landroid/database/Cursor;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "closeCursor exception"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/if;)V
    .registers 2

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/if;->d()V

    :cond_5
    return-void
.end method

.method public a(Ljava/lang/Class;Landroid/content/ContentValues;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/content/ContentValues;",
            "Lcom/huawei/openalliance/ad/ppskit/handlers/ah;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->a()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;Ljava/util/List;)V
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-void

    :catchall_13
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lcom/huawei/openalliance/ad/ppskit/handlers/ah;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_13

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-void

    :catchall_13
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ij;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_4
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/util/List;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-void

    :catchall_b
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ij;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->c()Lcom/huawei/openalliance/ad/ppskit/if;

    move-result-object v0

    :try_start_4
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->b(Ljava/util/List;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_b

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    return-void

    :catchall_b
    move-exception p1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Lcom/huawei/openalliance/ad/ppskit/if;)V

    throw p1
.end method

.method public abstract c()Lcom/huawei/openalliance/ad/ppskit/if;
.end method
