###### Class com.huawei.openalliance.ad.ppskit.bg (com.huawei.openalliance.ad.ppskit.bg)
.class public Lcom/huawei/openalliance/ad/ppskit/bg;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/bf;


# static fields
.field private static final a:Ljava/lang/String; = "ValueConstraintProcessor"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;Ljava/lang/Class;)V
    .registers 11

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Class;)[Ljava/lang/reflect/Field;

    move-result-object p4

    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    array-length v1, p4

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_27

    aget-object v4, p4, v3

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1f

    if-eq v4, v0, :cond_1e

    invoke-virtual {v4, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    :cond_1e
    return-void

    :cond_1f
    if-nez v4, :cond_24

    if-nez v0, :cond_24

    return-void

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_27
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p4, v1, v2

    const/4 p4, 0x1

    aput-object v0, v1, p4

    const-string p4, "ValueConstraintProcessor"

    const-string v0, "%s - field %s not in constraint values, set default value"

    invoke-static {p4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object p4

    const-class v0, Ljava/lang/String;

    if-ne v0, p4, :cond_52

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->d()Ljava/lang/String;

    move-result-object p3

    :goto_4e
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_52
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v0, p4, :cond_5c

    const-class v0, Ljava/lang/Integer;

    if-ne v0, p4, :cond_5b

    goto :goto_5c

    :cond_5b
    return-void

    :cond_5c
    :goto_5c
    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->c()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    goto :goto_4e
.end method

.method private b(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;)V
    .registers 13

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->e()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "ValueConstraintProcessor"

    const/4 v5, 0x2

    if-ne v1, v5, :cond_4a

    aget v1, v0, v3

    aget v0, v0, v2

    if-ge v0, v1, :cond_15

    move v8, v1

    move v1, v0

    move v0, v8

    :cond_15
    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_49

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-lt v6, v1, :cond_27

    if-le v6, v0, :cond_49

    :cond_27
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v0, v5, v3

    aput-object v1, v5, v2

    const-string v0, "%s - field %s not in constraint range, set default value"

    invoke-static {v4, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->f()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_49
    return-void

    :cond_4a
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object p2

    new-array p3, v5, [Ljava/lang/Object;

    aput-object p1, p3, v3

    aput-object p2, p3, v2

    const-string p1, "%s - field %s the length of range constraint must be 2"

    invoke-static {v4, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;)V
    .registers 6

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->a()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/ppskit/annotations/h;->b()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Void;

    if-eq v0, v1, :cond_12

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/bg;->a(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;Ljava/lang/Class;)V

    return-void

    :cond_12
    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/bg;->b(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;)V

    :cond_15
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/annotation/Annotation;)V
    .registers 4

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/annotations/h;

    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/bg;->a(Ljava/lang/Object;Ljava/lang/reflect/Field;Lcom/huawei/openalliance/ad/ppskit/annotations/h;)V

    return-void
.end method
