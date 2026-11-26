###### Class ch.c (ch.c)
.class public final Lch/c;
.super Ljava/lang/Object;


# direct methods
.method public static a([B)Ljava/lang/String;
    .registers 9

    invoke-static {p0}, Ldc/k;->A([B)V

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_e
    invoke-virtual {v1, p0}, Ljava/io/OutputStream;->write([B)V

    sget-object p0, Lcc/r;->a:Lcc/r;
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_69

    invoke-interface {v1}, Ljava/io/Closeable;->close()V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    array-length v0, p0

    new-array v0, v0, [B

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_21
    if-ge v3, v1, :cond_4c

    aget-byte v5, p0, v3

    add-int/lit8 v6, v4, 0x1

    and-int/lit16 v5, v5, 0xff

    rem-int/lit8 v7, v4, 0x8

    packed-switch v7, :pswitch_data_70

    const/16 v7, 0x36

    goto :goto_44

    :pswitch_31
    const/16 v7, 0x14

    goto :goto_44

    :pswitch_34
    const/16 v7, 0x48

    goto :goto_44

    :pswitch_37
    const/16 v7, 0x69

    goto :goto_44

    :pswitch_3a
    const/16 v7, -0x11

    goto :goto_44

    :pswitch_3d
    const/16 v7, -0x42

    goto :goto_44

    :pswitch_40
    const/4 v7, -0x2

    goto :goto_44

    :pswitch_42
    const/16 v7, -0x36

    :goto_44
    xor-int/2addr v5, v7

    int-to-byte v5, v5

    aput-byte v5, v0, v4

    add-int/lit8 v3, v3, 0x1

    move v4, v6

    goto :goto_21

    :cond_4c
    invoke-static {v0}, Ldc/k;->A([B)V

    const/16 p0, 0x20

    invoke-static {p0}, La4/c;->e(I)V

    const/4 v1, 0x1

    invoke-static {v1, p0}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Lch/a;

    invoke-direct {v1, v2}, Lch/a;-><init>(I)V

    const-string v2, ""

    invoke-static {v0, v2, v1}, Ldc/k;->z([BLjava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_69
    move-exception p0

    :try_start_6a
    throw p0
    :try_end_6b
    .catchall {:try_start_6a .. :try_end_6b} :catchall_6b

    :catchall_6b
    move-exception v0

    invoke-static {v1, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_42
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
    .end packed-switch
.end method
