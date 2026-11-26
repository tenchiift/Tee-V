###### Class qg.b (qg.b)
.class public final Lqg/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I

.field public static final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const v0, 0x3d090

    const/16 v1, 0x5dc

    const/16 v2, 0x3a98

    const/16 v3, 0x7530

    const v4, 0xea60

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lqg/b;->a:[I

    const v0, 0xafc8

    const/16 v1, 0x3e8

    const/16 v2, 0x4e2

    const/16 v3, 0x1388

    const/16 v4, 0x2710

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lqg/b;->b:[I

    const-string v0, "2160p"

    const-string v1, "ultra"

    const-string v2, "4k"

    const-string v3, "uhd"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lqg/b;->c:Ljava/util/List;

    return-void
.end method

.method public static a(ILng/e;Ljava/lang/String;)I
    .registers 5

    if-eqz p1, :cond_8

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    if-nez p1, :cond_7

    goto :goto_8

    :cond_7
    move-object p2, p1

    :cond_8
    :goto_8
    if-eqz p2, :cond_40

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lqg/b;->c:Ljava/util/List;

    check-cast p2, Ljava/lang/Iterable;

    instance-of v0, p2, Ljava/util/Collection;

    if-eqz v0, :cond_22

    move-object v0, p2

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_40

    :cond_22
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_26
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_26

    if-eqz p0, :cond_3f

    const/4 p1, 0x4

    if-eq p0, p1, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 p0, 0x1

    :cond_40
    :goto_40
    return p0
.end method

.method public static b(Z)I
    .registers 4

    const/4 v0, 0x1

    if-eqz p0, :cond_21

    sget-object p0, Lkg/g3;->R:Lkg/g3;

    invoke-virtual {p0, v0}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    if-ltz p0, :cond_11

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    if-eqz v1, :cond_19

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_19
    sget-object p0, Lkg/g3;->Q:Lkg/g3;

    invoke-virtual {p0, v0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    :goto_1f
    long-to-int p0, v0

    return p0

    :cond_21
    sget-object p0, Lkg/g3;->Q:Lkg/g3;

    invoke-virtual {p0, v0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    goto :goto_1f
.end method

.method public static c()I
    .registers 3

    const/4 v0, 0x0

    invoke-static {v0}, Lqg/b;->b(Z)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v1, v0, v2}, Luc/j;->q(III)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lqg/b;->a(ILng/e;Ljava/lang/String;)I

    move-result v0

    sget-object v1, Lqg/b;->a:[I

    aget v0, v1, v0

    return v0
.end method

.method public static d(I)Ljava/lang/String;
    .registers 2

    const/16 v0, 0x10e0

    if-lt p0, v0, :cond_7

    const-string p0, "8k"

    return-object p0

    :cond_7
    const/16 v0, 0x870

    if-lt p0, v0, :cond_e

    const-string p0, "4k"

    return-object p0

    :cond_e
    const/16 v0, 0x5a0

    if-lt p0, v0, :cond_15

    const-string p0, "2k"

    return-object p0

    :cond_15
    const/16 v0, 0x438

    if-lt p0, v0, :cond_1c

    const-string p0, "fhd"

    return-object p0

    :cond_1c
    const/16 v0, 0x2d0

    if-lt p0, v0, :cond_23

    const-string p0, "hd"

    return-object p0

    :cond_23
    const-string p0, "sd"

    return-object p0
.end method
