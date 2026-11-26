###### Class p7.a (p7.a)
.class public final Lp7/a;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_46

    goto :goto_44

    :sswitch_c
    const-string v1, "REPEAT_OFF"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :sswitch_1a
    const-string v1, "REPEAT_ALL"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :sswitch_28
    const-string v1, "REPEAT_SINGLE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    const/4 p0, 0x2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :sswitch_36
    const-string v1, "REPEAT_ALL_AND_SHUFFLE"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    const/4 p0, 0x3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_44
    :goto_44
    return-object v0

    nop

    :sswitch_data_46
    .sparse-switch
        -0x42a82c11 -> :sswitch_36
        -0x3964a094 -> :sswitch_28
        0x621b08dd -> :sswitch_1a
        0x621b3cab -> :sswitch_c
    .end sparse-switch
.end method

.method public static b(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 3
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1d

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1a

    const/4 v1, 0x2

    if-eq p0, v1, :cond_17

    const/4 v1, 0x3

    if-eq p0, v1, :cond_14

    return-object v0

    :cond_14
    const-string p0, "REPEAT_ALL_AND_SHUFFLE"

    return-object p0

    :cond_17
    const-string p0, "REPEAT_SINGLE"

    return-object p0

    :cond_1a
    const-string p0, "REPEAT_ALL"

    return-object p0

    :cond_1d
    const-string p0, "REPEAT_OFF"

    return-object p0
.end method
