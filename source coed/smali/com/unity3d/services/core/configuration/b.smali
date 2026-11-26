###### Class com.unity3d.services.core.configuration.b (com.unity3d.services.core.configuration.b)
.class public final synthetic Lcom/unity3d/services/core/configuration/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/unity3d/services/core/configuration/b;->a:I

    iput-object p1, p0, Lcom/unity3d/services/core/configuration/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lmg/n;Lmg/r;)V
    .registers 3

    const/4 p2, 0x1

    iput p2, p0, Lcom/unity3d/services/core/configuration/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/services/core/configuration/b;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lcom/unity3d/services/core/configuration/b;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/unity3d/services/core/configuration/b;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_13c

    check-cast v3, [C

    check-cast p1, Ljava/lang/CharSequence;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p1, v3, p2, v0}, Lxc/n;->I(Ljava/lang/CharSequence;[CIZ)I

    move-result p1

    if-gez p1, :cond_1b

    goto :goto_28

    :cond_1b
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-instance v2, Lcc/j;

    invoke-direct {v2, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_28
    return-object v2

    :pswitch_29
    check-cast v3, Landroid/app/Activity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    invoke-static {v3, p1, p2}, Lvh/h0;->h(Landroid/app/Activity;Lng/e;Lng/h;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_35
    check-cast v3, Log/i0;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    sget-object v0, Lkg/g3;->h3:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_97

    iget-object v0, v3, Log/i0;->a:Lnh/u;

    iget-object v2, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    iget-object v2, v2, Lah/m1;->o:Ljava/lang/Integer;

    if-eqz v2, :cond_66

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v1

    :cond_66
    iget-object v2, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v2

    const-string v3, "sx"

    iget-object v2, v2, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_7d

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_7e

    :cond_7d
    move v2, v1

    :goto_7e
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    const-string v3, "sy"

    iget-object v0, v0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_94

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    :cond_94
    move v0, v1

    move v1, v2

    goto :goto_98

    :cond_97
    move v0, v1

    :goto_98
    const/16 v2, 0x64

    if-eq v1, v2, :cond_a1

    int-to-double v6, v1

    mul-double v4, v4, v6

    int-to-double v6, v2

    div-double/2addr v4, v6

    :cond_a1
    if-eq v0, v2, :cond_a8

    int-to-double v0, v0

    mul-double p1, p1, v0

    int-to-double v0, v2

    div-double/2addr p1, v0

    :cond_a8
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    new-instance p2, Lcc/j;

    invoke-direct {p2, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2

    :pswitch_b6
    check-cast v3, Lmg/n;

    check-cast p1, Lcg/l;

    check-cast p2, Lcg/w;

    const-wide v0, 0x6100000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x6500000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, v3, Lmg/n;->d:Z

    if-nez v0, :cond_d3

    goto :goto_130

    :cond_d3
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/16 v0, 0xa

    if-eq p1, v0, :cond_e8

    const/16 v0, 0xb

    if-eq p1, v0, :cond_e1

    move-object v2, p2

    goto :goto_130

    :cond_e1
    iget-object p1, p2, Lcg/w;->c:Ljava/util/Map;

    invoke-static {p1}, Lmg/r;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    goto :goto_130

    :cond_e8
    invoke-virtual {v3}, Lmg/n;->a()Z

    move-result p1

    if-eqz p1, :cond_f1

    iget-object p1, p2, Lcg/w;->c:Ljava/util/Map;

    goto :goto_12c

    :cond_f1
    iget-object p1, p2, Lcg/w;->c:Ljava/util/Map;

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_100
    :goto_100
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_100

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_100

    :cond_12b
    move-object p1, p2

    :goto_12c
    invoke-static {p1}, Lmg/r;->a(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v2

    :goto_130
    return-object v2

    :pswitch_131
    check-cast v3, Lcom/unity3d/ads/core/domain/HttpClientProvider;

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-static {v3, p1, p2}, Lcom/unity3d/services/core/configuration/InitializeThread$InitializeStateDownloadWebView;->a(Lcom/unity3d/ads/core/domain/HttpClientProvider;Lzc/c0;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_data_13c
    .packed-switch 0x0
        :pswitch_131
        :pswitch_b6
        :pswitch_35
        :pswitch_29
    .end packed-switch
.end method
