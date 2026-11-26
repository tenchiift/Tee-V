###### Class nh.a (nh.a)
.class public final synthetic Lnh/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:D


# direct methods
.method public synthetic constructor <init>(D)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lnh/a;->a:D

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, Landroid/view/Display$Mode;

    check-cast p2, Landroid/view/Display$Mode;

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    if-ge v0, v1, :cond_10

    goto/16 :goto_bc

    :cond_10
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    if-le v0, v1, :cond_1c

    goto/16 :goto_ca

    :cond_1c
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    if-ge v0, v1, :cond_28

    goto/16 :goto_bc

    :cond_28
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    if-le v0, v1, :cond_34

    goto/16 :goto_ca

    :cond_34
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    iget-wide v2, p0, Lnh/a;->a:D

    cmpg-float v0, v0, v1

    if-nez v0, :cond_43

    goto :goto_4d

    :cond_43
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    double-to-float v1, v2

    cmpg-float v0, v0, v1

    if-nez v0, :cond_4d

    goto :goto_bc

    :cond_4d
    :goto_4d
    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    cmpg-float v0, v0, v1

    if-nez v0, :cond_5a

    goto :goto_64

    :cond_5a
    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    double-to-float v1, v2

    cmpg-float v0, v0, v1

    if-nez v0, :cond_64

    goto :goto_ca

    :cond_64
    :goto_64
    sget-object v0, Lnh/e;->a:Ljava/util/List;

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v0, v1}, Lnh/e;->f(Ljava/lang/Float;Ljava/lang/Double;)F

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-static {v1, v4}, Lnh/e;->f(Ljava/lang/Float;Ljava/lang/Double;)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_8b

    goto :goto_bc

    :cond_8b
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-static {v0, v1}, Lnh/e;->f(Ljava/lang/Float;Ljava/lang/Double;)F

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-static {v1, v2}, Lnh/e;->f(Ljava/lang/Float;Ljava/lang/Double;)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b0

    goto :goto_ca

    :cond_b0
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_be

    :goto_bc
    const/4 p1, -0x1

    goto :goto_cd

    :cond_be
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_cc

    :goto_ca
    const/4 p1, 0x1

    goto :goto_cd

    :cond_cc
    const/4 p1, 0x0

    :goto_cd
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
