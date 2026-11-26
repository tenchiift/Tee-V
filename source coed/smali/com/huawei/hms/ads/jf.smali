###### Class com.huawei.hms.ads.jf (com.huawei.hms.ads.jf)
.class public abstract Lcom/huawei/hms/ads/jf;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Ljava/lang/String;)Z
    .registers 2

    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne v0, p0, :cond_10

    return v0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static C(Ljava/lang/String;)I
    .registers 2

    const/16 v0, 0xf

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method public static Code(Ljava/lang/String;)Z
    .registers 2

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static D(Ljava/lang/String;)I
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public static F(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne v1, p0, :cond_f

    return v1

    :cond_f
    return v0
.end method

.method public static I(Ljava/lang/String;)Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    const/16 v0, 0x9

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x1

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne v0, p0, :cond_10

    goto :goto_12

    :cond_10
    const/4 p0, 0x0

    return p0

    :cond_12
    :goto_12
    return v0
.end method

.method public static L(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_f

    return v1

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static S(Ljava/lang/String;)I
    .registers 2

    const/16 v0, 0x14

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method public static V(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x1

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne v1, p0, :cond_f

    goto :goto_10

    :cond_f
    return v0

    :cond_10
    :goto_10
    return v1
.end method

.method public static Z(Ljava/lang/String;)Z
    .registers 3
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return v0

    :cond_a
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x1

    if-ne v1, p0, :cond_12

    return v1

    :cond_12
    return v0
.end method

.method public static a(Ljava/lang/String;)I
    .registers 3

    const/4 v0, 0x3

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_a

    const/4 p0, 0x0

    return p0

    :cond_a
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static b(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/ay;->Code(Ljava/lang/String;II)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v1, :cond_f

    return v1

    :cond_f
    const/4 p0, 0x0

    return p0
.end method
