###### Class ug.c (ug.c)
.class public final Lug/c;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/net/Uri;Log/m;Lng/e;Ljh/j;)Ljava/lang/String;
    .registers 10

    const-string v0, "sfl"

    const/4 v1, 0x0

    if-eqz p2, :cond_b

    invoke-virtual {p2, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_13

    :cond_b
    if-eqz p3, :cond_12

    invoke-virtual {p3, v0}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_13

    :cond_12
    move-object v2, v1

    :cond_13
    :goto_13
    invoke-static {v2}, Lqg/c$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_1a

    return-object p3

    :cond_1a
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p3

    const-string v0, "ts"

    if-eqz p3, :cond_60

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_29

    goto :goto_31

    :cond_29
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    :goto_31
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_156

    goto :goto_60

    :sswitch_39
    const-string v2, "rtsp"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_42

    goto :goto_60

    :cond_42
    return-object v2

    :sswitch_43
    const-string v2, "rtmp"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_126

    goto :goto_60

    :sswitch_4c
    const-string v2, "udp"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_55

    goto :goto_60

    :cond_55
    return-object v2

    :sswitch_56
    const-string v2, "rtp"

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_5f

    goto :goto_60

    :cond_5f
    return-object v2

    :cond_60
    :goto_60
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p3

    const-string v2, "mpd"

    const-string v3, "hls"

    const/4 v4, 0x0

    if-eqz p3, :cond_d7

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_72

    goto :goto_7a

    :cond_72
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {p3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    :goto_7a
    const-string v5, ".mpd"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_107

    const-string v5, ".mpd/manifest"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_8c

    goto/16 :goto_107

    :cond_8c
    const-string v5, ".m3u8"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_96

    goto/16 :goto_155

    :cond_96
    const-string v5, ".ism"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_c1

    const-string v5, ".isml"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_c1

    const-string v5, ".ism/manifest"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_c1

    const-string v5, ".isml/manifest"

    invoke-static {p3, v5, v4}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_b7

    goto :goto_c1

    :cond_b7
    const-string v5, "/ace/getstream"

    invoke-static {p3, v5, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p3

    if-eqz p3, :cond_d7

    goto/16 :goto_126

    :cond_c1
    :goto_c1
    const-string p0, "format=mpd-time-csf"

    invoke-static {p3, p0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_ca

    goto :goto_107

    :cond_ca
    const-string p0, "format=m3u8-csf"

    invoke-static {p3, p0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_d4

    goto/16 :goto_155

    :cond_d4
    const-string p0, "ss"

    return-object p0

    :cond_d7
    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_111

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_e4

    goto :goto_ec

    :cond_e4
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_ec
    const/16 p3, 0x2e

    invoke-static {p3, p0, p0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    sget-object v5, Lpg/p;->b:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/HashSet;

    invoke-virtual {v5, p3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_101

    goto :goto_126

    :cond_101
    invoke-static {p3, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_108

    :cond_107
    :goto_107
    return-object v2

    :cond_108
    const-string p3, "mpegts"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_111

    goto :goto_126

    :cond_111
    if-eqz p1, :cond_118

    invoke-virtual {p1, p2}, Log/m;->C(Lng/e;)Ljava/lang/String;

    move-result-object p0

    goto :goto_119

    :cond_118
    move-object p0, v1

    :goto_119
    invoke-static {p0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_120

    goto :goto_155

    :cond_120
    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_127

    :cond_126
    :goto_126
    return-object v0

    :cond_127
    sget-object p0, Lkg/g3;->z3:Lkg/g3;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lqg/c$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_13a

    new-instance p1, Lqg/c;

    invoke-direct {p1, p0}, Lqg/c;-><init>(Ljava/lang/String;)V

    goto :goto_13b

    :cond_13a
    move-object p1, v1

    :goto_13b
    if-eqz p1, :cond_140

    iget-object p0, p1, Lqg/c;->a:Ljava/lang/String;

    goto :goto_141

    :cond_140
    move-object p0, v1

    :goto_141
    if-nez p0, :cond_144

    goto :goto_14a

    :cond_144
    const-string p2, "?"

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    :goto_14a
    if-nez v4, :cond_14d

    goto :goto_14e

    :cond_14d
    move-object p1, v1

    :goto_14e
    if-eqz p1, :cond_152

    iget-object v1, p1, Lqg/c;->a:Ljava/lang/String;

    :cond_152
    if-eqz v1, :cond_155

    return-object v1

    :cond_155
    :goto_155
    return-object v3

    :sswitch_data_156
    .sparse-switch
        0x1ba6e -> :sswitch_56
        0x1c3c1 -> :sswitch_4c
        0x359365 -> :sswitch_43
        0x35941f -> :sswitch_39
    .end sparse-switch
.end method
