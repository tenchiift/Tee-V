###### Class okhttp3.logging.Utf8Kt (okhttp3.logging.Utf8Kt)
.class public final Lokhttp3/logging/Utf8Kt;
.super Ljava/lang/Object;


# direct methods
.method public static final isProbablyUtf8(Lvd/e;)Z
    .registers 8

    const/4 v0, 0x0

    :try_start_1
    new-instance v4, Lvd/e;

    invoke-direct {v4}, Lvd/e;-><init>()V

    iget-wide v1, p0, Lvd/e;->b:J

    const-wide/16 v5, 0x40

    cmp-long v3, v1, v5

    if-lez v3, :cond_f

    goto :goto_10

    :cond_f
    move-wide v5, v1

    :goto_10
    const-wide/16 v2, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Lvd/e;->h(JLvd/e;J)V

    const/4 p0, 0x0

    :goto_17
    const/16 v1, 0x10

    if-ge p0, v1, :cond_36

    invoke-virtual {v4}, Lvd/e;->exhausted()Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_36

    :cond_22
    invoke-virtual {v4}, Lvd/e;->readUtf8CodePoint()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-static {v1}, Ljava/lang/Character;->isWhitespace(I)Z

    move-result v1
    :try_end_30
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_30} :catch_38

    if-nez v1, :cond_33

    goto :goto_38

    :cond_33
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_36
    :goto_36
    const/4 p0, 0x1

    return p0

    :catch_38
    :goto_38
    return v0
.end method
