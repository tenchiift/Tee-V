###### Class nh.c (nh.c)
.class public final synthetic Lnh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Landroid/view/Display$Mode;

    check-cast p2, Landroid/view/Display$Mode;

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p1

    invoke-static {p1}, La4/b;->m(F)I

    move-result p1

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p2

    invoke-static {p2}, La4/b;->m(F)I

    move-result p2

    const/16 v0, 0x64

    if-ne p1, v0, :cond_1b

    if-eq p2, v0, :cond_1b

    goto :goto_46

    :cond_1b
    if-ne p2, v0, :cond_20

    if-eq p1, v0, :cond_20

    goto :goto_4a

    :cond_20
    const/16 v0, 0x32

    if-ne p1, v0, :cond_27

    if-eq p2, v0, :cond_27

    goto :goto_46

    :cond_27
    if-ne p2, v0, :cond_2c

    if-eq p1, v0, :cond_2c

    goto :goto_4a

    :cond_2c
    const/16 v0, 0x78

    if-ne p1, v0, :cond_33

    if-eq p2, v0, :cond_33

    goto :goto_46

    :cond_33
    if-ne p2, v0, :cond_38

    if-eq p1, v0, :cond_38

    goto :goto_4a

    :cond_38
    const/16 v0, 0x3c

    if-ne p1, v0, :cond_3f

    if-eq p2, v0, :cond_3f

    goto :goto_46

    :cond_3f
    if-ne p2, v0, :cond_44

    if-eq p1, v0, :cond_44

    goto :goto_4a

    :cond_44
    if-le p1, p2, :cond_48

    :goto_46
    const/4 p1, -0x1

    goto :goto_4d

    :cond_48
    if-ge p1, p2, :cond_4c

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
