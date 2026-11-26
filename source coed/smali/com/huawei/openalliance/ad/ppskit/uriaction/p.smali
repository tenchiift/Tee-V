###### Class com.huawei.openalliance.ad.ppskit.uriaction.p (com.huawei.openalliance.ad.ppskit.uriaction.p)
.class public Lcom/huawei/openalliance/ad/ppskit/uriaction/p;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "p"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/xe;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Integer;",
            ")",
            "Lcom/huawei/openalliance/ad/ppskit/xe;"
        }
    .end annotation

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xb

    if-eq v0, v1, :cond_ac

    const/16 v1, 0xc

    if-eq v0, v1, :cond_a4

    const/16 v1, 0xe

    const/4 v2, 0x0

    if-eq v0, v1, :cond_85

    const/16 v1, 0x12c

    if-eq v0, v1, :cond_79

    packed-switch v0, :pswitch_data_b4

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "unsupport action:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :pswitch_2c
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uriaction/o;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/o;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p2

    :pswitch_32
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p2

    :pswitch_38
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p2

    :pswitch_3e
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uriaction/c;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/c;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p2

    :pswitch_44
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/uriaction/n;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/n;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p2

    :pswitch_4a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;

    const/4 v3, 0x1

    const-string v4, "3.4.66.300"

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V

    return-object v0

    :pswitch_56
    move-object v2, p0

    move-object v3, p1

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/a;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/a;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p0

    :pswitch_5e
    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/i;

    invoke-direct {p0, v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/uriaction/i;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;)V

    return-object p0

    :pswitch_67
    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;

    const/4 v4, 0x0

    const-string v5, "3.4.66.300"

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V

    return-object v1

    :pswitch_73
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;-><init>()V

    return-object p0

    :cond_79
    move-object v2, p0

    move-object v3, p1

    move-object v6, p2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;

    const/4 v4, 0x1

    const-string v5, "3.4.66.300"

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/uriaction/l;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V

    return-object v1

    :cond_85
    move-object v1, p0

    move-object v3, p1

    move-object v6, p2

    if-eqz v6, :cond_a2

    const-string p0, "is_allow_gp_action"

    invoke-interface {v6, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a2

    move-object v2, v1

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uriaction/f;

    const/4 v4, 0x1

    const-string v5, "3.4.66.300"

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/uriaction/f;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;Ljava/util/Map;)V

    return-object v1

    :cond_a2
    move-object p0, v2

    return-object p0

    :cond_a4
    move-object v2, p0

    move-object v3, p1

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/e;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p0

    :cond_ac
    move-object v2, p0

    move-object v3, p1

    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/g;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/g;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p0

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_73
        :pswitch_67
        :pswitch_5e
        :pswitch_56
        :pswitch_4a
        :pswitch_44
        :pswitch_3e
        :pswitch_38
        :pswitch_32
        :pswitch_2c
    .end packed-switch
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Z)Lcom/huawei/openalliance/ad/ppskit/xe;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z)",
            "Lcom/huawei/openalliance/ad/ppskit/xe;"
        }
    .end annotation

    if-eqz p0, :cond_3d

    if-eqz p1, :cond_3d

    if-nez p2, :cond_7

    goto :goto_3d

    :cond_7
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Ljava/util/List;Z)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_37

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_37

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/xe;

    if-eqz p2, :cond_2d

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xe;->a(Lcom/huawei/openalliance/ad/ppskit/xe;)V

    :cond_2d
    move-object p2, p3

    goto :goto_1c

    :cond_2f
    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/xe;

    return-object p0

    :cond_37
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;-><init>()V

    return-object p0

    :cond_3d
    :goto_3d
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/k;-><init>()V

    return-object p0
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Ljava/util/List;Z)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/xe;",
            ">;"
        }
    .end annotation

    if-eqz p3, :cond_2f

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2f

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_15
    :goto_15
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-static {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Z)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2e
    return-object v0

    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method
