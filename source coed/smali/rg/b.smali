###### Class rg.b (rg.b)
.class public final Lrg/b;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;
    .registers 5

    iget p0, p0, Lcom/google/android/exoplayer/MediaFormat;->c:I

    const/4 v0, -0x1

    if-ne p0, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    :cond_7
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float p0, p0

    const v1, 0x49742400    # 1000000.0f

    div-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2fMbps"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;
    .registers 2

    iget-object p0, p0, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    if-eqz p0, :cond_15

    invoke-static {p0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_15

    :cond_b
    const-string v0, "und"

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    return-object p0

    :cond_15
    :goto_15
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Lcom/google/android/exoplayer/MediaFormat;)Ljava/lang/String;
    .registers 3

    iget-object p0, p0, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    if-eqz p0, :cond_d

    const-string v0, " ("

    const-string v1, ")"

    invoke-static {v0, p0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Log/i0;I)Lrg/a$b;
    .registers 10

    and-int/lit8 v0, p5, 0x4

    const-string v1, "?"

    if-eqz v0, :cond_7

    move-object p2, v1

    :cond_7
    and-int/lit16 p5, p5, 0x80

    const/4 v0, 0x0

    if-eqz p5, :cond_d

    move-object p4, v0

    :cond_d
    sget-object p5, Lag/g0;->c:Lcc/n;

    if-nez p1, :cond_13

    const-string p1, ""

    :cond_13
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :try_start_17
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object p5

    sget-object v2, Lpg/p;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p5, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_33

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/net/CookieHandler;

    invoke-static {p5}, Ljava/net/CookieHandler;->setDefault(Ljava/net/CookieHandler;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_30} :catch_31

    goto :goto_33

    :catch_31
    sget-object p5, Lag/g0;->c:Lcc/n;

    :cond_33
    :goto_33
    invoke-static {p3}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object p5

    if-nez p5, :cond_3a

    move-object p5, v0

    :cond_3a
    new-instance v2, Lqg/c;

    invoke-direct {v2, p2}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_46

    goto :goto_47

    :cond_46
    move-object v2, v0

    :goto_47
    if-eqz v2, :cond_4c

    iget-object p2, v2, Lqg/c;->a:Ljava/lang/String;

    goto :goto_4d

    :cond_4c
    move-object p2, v0

    :goto_4d
    if-nez p2, :cond_53

    invoke-static {p1, p5, p3, v0}, Lug/c;->a(Landroid/net/Uri;Log/m;Lng/e;Ljh/j;)Ljava/lang/String;

    move-result-object p2

    :cond_53
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v2, Lag/k;->a:Lcc/n;

    if-eqz p5, :cond_71

    iget-object v2, p5, Log/m;->a:Log/a0$a;

    if-eqz v2, :cond_61

    goto :goto_62

    :cond_61
    move-object v2, v0

    :goto_62
    if-eqz v2, :cond_71

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    if-eqz v2, :cond_71

    const-string v3, "http"

    invoke-virtual {v2, v3}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_72

    :cond_71
    move-object v2, v0

    :goto_72
    invoke-static {v2}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    if-eqz p5, :cond_80

    invoke-virtual {p5, p3}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object v2

    goto :goto_81

    :cond_80
    move-object v2, v0

    :goto_81
    if-eqz v2, :cond_88

    const-string v3, "Referer"

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_88
    sget-object v2, Lpg/p;->a:Lcc/n;

    invoke-static {p3, v0, v1}, Lpg/p;->b(Lng/e;Ljh/j;Ljava/util/HashMap;)V

    const-string v2, "ExoPlayerLib/1.5.16"

    invoke-static {p5, v0, v1, p3, v2}, Lqg/e;->a(Log/m;Ljava/lang/String;Ljava/util/HashMap;Lng/e;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object p5

    if-eqz p5, :cond_c0

    invoke-static {p5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    if-eqz p5, :cond_c0

    const-string v0, "UTF-8"

    invoke-static {p5, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p5, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p5

    const/4 v2, 0x0

    invoke-static {p5, v2}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p5

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p5, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string p5, "Basic "

    invoke-virtual {p5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    const-string v0, "Authorization"

    invoke-virtual {v1, v0, p5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c0
    if-eqz p4, :cond_c6

    const-string p5, "unknown"

    iput-object p5, p4, Log/i0;->m:Ljava/lang/String;

    :cond_c6
    const-string p5, "hls"

    invoke-virtual {p2, p5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_dc

    if-eqz p4, :cond_d2

    iput-object p5, p4, Log/i0;->m:Ljava/lang/String;

    :cond_d2
    new-instance p2, Lrg/e;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p0, p3, p1}, Lrg/e;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11b

    :cond_dc
    const-string p5, "ts"

    invoke-virtual {p2, p5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    if-eqz p4, :cond_e8

    iput-object p5, p4, Log/i0;->m:Ljava/lang/String;

    :cond_e8
    new-instance p2, Lrg/d;

    invoke-direct {p2, p0, p1, p3}, Lrg/d;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    goto :goto_11b

    :cond_ee
    const-string v0, "mpd"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_100

    new-instance p2, Lrg/c;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p0, p3, p1}, Lrg/c;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11b

    :cond_100
    const-string v0, "ss"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_112

    new-instance p2, Lrg/f;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p0, p3, p1}, Lrg/f;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_11b

    :cond_112
    if-eqz p4, :cond_116

    iput-object p5, p4, Log/i0;->m:Ljava/lang/String;

    :cond_116
    new-instance p2, Lrg/d;

    invoke-direct {p2, p0, p1, p3}, Lrg/d;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    :goto_11b
    return-object p2
.end method
