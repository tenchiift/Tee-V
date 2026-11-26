###### Class com.huawei.openalliance.ad.ppskit.ig (com.huawei.openalliance.ad.ppskit.ig)
.class abstract Lcom/huawei/openalliance/ad/ppskit/ig;
.super Ljava/lang/Object;


# instance fields
.field protected final a:Lcom/huawei/openalliance/ad/ppskit/if;

.field protected final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">;"
        }
    .end annotation
.end field

.field protected final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/if;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->b:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->a()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    return-void
.end method

.method private a([Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz p2, :cond_11

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    :cond_11
    if-eqz p1, :cond_3d

    array-length v2, p1

    if-lez v2, :cond_3d

    if-eqz p2, :cond_3d

    const/4 p2, 0x0

    :goto_19
    array-length v2, p1

    if-ge p2, v2, :cond_38

    aget-object v2, p1, p2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    :goto_24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2b

    :cond_28
    const-string v2, "\"\""

    goto :goto_24

    :goto_2b
    array-length v2, p1

    add-int/lit8 v2, v2, -0x1

    if-eq p2, v2, :cond_35

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_35
    add-int/lit8 p2, p2, 0x1

    goto :goto_19

    :cond_38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3d
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Ljava/lang/String;)V
    .registers 8

    const-string v0, " column names failed"

    const-string v1, "_temp_"

    const-string v2, " INSERT INTO "

    const-string v3, " SELECT "

    invoke-static {v2, p1, v3}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    :try_start_c
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/if;->d(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3
    :try_end_12
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_c .. :try_end_12} :catch_6e

    :try_start_12
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/if;->d(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_24
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_12 .. :try_end_24} :catch_5c

    invoke-direct {p0, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ig;->a([Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_54

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " FROM _temp_"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/if;->c(Ljava/lang/String;)V
    :try_end_3e
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_35 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/jb;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, " insertData mDbHelper.executeSQL error"

    invoke-static {v0, v1, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_54
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/jb;

    const-string v0, "insert data sql is null"

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_5c
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v2, "get temp table "

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_6e
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v2, "get table "

    invoke-static {v2, p1, v0}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public abstract a()V
.end method

.method public a(Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    return v3

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c

    return v3

    :cond_43
    return v1
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public d()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v1

    :try_start_16
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/if;->e(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/if;->b(Ljava/lang/String;)V
    :try_end_23
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_16 .. :try_end_23} :catch_24

    goto :goto_6

    :catch_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "delete table fail"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    :try_start_40
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bo()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/if;->c(Ljava/lang/String;)V
    :try_end_49
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_40 .. :try_end_49} :catch_4a

    goto :goto_34

    :catch_4a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "create table %s failed"

    invoke-static {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_34

    :cond_5e
    return-void
.end method

.method public e()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bp()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/if;->e(Ljava/lang/String;)Z

    move-result v3

    const-string v4, " failed"

    if-eqz v3, :cond_64

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/if;->f(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v3

    const-string v5, "tableName exist moidfy table successfully."

    invoke-static {v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_2e
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bo()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/if;->c(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/ig;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v1

    const-string v3, "insert data to table successfully."

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/if;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ig;->b()Ljava/lang/String;

    move-result-object v1

    const-string v3, "drop table temp table successfully."

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_51
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_2e .. :try_end_51} :catch_52

    goto :goto_6

    :catch_52
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "table exist, init table tableName: "

    invoke-static {v2, v1, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_64
    :try_start_64
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->bo()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ig;->a:Lcom/huawei/openalliance/ad/ppskit/if;

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/if;->c(Ljava/lang/String;)V
    :try_end_6d
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_64 .. :try_end_6d} :catch_6e

    goto :goto_6

    :catch_6e
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jb;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "table is not exist, init table tableName: "

    invoke-static {v2, v1, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jb;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_80
    return-void
.end method
