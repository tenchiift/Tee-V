###### Class com.huawei.openalliance.ad.ppskit.uk (com.huawei.openalliance.ad.ppskit.uk)
.class public Lcom/huawei/openalliance/ad/ppskit/uk;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uj;


# static fields
.field private static final a:Ljava/lang/String; = "PreCheckFilter"

.field private static final b:I = 0x1

.field private static final c:I = 0x2

.field private static final d:I = 0x3


# instance fields
.field private e:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)I
    .registers 4

    const/4 v0, 0x3

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object p1

    if-nez p1, :cond_b

    return v0

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    return v0

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->I()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_31

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->I()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Ljava/lang/String;Z)V

    :cond_31
    if-eqz v0, :cond_35

    const/4 p1, 0x1

    return p1

    :cond_35
    const/4 p1, 0x2

    return p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_d

    const/16 v0, 0x9

    goto :goto_e

    :cond_d
    const/4 v0, 0x6

    :cond_e
    :goto_e
    invoke-virtual {p3, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(ILjava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;)V
    .registers 7

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)I

    move-result v0

    const/4 v1, 0x0

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object p1

    if-nez p1, :cond_e

    goto :goto_12

    :cond_e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object v1

    :cond_12
    :goto_12
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-static {p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, 0x1

    const/4 v1, 0x2

    if-nez p1, :cond_27

    if-eq v0, p2, :cond_22

    if-eq v0, v1, :cond_23

    const/4 v1, 0x7

    goto :goto_23

    :cond_22
    const/4 v1, 0x3

    :cond_23
    :goto_23
    invoke-virtual {p4, v1, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(ILjava/lang/String;)V

    return-void

    :cond_27
    if-eq v0, p2, :cond_30

    if-eq v0, v1, :cond_2e

    const/16 p1, 0x8

    goto :goto_31

    :cond_2e
    const/4 p1, 0x5

    goto :goto_31

    :cond_30
    const/4 p1, 0x4

    :goto_31
    invoke-virtual {p4, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/uk;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/huawei/openalliance/ad/ppskit/uk;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V

    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->s(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "PreCheckFilter"

    if-eqz p2, :cond_24

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3b

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/util/List;)V

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "add app to insApp file ,PkgNameEncoded: %s"

    invoke-static {v3, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_24
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3b

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/util/List;)V

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "remove app to insApp file ,PkgNameEncoded: %s"

    invoke-static {v3, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    return-void
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V
    .registers 14

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_4f

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    move-object v4, p6

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    if-nez p1, :cond_1a

    const-string p1, "PreCheckFilter"

    const-string p2, "contentRecord is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q(I)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-static {p3, v5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p4

    invoke-direct {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->l()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object p3

    if-eqz p3, :cond_40

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/uk;->e:Landroid/content/Context;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_42

    :cond_40
    const-string p3, ""

    :goto_42
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_4c

    invoke-direct {p0, v0, p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;)V

    return-void

    :cond_4c
    invoke-direct {p0, v0, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ti;)V

    :cond_4f
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 19

    const/4 v0, 0x0

    if-eqz p6, :cond_32

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v0

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "PreCheckFilter"

    const-string v2, "filterContents adType: %d contentid: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_20
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/uk$1;

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move-object/from16 v11, p6

    invoke-direct/range {v4 .. v11}, Lcom/huawei/openalliance/ad/ppskit/uk$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/uk;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_32
    return v0
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.uk.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.uk$1)
.class Lcom/huawei/openalliance/ad/ppskit/uk$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/uk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/uk;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->g:Lcom/huawei/openalliance/ad/ppskit/uk;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->c:Ljava/lang/String;

    iput p5, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->d:I

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->e:I

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->g:Lcom/huawei/openalliance/ad/ppskit/uk;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->c:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->d:I

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->e:I

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/uk$1;->f:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-static/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/uk;->a(Lcom/huawei/openalliance/ad/ppskit/uk;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V

    return-void
.end method
