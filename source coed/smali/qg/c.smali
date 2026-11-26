###### Class qg.c (qg.c)
.class public final Lqg/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqg/c;->a:Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "SourceFormat(s="

    const-string v1, ")"

    invoke-static {v0, p0, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lqg/c;

    if-nez v0, :cond_5

    goto :goto_11

    :cond_5
    check-cast p1, Lqg/c;

    iget-object p1, p1, Lqg/c;->a:Ljava/lang/String;

    iget-object v0, p0, Lqg/c;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    :goto_11
    const/4 p1, 0x0

    return p1

    :cond_13
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lqg/c;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lqg/c;->a:Ljava/lang/String;

    invoke-static {v0}, Lqg/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class qg.c.a (qg.c$a)
.class public final Lqg/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_6d

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "hls"

    const-string v2, "mpd"

    sparse-switch v0, :sswitch_data_70

    goto :goto_69

    :sswitch_e
    const-string v0, "rtsp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto :goto_69

    :cond_17
    return-object v0

    :sswitch_18
    const-string v0, "m3u8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_56

    goto :goto_69

    :sswitch_21
    const-string v0, "dash"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_45

    goto :goto_69

    :sswitch_2a
    const-string v0, "udp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33

    goto :goto_69

    :cond_33
    return-object v0

    :sswitch_34
    const-string v0, "rtp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3d

    goto :goto_69

    :cond_3d
    return-object v0

    :sswitch_3e
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_45

    goto :goto_69

    :cond_45
    return-object v2

    :sswitch_46
    const-string v0, "m3u"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_56

    goto :goto_69

    :sswitch_4f
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_56

    goto :goto_69

    :cond_56
    return-object v1

    :sswitch_57
    const-string v0, "ts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_60

    goto :goto_69

    :cond_60
    return-object v0

    :sswitch_61
    const-string v0, "ss"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6c

    :goto_69
    const-string p0, "?"

    return-object p0

    :cond_6c
    return-object v0

    :cond_6d
    const/4 p0, 0x0

    return-object p0

    nop

    :sswitch_data_70
    .sparse-switch
        0xe60 -> :sswitch_61
        0xe7f -> :sswitch_57
        0x193ef -> :sswitch_4f
        0x19fcf -> :sswitch_46
        0x1a721 -> :sswitch_3e
        0x1ba6e -> :sswitch_34
        0x1c3c1 -> :sswitch_2a
        0x2eef92 -> :sswitch_21
        0x325a49 -> :sswitch_18
        0x35941f -> :sswitch_e
    .end sparse-switch
.end method
