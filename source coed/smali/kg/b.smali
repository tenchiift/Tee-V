###### Class kg.b (kg.b)
.class public final synthetic Lkg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Landroid/view/Display$Mode;

    check-cast p2, Landroid/view/Display$Mode;

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    if-le v0, v1, :cond_f

    goto :goto_3c

    :cond_f
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    if-ge v0, v1, :cond_1a

    goto :goto_4a

    :cond_1a
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    if-le v0, v1, :cond_25

    goto :goto_3c

    :cond_25
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    if-ge v0, v1, :cond_30

    goto :goto_4a

    :cond_30
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3e

    :goto_3c
    const/4 p1, -0x1

    goto :goto_4d

    :cond_3e
    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_4c

    :goto_4a
    const/4 p1, 0x1

    goto :goto_4d

    :cond_4c
    const/4 p1, 0x0

    :goto_4d
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
