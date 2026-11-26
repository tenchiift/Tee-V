###### Class vg.r (vg.r)
.class public final Lvg/r;
.super Lvg/x;


# instance fields
.field public final u:Z

.field public v:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Z)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p0, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    iput-boolean p1, p0, Lvg/r;->u:Z

    sget-object p1, Ldc/v;->a:Ldc/v;

    iput-object p1, p0, Lvg/r;->v:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final F()Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lbg/f;->a:Lbg/f;

    invoke-virtual {p0}, Lvg/r;->V()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_13

    goto :goto_14

    :cond_13
    move-object v4, v1

    :goto_14
    iget-object v4, v4, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v4, p0, Log/m;->a:Log/a0$a;

    if-eqz v4, :cond_1e

    goto :goto_1f

    :cond_1e
    move-object v4, v1

    :goto_1f
    iget-object v4, v4, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x500900000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v2, v2, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v2}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x3e

    invoke-static {v2, v1, v1, v4}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_136

    const/16 v4, 0x7b

    invoke-static {v2, v4}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_136

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x501700000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v5, 0x0

    if-eqz v2, :cond_94

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v8, 0x0

    :goto_69
    if-ge v8, v7, :cond_92

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-wide v10, 0x502100000000L

    invoke-static {v10, v11, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x502600000000L

    invoke-static {v11, v12, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_69

    :catch_8f
    move-exception v0

    goto/16 :goto_133

    :cond_92
    iput-object v6, p0, Lvg/r;->v:Ljava/lang/Object;

    :cond_94
    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_99

    goto :goto_9a

    :cond_99
    move-object v2, v1

    :goto_9a
    const-wide v6, 0x502a00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Log/a0$a;->h:Ljava/lang/String;

    const-wide v6, 0x503000000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_107

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v6

    new-instance v7, Luc/f;

    const/4 v8, 0x3

    const/4 v9, 0x1

    invoke-direct {v7, v5, v8, v9}, Luc/d;-><init>(III)V

    invoke-static {v2, v7}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v6, v9, v5}, Ljava/util/Calendar;->set(II)V

    new-instance v5, Luc/f;

    const/4 v7, 0x5

    invoke-direct {v5, v7, v3, v9}, Luc/d;-><init>(III)V

    invoke-static {v2, v5}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v9

    const/4 v5, 0x2

    invoke-virtual {v6, v5, v3}, Ljava/util/Calendar;->set(II)V

    new-instance v3, Luc/f;

    const/16 v5, 0x8

    const/16 v8, 0x9

    invoke-direct {v3, v5, v8, v9}, Luc/d;-><init>(III)V

    invoke-static {v2, v3}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v6, v7, v2}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    const-wide/16 v5, 0x3e8

    div-long/2addr v2, v5

    long-to-int v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lvg/x;->m:Ljava/lang/Integer;

    :cond_107
    const-wide v2, 0x503c00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_136

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lvg/x;->n:Ljava/lang/String;
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_132} :catch_8f

    goto :goto_136

    :goto_133
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_136
    :goto_136
    invoke-super {p0}, Lvg/x;->F()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 8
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

    const-wide v0, 0x508200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_45

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object p2, p0, Lvg/r;->v:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Ljh/j;

    sget-object v4, Lng/j;->d:Lng/j;

    invoke-direct {v3, v0, v4}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v3, v2}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v1, v3, Ljh/j;->j:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_44
    return-object p1

    :cond_45
    iget-object v1, p1, Ljh/j;->j:Ljava/lang/String;

    if-eqz v1, :cond_60

    new-instance v1, Ljh/a0;

    iget-object v2, p0, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_50

    goto :goto_51

    :cond_50
    move-object v2, v0

    :goto_51
    invoke-direct {v1, v2, p2}, Ljh/a0;-><init>(Log/a0$a;Lah/d5$a;)V

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    const/4 p2, 0x6

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljh/a0;->f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_60
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final R()Landroid/net/Uri;
    .registers 9

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_f9

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto/16 :goto_f9

    :cond_13
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_18

    goto :goto_19

    :cond_18
    move-object v0, v1

    :goto_19
    iget-object v0, v0, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_f9

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto/16 :goto_f9

    :cond_25
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v0, v1

    :goto_2b
    iget-object v0, v0, Log/a0$a;->i:Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v0, :cond_46

    const-wide v4, 0x504800000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_46

    goto :goto_47

    :cond_46
    move-object v0, v1

    :goto_47
    const/4 v4, 0x6

    const/4 v5, 0x1

    if-nez v0, :cond_50

    invoke-virtual {p0}, Lvg/r;->V()Ljava/lang/String;

    move-result-object v0

    goto :goto_87

    :cond_50
    new-array v6, v5, [C

    const/16 v7, 0x5f

    aput-char v7, v6, v3

    invoke-static {v0, v6, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Lvg/r;->V()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_87
    invoke-static {v4, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_90

    goto :goto_91

    :cond_90
    move-object v3, v1

    :goto_91
    iget-object v3, v3, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v0, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_9b

    move-object v1, v3

    :cond_9b
    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    sget-object v1, Lkg/g3;->z3:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x504a00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bf

    const-wide v3, 0x504d00000000L

    :goto_ba
    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c5

    :cond_bf
    const-wide v3, 0x505800000000L

    goto :goto_ba

    :goto_c5
    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v3, 0x506600000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x506d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide v3, 0x507500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x507d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_f9
    :goto_f9
    return-object v1
.end method

.method public final V()Ljava/lang/String;
    .registers 5

    iget-boolean v0, p0, Lvg/r;->u:Z

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v0, :cond_10

    const-wide v2, 0x4feb00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_10
    const-wide v2, 0x4ff800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final q(Ljh/j;)Ljava/lang/String;
    .registers 10

    const-wide v0, 0x508600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Ljh/j;->j:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_10

    goto :goto_1a

    :cond_10
    iget-object v3, p0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_15

    goto :goto_16

    :cond_15
    move-object v3, v1

    :goto_16
    iget-object v3, v3, Log/a0$a;->h:Ljava/lang/String;

    if-nez v3, :cond_1b

    :goto_1a
    return-object v1

    :cond_1b
    const-wide v4, 0x508a00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v0, v4, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_68

    const-wide v6, 0x508e00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x509100000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_68

    const-wide v4, 0x509400000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lxc/n;->k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v4, 0x509700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lxc/n;->g0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-static {p1, v1, v3, v1, v0}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_68
    const-wide v6, 0x509a00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_78

    return-object v0

    :cond_78
    invoke-virtual {p0}, Lvg/r;->V()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v2, v0, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    invoke-static {v0, v3}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p1, p1, Ljh/j;->j:Ljava/lang/String;

    invoke-static {v0, p1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object p1, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
