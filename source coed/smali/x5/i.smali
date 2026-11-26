###### Class x5.i (x5.i)
.class public final Lx5/i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lx5/i$b;,
        Lx5/i$a;,
        Lx5/i$e;,
        Lx5/i$d;,
        Lx5/i$c;,
        Lx5/i$f;
    }
.end annotation


# static fields
.field public static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lx5/i$a;",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;>;"
        }
    .end annotation
.end field

.field public static c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "^\\D?(\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx5/i;->a:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lx5/i;->b:Ljava/util/HashMap;

    const/4 v0, -0x1

    sput v0, Lx5/i;->c:I

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 6

    const-string v0, "audio/raw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_47

    sget p0, Ld7/j0;->a:I

    const/16 v3, 0x1a

    if-ge p0, v3, :cond_3a

    sget-object p0, Ld7/j0;->b:Ljava/lang/String;

    const-string v3, "R9"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v1, :cond_3a

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lx5/e;

    iget-object p0, p0, Lx5/e;->a:Ljava/lang/String;

    const-string v3, "OMX.MTK.AUDIO.DECODER.RAW"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    const-string p0, "OMX.google.raw.decoder"

    const/4 v3, 0x0

    invoke-static {p0, v0, v0, v3, v2}, Lx5/e;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;Z)Lx5/e;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3a
    new-instance p0, Lcom/applovin/impl/mediation/ads/d;

    invoke-direct {p0}, Lcom/applovin/impl/mediation/ads/d;-><init>()V

    new-instance v0, Lx5/h;

    invoke-direct {v0, p0}, Lx5/h;-><init>(Lx5/i$f;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_47
    sget p0, Ld7/j0;->a:I

    const/16 v0, 0x15

    if-ge p0, v0, :cond_82

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_82

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx5/e;

    iget-object v0, v0, Lx5/e;->a:Ljava/lang/String;

    const-string v3, "OMX.SEC.mp3.dec"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_73

    const-string v3, "OMX.SEC.MP3.Decoder"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_73

    const-string v3, "OMX.brcm.audio.mp3.decoder"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    :cond_73
    new-instance v0, Landroidx/appcompat/view/menu/r;

    const/16 v3, 0xd

    invoke-direct {v0, v3}, Landroidx/appcompat/view/menu/r;-><init>(I)V

    new-instance v3, Lx5/h;

    invoke-direct {v3, v0}, Lx5/h;-><init>(Lx5/i$f;)V

    invoke-static {p1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_82
    const/16 v0, 0x20

    if-ge p0, v0, :cond_a5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v1, :cond_a5

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lx5/e;

    iget-object p0, p0, Lx5/e;->a:Ljava/lang/String;

    const-string v0, "OMX.qti.audio.decoder.flac"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a5

    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lx5/e;

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a5
    return-void
.end method

.method public static b(Landroid/media/MediaCodecInfo;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getSupportedTypes()[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v0, :cond_14

    aget-object v2, p0, v1

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_11

    return-object v2

    :cond_11
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_14
    const-string p0, "video/dolby-vision"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    const-string p0, "OMX.MS.HEVCDV.Decoder"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    const-string p0, "video/hevcdv"

    return-object p0

    :cond_27
    const-string p0, "OMX.RTK.video.decoder"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "OMX.realtek.video.decoder.tunneled"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_60

    :cond_37
    const-string p0, "video/dv_hevc"

    return-object p0

    :cond_3a
    const-string p0, "audio/alac"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    const-string p0, "OMX.lge.alac.decoder"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    const-string p0, "audio/x-lg-alac"

    return-object p0

    :cond_4d
    const-string p0, "audio/flac"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_60

    const-string p0, "OMX.lge.flac.decoder"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_60

    const-string p0, "audio/x-lg-flac"

    return-object p0

    :cond_60
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Lcom/google/android/exoplayer2/Format;)Landroid/util/Pair;
    .registers 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/exoplayer2/Format;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const/16 v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x800

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x1000

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x200

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0x100

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x80

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x40

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x20

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v1, 0x8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/4 v9, 0x4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    iget-object v11, v0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    iget-object v13, v0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/16 v23, 0x0

    if-nez v11, :cond_56

    return-object v23

    :cond_56
    const-string v15, "\\."

    invoke-virtual {v11, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    const-string v15, "video/dolby-vision"

    iget-object v1, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sget-object v15, Lx5/i;->a:Ljava/util/regex/Pattern;

    const/16 v24, 0x9

    const/16 v25, 0x5

    const/16 v26, 0x0

    const/4 v7, 0x3

    const-string v9, "MediaCodecUtil"

    if-eqz v1, :cond_226

    array-length v0, v11

    const-string v1, "Ignoring malformed Dolby Vision codec string: "

    if-ge v0, v7, :cond_7a

    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_7a
    aget-object v0, v11, v3

    invoke-virtual {v15, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-nez v15, :cond_8a

    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_8a
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "04"

    const-string v13, "03"

    const-string v15, "02"

    const/16 v28, 0x2

    const-string v5, "01"

    if-nez v0, :cond_a0

    move-object/from16 v3, v23

    const/16 v29, 0x1

    goto/16 :goto_14b

    :cond_a0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v17

    packed-switch v17, :pswitch_data_78a

    const/4 v3, -0x1

    const/16 v29, 0x1

    goto/16 :goto_12c

    :pswitch_ac
    const/16 v29, 0x1

    const-string v3, "09"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b8

    goto/16 :goto_129

    :cond_b8
    const/16 v3, 0x9

    goto/16 :goto_12c

    :pswitch_bc
    const/16 v29, 0x1

    const-string v3, "08"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    goto/16 :goto_129

    :cond_c8
    const/16 v3, 0x8

    goto/16 :goto_12c

    :pswitch_cc
    const/16 v29, 0x1

    const-string v3, "07"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d7

    goto :goto_129

    :cond_d7
    const/4 v3, 0x7

    goto :goto_12c

    :pswitch_d9
    const/16 v29, 0x1

    const-string v3, "06"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e4

    goto :goto_129

    :cond_e4
    const/4 v3, 0x6

    goto :goto_12c

    :pswitch_e6
    const/16 v29, 0x1

    const-string v3, "05"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f1

    goto :goto_129

    :cond_f1
    const/4 v3, 0x5

    goto :goto_12c

    :pswitch_f3
    const/16 v29, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_fc

    goto :goto_129

    :cond_fc
    const/4 v3, 0x4

    goto :goto_12c

    :pswitch_fe
    const/16 v29, 0x1

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_107

    goto :goto_129

    :cond_107
    const/4 v3, 0x3

    goto :goto_12c

    :pswitch_109
    const/16 v29, 0x1

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_112

    goto :goto_129

    :cond_112
    const/4 v3, 0x2

    goto :goto_12c

    :pswitch_114
    const/16 v29, 0x1

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11d

    goto :goto_129

    :cond_11d
    const/4 v3, 0x1

    goto :goto_12c

    :pswitch_11f
    const/16 v29, 0x1

    const-string v3, "00"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12b

    :goto_129
    const/4 v3, -0x1

    goto :goto_12c

    :cond_12b
    const/4 v3, 0x0

    :goto_12c
    packed-switch v3, :pswitch_data_7a2

    move-object/from16 v3, v23

    goto :goto_14b

    :pswitch_132
    move-object v3, v8

    goto :goto_14b

    :pswitch_134
    move-object v3, v10

    goto :goto_14b

    :pswitch_136
    move-object v3, v12

    goto :goto_14b

    :pswitch_138
    move-object v3, v14

    goto :goto_14b

    :pswitch_13a
    move-object/from16 v3, v16

    goto :goto_14b

    :pswitch_13d
    move-object/from16 v3, v21

    goto :goto_14b

    :pswitch_140
    move-object/from16 v3, v18

    goto :goto_14b

    :pswitch_143
    move-object/from16 v3, v22

    goto :goto_14b

    :pswitch_146
    move-object/from16 v3, v20

    goto :goto_14b

    :pswitch_149
    move-object/from16 v3, v19

    :goto_14b
    if-nez v3, :cond_153

    const-string v1, "Unknown Dolby Vision profile string: "

    invoke-static {v1, v0, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_153
    aget-object v0, v11, v28

    if-nez v0, :cond_15b

    :goto_157
    move-object/from16 v2, v23

    goto/16 :goto_218

    :cond_15b
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_7ba

    :goto_162
    const/4 v1, -0x1

    goto/16 :goto_1f6

    :sswitch_165
    const-string v1, "13"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16e

    goto :goto_162

    :cond_16e
    const/16 v1, 0xc

    goto/16 :goto_1f6

    :sswitch_172
    const-string v1, "12"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17b

    goto :goto_162

    :cond_17b
    const/16 v1, 0xb

    goto/16 :goto_1f6

    :sswitch_17f
    const-string v1, "11"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_188

    goto :goto_162

    :cond_188
    const/16 v1, 0xa

    goto/16 :goto_1f6

    :sswitch_18c
    const-string v1, "10"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_195

    goto :goto_162

    :cond_195
    const/16 v1, 0x9

    goto/16 :goto_1f6

    :sswitch_199
    const-string v1, "09"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a2

    goto :goto_162

    :cond_1a2
    const/16 v1, 0x8

    goto :goto_1f6

    :sswitch_1a5
    const-string v1, "08"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ae

    goto :goto_162

    :cond_1ae
    const/4 v1, 0x7

    goto :goto_1f6

    :sswitch_1b0
    const-string v1, "07"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b9

    goto :goto_162

    :cond_1b9
    const/4 v1, 0x6

    goto :goto_1f6

    :sswitch_1bb
    const-string v1, "06"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c4

    goto :goto_162

    :cond_1c4
    const/4 v1, 0x5

    goto :goto_1f6

    :sswitch_1c6
    const-string v1, "05"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1cf

    goto :goto_162

    :cond_1cf
    const/4 v1, 0x4

    goto :goto_1f6

    :sswitch_1d1
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    goto :goto_162

    :cond_1d8
    const/4 v1, 0x3

    goto :goto_1f6

    :sswitch_1da
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e1

    goto :goto_162

    :cond_1e1
    const/4 v1, 0x2

    goto :goto_1f6

    :sswitch_1e3
    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1eb

    goto/16 :goto_162

    :cond_1eb
    const/4 v1, 0x1

    goto :goto_1f6

    :sswitch_1ed
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f5

    goto/16 :goto_162

    :cond_1f5
    const/4 v1, 0x0

    :goto_1f6
    packed-switch v1, :pswitch_data_7f0

    goto/16 :goto_157

    :pswitch_1fb
    move-object v2, v6

    goto :goto_218

    :pswitch_1fd
    move-object v2, v4

    goto :goto_218

    :pswitch_1ff
    move-object v2, v8

    goto :goto_218

    :pswitch_201
    move-object v2, v10

    goto :goto_218

    :pswitch_203
    move-object v2, v12

    goto :goto_218

    :pswitch_205
    move-object v2, v14

    goto :goto_218

    :pswitch_207
    move-object/from16 v2, v16

    goto :goto_218

    :pswitch_20a
    move-object/from16 v2, v21

    goto :goto_218

    :pswitch_20d
    move-object/from16 v2, v18

    goto :goto_218

    :pswitch_210
    move-object/from16 v2, v22

    goto :goto_218

    :pswitch_213
    move-object/from16 v2, v20

    goto :goto_218

    :pswitch_216
    move-object/from16 v2, v19

    :goto_218
    :pswitch_218
    if-nez v2, :cond_220

    const-string v1, "Unknown Dolby Vision level string: "

    invoke-static {v1, v0, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_220
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v3, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_226
    const/16 v28, 0x2

    const/16 v29, 0x1

    aget-object v1, v11, v26

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_80e

    :goto_236
    const/4 v1, -0x1

    goto :goto_284

    :sswitch_238
    const-string v3, "vp09"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_241

    goto :goto_236

    :cond_241
    const/4 v1, 0x6

    goto :goto_284

    :sswitch_243
    const-string v3, "mp4a"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24c

    goto :goto_236

    :cond_24c
    const/4 v1, 0x5

    goto :goto_284

    :sswitch_24e
    const-string v3, "hvc1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_257

    goto :goto_236

    :cond_257
    const/4 v1, 0x4

    goto :goto_284

    :sswitch_259
    const-string v3, "hev1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_262

    goto :goto_236

    :cond_262
    const/4 v1, 0x3

    goto :goto_284

    :sswitch_264
    const-string v3, "avc2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26d

    goto :goto_236

    :cond_26d
    const/4 v1, 0x2

    goto :goto_284

    :sswitch_26f
    const-string v3, "avc1"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_278

    goto :goto_236

    :cond_278
    const/4 v1, 0x1

    goto :goto_284

    :sswitch_27a
    const-string v3, "av01"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_283

    goto :goto_236

    :cond_283
    const/4 v1, 0x0

    :goto_284
    const/16 v5, 0x4000

    const v30, 0x8000

    const/16 v3, 0x14

    const/high16 v31, 0x10000

    const/16 v32, 0x2000

    packed-switch v1, :pswitch_data_82c

    return-object v23

    :pswitch_293
    array-length v0, v11

    const-string v1, "Ignoring malformed VP9 codec string: "

    if-ge v0, v7, :cond_29c

    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_29c
    :try_start_29c
    aget-object v0, v11, v29

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget-object v2, v11, v28

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_2a8
    .catch Ljava/lang/NumberFormatException; {:try_start_29c .. :try_end_2a8} :catch_32c

    if-eqz v0, :cond_2bc

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2ba

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2b8

    if-eq v0, v7, :cond_2b5

    const/4 v2, -0x1

    :goto_2b3
    const/4 v4, -0x1

    goto :goto_2be

    :cond_2b5
    const/16 v2, 0x8

    goto :goto_2b3

    :cond_2b8
    const/4 v2, 0x4

    goto :goto_2b3

    :cond_2ba
    const/4 v2, 0x2

    goto :goto_2b3

    :cond_2bc
    const/4 v2, 0x1

    goto :goto_2b3

    :goto_2be
    if-ne v2, v4, :cond_2c6

    const-string v1, "Unknown VP9 profile: "

    invoke-static {v0, v1, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_2c6
    const/16 v0, 0xa

    if-eq v1, v0, :cond_314

    const/16 v0, 0xb

    if-eq v1, v0, :cond_312

    if-eq v1, v3, :cond_310

    const/16 v0, 0x15

    if-eq v1, v0, :cond_30d

    const/16 v0, 0x1e

    if-eq v1, v0, :cond_30a

    const/16 v0, 0x1f

    if-eq v1, v0, :cond_307

    const/16 v0, 0x28

    if-eq v1, v0, :cond_304

    const/16 v0, 0x29

    if-eq v1, v0, :cond_301

    const/16 v0, 0x32

    if-eq v1, v0, :cond_2fe

    const/16 v0, 0x33

    if-eq v1, v0, :cond_2fb

    packed-switch v1, :pswitch_data_83e

    const/4 v3, -0x1

    :goto_2f0
    const/4 v4, -0x1

    goto :goto_316

    :pswitch_2f2
    const/16 v3, 0x2000

    goto :goto_2f0

    :pswitch_2f5
    const/16 v3, 0x1000

    goto :goto_2f0

    :pswitch_2f8
    const/16 v3, 0x800

    goto :goto_2f0

    :cond_2fb
    const/16 v3, 0x200

    goto :goto_2f0

    :cond_2fe
    const/16 v3, 0x100

    goto :goto_2f0

    :cond_301
    const/16 v3, 0x80

    goto :goto_2f0

    :cond_304
    const/16 v3, 0x40

    goto :goto_2f0

    :cond_307
    const/16 v3, 0x20

    goto :goto_2f0

    :cond_30a
    const/16 v3, 0x10

    goto :goto_2f0

    :cond_30d
    const/16 v3, 0x8

    goto :goto_2f0

    :cond_310
    const/4 v3, 0x4

    goto :goto_2f0

    :cond_312
    const/4 v3, 0x2

    goto :goto_2f0

    :cond_314
    const/4 v3, 0x1

    goto :goto_2f0

    :goto_316
    if-ne v3, v4, :cond_31e

    const-string v0, "Unknown VP9 level: "

    invoke-static {v1, v0, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_31e
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :catch_32c
    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :pswitch_330
    array-length v0, v11

    const-string v1, "Ignoring malformed MP4A codec string: "

    if-eq v0, v7, :cond_339

    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_339
    const/16 v29, 0x1

    :try_start_33b
    aget-object v0, v11, v29

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ld7/s;->e(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "audio/mp4a-latm"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a1

    const/16 v28, 0x2

    aget-object v0, v11, v28

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v2, 0x11

    if-eq v0, v2, :cond_38b

    if-eq v0, v3, :cond_371

    const/16 v2, 0x17

    if-eq v0, v2, :cond_388

    const/16 v2, 0x1d

    if-eq v0, v2, :cond_385

    const/16 v2, 0x27

    if-eq v0, v2, :cond_382

    const/16 v2, 0x2a

    if-eq v0, v2, :cond_37f

    packed-switch v0, :pswitch_data_848

    const/4 v3, -0x1

    :cond_371
    :goto_371
    const/4 v4, -0x1

    goto :goto_38e

    :pswitch_373
    const/4 v3, 0x6

    goto :goto_371

    :pswitch_375
    const/4 v3, 0x5

    goto :goto_371

    :pswitch_377
    const/4 v3, 0x4

    goto :goto_371

    :pswitch_379
    const/4 v3, 0x3

    goto :goto_371

    :pswitch_37b
    const/4 v3, 0x2

    goto :goto_371

    :pswitch_37d
    const/4 v3, 0x1

    goto :goto_371

    :cond_37f
    const/16 v3, 0x2a

    goto :goto_371

    :cond_382
    const/16 v3, 0x27

    goto :goto_371

    :cond_385
    const/16 v3, 0x1d

    goto :goto_371

    :cond_388
    const/16 v3, 0x17

    goto :goto_371

    :cond_38b
    const/16 v3, 0x11

    goto :goto_371

    :goto_38e
    if-eq v3, v4, :cond_3a1

    new-instance v0, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_39d
    .catch Ljava/lang/NumberFormatException; {:try_start_33b .. :try_end_39d} :catch_39e

    return-object v0

    :catch_39e
    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a1
    return-object v23

    :pswitch_3a2
    const/16 v0, 0xb

    array-length v1, v11

    const-string v0, "Ignoring malformed HEVC codec string: "

    const/4 v3, 0x4

    if-ge v1, v3, :cond_3ae

    invoke-static {v0, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_3ae
    const/4 v1, 0x1

    aget-object v3, v11, v1

    invoke-virtual {v15, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v15

    if-nez v15, :cond_3bf

    invoke-static {v0, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_3bf
    invoke-virtual {v3, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3cd

    const/4 v0, 0x1

    goto :goto_3d6

    :cond_3cd
    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e9

    const/4 v0, 0x2

    :goto_3d6
    aget-object v1, v11, v7

    if-nez v1, :cond_3de

    :goto_3da
    move-object/from16 v2, v23

    goto/16 :goto_5d7

    :cond_3de
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_858

    :goto_3e5
    const/16 v27, -0x1

    goto/16 :goto_55c

    :sswitch_3e9
    const-string v3, "L186"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3f2

    goto :goto_3e5

    :cond_3f2
    const/16 v3, 0x19

    const/16 v27, 0x19

    goto/16 :goto_55c

    :sswitch_3f8
    const-string v3, "L183"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_401

    goto :goto_3e5

    :cond_401
    const/16 v3, 0x18

    const/16 v27, 0x18

    goto/16 :goto_55c

    :sswitch_407
    const-string v3, "L180"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_410

    goto :goto_3e5

    :cond_410
    const/16 v3, 0x17

    const/16 v27, 0x17

    goto/16 :goto_55c

    :sswitch_416
    const-string v3, "L156"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41f

    goto :goto_3e5

    :cond_41f
    const/16 v3, 0x16

    const/16 v27, 0x16

    goto/16 :goto_55c

    :sswitch_425
    const-string v3, "L153"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42e

    goto :goto_3e5

    :cond_42e
    const/16 v3, 0x15

    const/16 v27, 0x15

    goto/16 :goto_55c

    :sswitch_434
    const-string v3, "L150"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_43d

    goto :goto_3e5

    :cond_43d
    const/16 v27, 0x14

    goto/16 :goto_55c

    :sswitch_441
    const-string v3, "L123"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_44a

    goto :goto_3e5

    :cond_44a
    const/16 v3, 0x13

    const/16 v27, 0x13

    goto/16 :goto_55c

    :sswitch_450
    const-string v3, "L120"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_459

    goto :goto_3e5

    :cond_459
    const/16 v3, 0x12

    const/16 v27, 0x12

    goto/16 :goto_55c

    :sswitch_45f
    const-string v3, "H186"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_469

    goto/16 :goto_3e5

    :cond_469
    const/16 v3, 0x11

    const/16 v27, 0x11

    goto/16 :goto_55c

    :sswitch_46f
    const-string v3, "H183"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_479

    goto/16 :goto_3e5

    :cond_479
    const/16 v27, 0x10

    goto/16 :goto_55c

    :sswitch_47d
    const-string v3, "H180"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_487

    goto/16 :goto_3e5

    :cond_487
    const/16 v3, 0xf

    const/16 v27, 0xf

    goto/16 :goto_55c

    :sswitch_48d
    const-string v3, "H156"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_497

    goto/16 :goto_3e5

    :cond_497
    const/16 v3, 0xe

    const/16 v27, 0xe

    goto/16 :goto_55c

    :sswitch_49d
    const-string v3, "H153"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a7

    goto/16 :goto_3e5

    :cond_4a7
    const/16 v3, 0xd

    const/16 v27, 0xd

    goto/16 :goto_55c

    :sswitch_4ad
    const-string v3, "H150"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4b7

    goto/16 :goto_3e5

    :cond_4b7
    const/16 v3, 0xc

    const/16 v27, 0xc

    goto/16 :goto_55c

    :sswitch_4bd
    const-string v3, "H123"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4c7

    goto/16 :goto_3e5

    :cond_4c7
    const/16 v27, 0xb

    goto/16 :goto_55c

    :sswitch_4cb
    const-string v3, "H120"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4d5

    goto/16 :goto_3e5

    :cond_4d5
    const/16 v27, 0xa

    goto/16 :goto_55c

    :sswitch_4d9
    const-string v3, "L93"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4e3

    goto/16 :goto_3e5

    :cond_4e3
    const/16 v27, 0x9

    goto/16 :goto_55c

    :sswitch_4e7
    const-string v3, "L90"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f1

    goto/16 :goto_3e5

    :cond_4f1
    const/16 v27, 0x8

    goto/16 :goto_55c

    :sswitch_4f5
    const-string v3, "L63"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4ff

    goto/16 :goto_3e5

    :cond_4ff
    const/16 v27, 0x7

    goto :goto_55c

    :sswitch_502
    const-string v3, "L60"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_50c

    goto/16 :goto_3e5

    :cond_50c
    const/16 v27, 0x6

    goto :goto_55c

    :sswitch_50f
    const-string v3, "L30"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_519

    goto/16 :goto_3e5

    :cond_519
    const/16 v27, 0x5

    goto :goto_55c

    :sswitch_51c
    const-string v3, "H93"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_526

    goto/16 :goto_3e5

    :cond_526
    const/16 v27, 0x4

    goto :goto_55c

    :sswitch_529
    const-string v3, "H90"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_533

    goto/16 :goto_3e5

    :cond_533
    const/16 v27, 0x3

    goto :goto_55c

    :sswitch_536
    const-string v3, "H63"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_540

    goto/16 :goto_3e5

    :cond_540
    const/16 v27, 0x2

    goto :goto_55c

    :sswitch_543
    const-string v3, "H60"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54d

    goto/16 :goto_3e5

    :cond_54d
    const/16 v27, 0x1

    goto :goto_55c

    :sswitch_550
    const-string v3, "H30"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_55a

    goto/16 :goto_3e5

    :cond_55a
    const/16 v27, 0x0

    :goto_55c
    packed-switch v27, :pswitch_data_8c2

    goto/16 :goto_3da

    :pswitch_561
    const/high16 v2, 0x1000000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_569
    const/high16 v2, 0x400000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_571
    const/high16 v2, 0x100000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_579
    const/high16 v2, 0x40000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_581
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_587
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto/16 :goto_5d7

    :pswitch_58d
    move-object v2, v6

    goto :goto_5d7

    :pswitch_58f
    const/high16 v2, 0x2000000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_596
    const/high16 v2, 0x800000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_59d
    const/high16 v2, 0x200000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_5a4
    const/high16 v2, 0x80000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_5ab
    const/high16 v2, 0x20000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_5b2
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_5b7
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_5d7

    :pswitch_5bc
    move-object v2, v4

    goto :goto_5d7

    :pswitch_5be
    move-object v2, v10

    goto :goto_5d7

    :pswitch_5c0
    move-object v2, v14

    goto :goto_5d7

    :pswitch_5c2
    move-object/from16 v2, v21

    goto :goto_5d7

    :pswitch_5c5
    move-object/from16 v2, v22

    goto :goto_5d7

    :pswitch_5c8
    move-object/from16 v2, v19

    goto :goto_5d7

    :pswitch_5cb
    move-object v2, v8

    goto :goto_5d7

    :pswitch_5cd
    move-object v2, v12

    goto :goto_5d7

    :pswitch_5cf
    move-object/from16 v2, v16

    goto :goto_5d7

    :pswitch_5d2
    move-object/from16 v2, v18

    goto :goto_5d7

    :pswitch_5d5
    move-object/from16 v2, v20

    :goto_5d7
    :pswitch_5d7
    if-nez v2, :cond_5df

    const-string v0, "Unknown HEVC level string: "

    invoke-static {v0, v1, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_5df
    new-instance v1, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v1, v0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_5e9
    const-string v1, "Unknown HEVC profile string: "

    invoke-static {v1, v0, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :pswitch_5ef
    array-length v0, v11

    const-string v1, "Ignoring malformed AVC codec string: "

    const/4 v2, 0x2

    if-ge v0, v2, :cond_5f9

    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_5f9
    const/16 v29, 0x1

    :try_start_5fb
    aget-object v0, v11, v29

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_61d

    aget-object v0, v11, v29

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x10

    invoke-static {v0, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    aget-object v3, v11, v29

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_632

    :cond_61d
    const/16 v2, 0x10

    array-length v0, v11

    if-lt v0, v7, :cond_6bf

    const/16 v29, 0x1

    aget-object v0, v11, v29

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v28, 0x2

    aget-object v3, v11, v28

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_632
    .catch Ljava/lang/NumberFormatException; {:try_start_5fb .. :try_end_632} :catch_6cf

    :goto_632
    const/16 v3, 0x42

    if-eq v0, v3, :cond_661

    const/16 v3, 0x4d

    if-eq v0, v3, :cond_65f

    const/16 v3, 0x58

    if-eq v0, v3, :cond_65d

    const/16 v3, 0x64

    if-eq v0, v3, :cond_65a

    const/16 v3, 0x6e

    if-eq v0, v3, :cond_657

    const/16 v3, 0x7a

    if-eq v0, v3, :cond_654

    const/16 v3, 0xf4

    if-eq v0, v3, :cond_651

    const/4 v3, -0x1

    :goto_64f
    const/4 v4, -0x1

    goto :goto_663

    :cond_651
    const/16 v3, 0x40

    goto :goto_64f

    :cond_654
    const/16 v3, 0x20

    goto :goto_64f

    :cond_657
    const/16 v3, 0x10

    goto :goto_64f

    :cond_65a
    const/16 v3, 0x8

    goto :goto_64f

    :cond_65d
    const/4 v3, 0x4

    goto :goto_64f

    :cond_65f
    const/4 v3, 0x2

    goto :goto_64f

    :cond_661
    const/4 v3, 0x1

    goto :goto_64f

    :goto_663
    if-ne v3, v4, :cond_66b

    const-string v1, "Unknown AVC profile: "

    invoke-static {v0, v1, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_66b
    packed-switch v1, :pswitch_data_8fa

    packed-switch v1, :pswitch_data_906

    packed-switch v1, :pswitch_data_910

    packed-switch v1, :pswitch_data_91a

    packed-switch v1, :pswitch_data_924

    const/4 v2, -0x1

    :goto_67b
    :pswitch_67b
    const/4 v4, -0x1

    goto :goto_6a9

    :pswitch_67d
    const/high16 v2, 0x10000

    goto :goto_67b

    :pswitch_680
    const v2, 0x8000

    goto :goto_67b

    :pswitch_684
    const/16 v2, 0x4000

    goto :goto_67b

    :pswitch_687
    const/16 v2, 0x2000

    goto :goto_67b

    :pswitch_68a
    const/16 v2, 0x1000

    goto :goto_67b

    :pswitch_68d
    const/16 v2, 0x800

    goto :goto_67b

    :pswitch_690
    const/16 v2, 0x400

    goto :goto_67b

    :pswitch_693
    const/16 v2, 0x200

    goto :goto_67b

    :pswitch_696
    const/16 v2, 0x100

    goto :goto_67b

    :pswitch_699
    const/16 v2, 0x80

    goto :goto_67b

    :pswitch_69c
    const/16 v2, 0x40

    goto :goto_67b

    :pswitch_69f
    const/16 v2, 0x20

    goto :goto_67b

    :pswitch_6a2
    const/16 v2, 0x8

    goto :goto_67b

    :pswitch_6a5
    const/4 v2, 0x4

    goto :goto_67b

    :pswitch_6a7
    const/4 v2, 0x1

    goto :goto_67b

    :goto_6a9
    if-ne v2, v4, :cond_6b1

    const-string v0, "Unknown AVC level: "

    invoke-static {v1, v0, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_6b1
    new-instance v0, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_6bf
    :try_start_6bf
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6ce
    .catch Ljava/lang/NumberFormatException; {:try_start_6bf .. :try_end_6ce} :catch_6cf

    return-object v23

    :catch_6cf
    invoke-static {v1, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :pswitch_6d3
    const/16 v2, 0x10

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    array-length v1, v11

    const-string v3, "Ignoring malformed AV1 codec string: "

    const/4 v4, 0x4

    if-ge v1, v4, :cond_6e1

    invoke-static {v3, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_6e1
    const/16 v29, 0x1

    :try_start_6e3
    aget-object v1, v11, v29

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v6, 0x2

    aget-object v8, v11, v6

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v7, v11, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_6fb
    .catch Ljava/lang/NumberFormatException; {:try_start_6e3 .. :try_end_6fb} :catch_786

    if-eqz v1, :cond_703

    const-string v0, "Unknown AV1 profile: "

    invoke-static {v1, v0, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_703
    const/16 v1, 0x8

    if-eq v3, v1, :cond_711

    const/16 v7, 0xa

    if-eq v3, v7, :cond_711

    const-string v0, "Unknown AV1 bit depth: "

    invoke-static {v3, v0, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_711
    if-ne v3, v1, :cond_715

    const/4 v0, 0x1

    goto :goto_727

    :cond_715
    if-eqz v0, :cond_726

    iget-object v3, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->d:[B

    if-nez v3, :cond_723

    iget v0, v0, Lcom/google/android/exoplayer2/video/ColorInfo;->c:I

    const/4 v3, 0x7

    if-eq v0, v3, :cond_723

    const/4 v3, 0x6

    if-ne v0, v3, :cond_726

    :cond_723
    const/16 v0, 0x1000

    goto :goto_727

    :cond_726
    const/4 v0, 0x2

    :goto_727
    packed-switch v8, :pswitch_data_92e

    const/4 v1, -0x1

    :goto_72b
    :pswitch_72b
    const/4 v4, -0x1

    goto :goto_770

    :pswitch_72d
    const/high16 v1, 0x800000

    goto :goto_72b

    :pswitch_730
    const/high16 v1, 0x400000

    goto :goto_72b

    :pswitch_733
    const/high16 v1, 0x200000

    goto :goto_72b

    :pswitch_736
    const/high16 v1, 0x100000

    goto :goto_72b

    :pswitch_739
    const/high16 v1, 0x80000

    goto :goto_72b

    :pswitch_73c
    const/high16 v1, 0x40000

    goto :goto_72b

    :pswitch_73f
    const/high16 v1, 0x20000

    goto :goto_72b

    :pswitch_742
    const/high16 v1, 0x10000

    goto :goto_72b

    :pswitch_745
    const v1, 0x8000

    goto :goto_72b

    :pswitch_749
    const/16 v1, 0x4000

    goto :goto_72b

    :pswitch_74c
    const/16 v1, 0x2000

    goto :goto_72b

    :pswitch_74f
    const/16 v1, 0x1000

    goto :goto_72b

    :pswitch_752
    const/16 v1, 0x800

    goto :goto_72b

    :pswitch_755
    const/16 v1, 0x400

    goto :goto_72b

    :pswitch_758
    const/16 v1, 0x200

    goto :goto_72b

    :pswitch_75b
    const/16 v1, 0x100

    goto :goto_72b

    :pswitch_75e
    const/16 v1, 0x80

    goto :goto_72b

    :pswitch_761
    const/16 v1, 0x40

    goto :goto_72b

    :pswitch_764
    const/16 v1, 0x20

    goto :goto_72b

    :pswitch_767
    const/16 v1, 0x10

    goto :goto_72b

    :pswitch_76a
    const/4 v1, 0x4

    goto :goto_72b

    :pswitch_76c
    const/4 v1, 0x2

    goto :goto_72b

    :pswitch_76e
    const/4 v1, 0x1

    goto :goto_72b

    :goto_770
    if-ne v1, v4, :cond_778

    const-string v0, "Unknown AV1 level: "

    invoke-static {v8, v0, v9}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v23

    :cond_778
    new-instance v2, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :catch_786
    invoke-static {v3, v13, v9}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v23

    :pswitch_data_78a
    .packed-switch 0x600
        :pswitch_11f
        :pswitch_114
        :pswitch_109
        :pswitch_fe
        :pswitch_f3
        :pswitch_e6
        :pswitch_d9
        :pswitch_cc
        :pswitch_bc
        :pswitch_ac
    .end packed-switch

    :pswitch_data_7a2
    .packed-switch 0x0
        :pswitch_149
        :pswitch_146
        :pswitch_143
        :pswitch_140
        :pswitch_13d
        :pswitch_13a
        :pswitch_138
        :pswitch_136
        :pswitch_134
        :pswitch_132
    .end packed-switch

    :sswitch_data_7ba
    .sparse-switch
        0x601 -> :sswitch_1ed
        0x602 -> :sswitch_1e3
        0x603 -> :sswitch_1da
        0x604 -> :sswitch_1d1
        0x605 -> :sswitch_1c6
        0x606 -> :sswitch_1bb
        0x607 -> :sswitch_1b0
        0x608 -> :sswitch_1a5
        0x609 -> :sswitch_199
        0x61f -> :sswitch_18c
        0x620 -> :sswitch_17f
        0x621 -> :sswitch_172
        0x622 -> :sswitch_165
    .end sparse-switch

    :pswitch_data_7f0
    .packed-switch 0x0
        :pswitch_216
        :pswitch_213
        :pswitch_210
        :pswitch_20d
        :pswitch_20a
        :pswitch_207
        :pswitch_205
        :pswitch_203
        :pswitch_201
        :pswitch_1ff
        :pswitch_218
        :pswitch_1fd
        :pswitch_1fb
    .end packed-switch

    :sswitch_data_80e
    .sparse-switch
        0x2dd8f6 -> :sswitch_27a
        0x2ddf23 -> :sswitch_26f
        0x2ddf24 -> :sswitch_264
        0x30d038 -> :sswitch_259
        0x310dbc -> :sswitch_24e
        0x333790 -> :sswitch_243
        0x374e43 -> :sswitch_238
    .end sparse-switch

    :pswitch_data_82c
    .packed-switch 0x0
        :pswitch_6d3
        :pswitch_5ef
        :pswitch_5ef
        :pswitch_3a2
        :pswitch_3a2
        :pswitch_330
        :pswitch_293
    .end packed-switch

    :pswitch_data_83e
    .packed-switch 0x3c
        :pswitch_2f8
        :pswitch_2f5
        :pswitch_2f2
    .end packed-switch

    :pswitch_data_848
    .packed-switch 0x1
        :pswitch_37d
        :pswitch_37b
        :pswitch_379
        :pswitch_377
        :pswitch_375
        :pswitch_373
    .end packed-switch

    :sswitch_data_858
    .sparse-switch
        0x114a5 -> :sswitch_550
        0x11502 -> :sswitch_543
        0x11505 -> :sswitch_536
        0x1155f -> :sswitch_529
        0x11562 -> :sswitch_51c
        0x123a9 -> :sswitch_50f
        0x12406 -> :sswitch_502
        0x12409 -> :sswitch_4f5
        0x12463 -> :sswitch_4e7
        0x12466 -> :sswitch_4d9
        0x2178e7 -> :sswitch_4cb
        0x2178ea -> :sswitch_4bd
        0x217944 -> :sswitch_4ad
        0x217947 -> :sswitch_49d
        0x21794a -> :sswitch_48d
        0x2179a1 -> :sswitch_47d
        0x2179a4 -> :sswitch_46f
        0x2179a7 -> :sswitch_45f
        0x234a63 -> :sswitch_450
        0x234a66 -> :sswitch_441
        0x234ac0 -> :sswitch_434
        0x234ac3 -> :sswitch_425
        0x234ac6 -> :sswitch_416
        0x234b1d -> :sswitch_407
        0x234b20 -> :sswitch_3f8
        0x234b23 -> :sswitch_3e9
    .end sparse-switch

    :pswitch_data_8c2
    .packed-switch 0x0
        :pswitch_5d5
        :pswitch_5d2
        :pswitch_5cf
        :pswitch_5cd
        :pswitch_5cb
        :pswitch_5c8
        :pswitch_5c5
        :pswitch_5c2
        :pswitch_5c0
        :pswitch_5be
        :pswitch_5bc
        :pswitch_5b7
        :pswitch_5b2
        :pswitch_5ab
        :pswitch_5a4
        :pswitch_59d
        :pswitch_596
        :pswitch_58f
        :pswitch_5d7
        :pswitch_58d
        :pswitch_587
        :pswitch_581
        :pswitch_579
        :pswitch_571
        :pswitch_569
        :pswitch_561
    .end packed-switch

    :pswitch_data_8fa
    .packed-switch 0xa
        :pswitch_6a7
        :pswitch_6a5
        :pswitch_6a2
        :pswitch_67b
    .end packed-switch

    :pswitch_data_906
    .packed-switch 0x14
        :pswitch_69f
        :pswitch_69c
        :pswitch_699
    .end packed-switch

    :pswitch_data_910
    .packed-switch 0x1e
        :pswitch_696
        :pswitch_693
        :pswitch_690
    .end packed-switch

    :pswitch_data_91a
    .packed-switch 0x28
        :pswitch_68d
        :pswitch_68a
        :pswitch_687
    .end packed-switch

    :pswitch_data_924
    .packed-switch 0x32
        :pswitch_684
        :pswitch_680
        :pswitch_67d
    .end packed-switch

    :pswitch_data_92e
    .packed-switch 0x0
        :pswitch_76e
        :pswitch_76c
        :pswitch_76a
        :pswitch_72b
        :pswitch_767
        :pswitch_764
        :pswitch_761
        :pswitch_75e
        :pswitch_75b
        :pswitch_758
        :pswitch_755
        :pswitch_752
        :pswitch_74f
        :pswitch_74c
        :pswitch_749
        :pswitch_745
        :pswitch_742
        :pswitch_73f
        :pswitch_73c
        :pswitch_739
        :pswitch_736
        :pswitch_733
        :pswitch_730
        :pswitch_72d
    .end packed-switch
.end method

.method public static declared-synchronized d(Ljava/lang/String;ZZ)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZ)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    const-string v0, "MediaCodecList API didn\'t list secure decoder for: "

    const-class v1, Lx5/i;

    monitor-enter v1

    :try_start_5
    new-instance v2, Lx5/i$a;

    invoke-direct {v2, p0, p1, p2}, Lx5/i$a;-><init>(Ljava/lang/String;ZZ)V

    sget-object v3, Lx5/i;->b:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_22

    if-eqz v4, :cond_16

    monitor-exit v1

    return-object v4

    :cond_16
    :try_start_16
    sget v4, Ld7/j0;->a:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_24

    new-instance v6, Lx5/i$e;

    invoke-direct {v6, p1, p2}, Lx5/i$e;-><init>(ZZ)V

    goto :goto_29

    :catchall_22
    move-exception p0

    goto :goto_78

    :cond_24
    new-instance v6, Lx5/i$d;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    :goto_29
    invoke-static {v2, v6}, Lx5/i;->e(Lx5/i$a;Lx5/i$c;)Ljava/util/ArrayList;

    move-result-object p2

    if-eqz p1, :cond_6c

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6c

    if-gt v5, v4, :cond_6c

    const/16 p1, 0x17

    if-gt v4, p1, :cond_6c

    new-instance p1, Lx5/i$d;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, p1}, Lx5/i;->e(Lx5/i$a;Lx5/i$c;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6c

    const-string p1, "MediaCodecUtil"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". Assuming: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx5/e;

    iget-object v0, v0, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6c
    invoke-static {p0, p2}, Lx5/i;->a(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v3, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_76
    .catchall {:try_start_16 .. :try_end_76} :catchall_22

    monitor-exit v1

    return-object p0

    :goto_78
    :try_start_78
    monitor-exit v1
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_22

    throw p0
.end method

.method public static e(Lx5/i$a;Lx5/i$c;)Ljava/util/ArrayList;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx5/i$a;",
            "Lx5/i$c;",
            ")",
            "Ljava/util/ArrayList<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-boolean v3, v1, Lx5/i$a;->b:Z

    const-string v4, "secure-playback"

    const-string v5, "tunneled-playback"

    :try_start_a
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, v1, Lx5/i$a;->a:Ljava/lang/String;

    invoke-interface {v2}, Lx5/i$c;->b()I

    move-result v8

    invoke-interface {v2}, Lx5/i$c;->c()Z

    move-result v9

    const/4 v11, 0x0

    :goto_1a
    if-ge v11, v8, :cond_124

    invoke-interface {v2, v11}, Lx5/i$c;->a(I)Landroid/media/MediaCodecInfo;

    move-result-object v0

    sget v12, Ld7/j0;->a:I

    const/16 v13, 0x1d

    if-lt v12, v13, :cond_2e

    invoke-virtual {v0}, Landroid/media/MediaCodecInfo;->isAlias()Z

    move-result v14

    if-eqz v14, :cond_2e

    goto/16 :goto_fe

    :cond_2e
    invoke-virtual {v0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14, v9, v7}, Lx5/i;->f(Landroid/media/MediaCodecInfo;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_3a

    goto/16 :goto_fe

    :cond_3a
    invoke-static {v0, v14, v7}, Lx5/i;->b(Landroid/media/MediaCodecInfo;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_3e} :catch_125

    if-nez v15, :cond_42

    goto/16 :goto_fe

    :cond_42
    :try_start_42
    invoke-virtual {v0, v15}, Landroid/media/MediaCodecInfo;->getCapabilitiesForType(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;

    move-result-object v10

    invoke-interface {v2, v5, v15, v10}, Lx5/i$c;->d(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    move-result v16

    invoke-interface {v2, v5, v10}, Lx5/i$c;->e(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    move-result v17

    iget-boolean v13, v1, Lx5/i$a;->c:Z

    if-nez v13, :cond_54

    if-nez v17, :cond_fe

    :cond_54
    if-eqz v13, :cond_5a

    if-nez v16, :cond_5a

    goto/16 :goto_fe

    :cond_5a
    invoke-interface {v2, v4, v15, v10}, Lx5/i$c;->d(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    move-result v13

    invoke-interface {v2, v4, v10}, Lx5/i$c;->e(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z

    move-result v16

    if-nez v3, :cond_66

    if-nez v16, :cond_fe

    :cond_66
    if-eqz v3, :cond_6c

    if-nez v13, :cond_6c

    goto/16 :goto_fe

    :cond_6c
    move-object/from16 v16, v0

    const/16 v0, 0x1d

    if-lt v12, v0, :cond_76

    invoke-virtual/range {v16 .. v16}, Landroid/media/MediaCodecInfo;->isHardwareAccelerated()Z

    goto :goto_79

    :cond_76
    invoke-static/range {v16 .. v16}, Lx5/i;->g(Landroid/media/MediaCodecInfo;)Z

    :goto_79
    invoke-static/range {v16 .. v16}, Lx5/i;->g(Landroid/media/MediaCodecInfo;)Z

    if-lt v12, v0, :cond_82

    invoke-virtual/range {v16 .. v16}, Landroid/media/MediaCodecInfo;->isVendor()Z

    goto :goto_a0

    :cond_82
    invoke-virtual/range {v16 .. v16}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v12, "omx.google."

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_a0

    const-string v12, "c2.android."

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_a0

    const-string v12, "c2.google."

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_a0} :catch_d5

    :cond_a0
    :goto_a0
    if-eqz v9, :cond_a7

    if-eq v3, v13, :cond_a5

    goto :goto_a7

    :cond_a5
    :goto_a5
    const/4 v12, 0x0

    goto :goto_ac

    :cond_a7
    :goto_a7
    if-nez v9, :cond_b6

    if-nez v3, :cond_b6

    goto :goto_a5

    :goto_ac
    :try_start_ac
    invoke-static {v14, v7, v15, v10, v12}, Lx5/e;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;Z)Lx5/e;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fe

    :catch_b4
    move-exception v0

    goto :goto_d7

    :cond_b6
    const/4 v12, 0x0

    if-nez v9, :cond_fe

    if-eqz v13, :cond_fe

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".secure"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x1

    invoke-static {v0, v7, v15, v10, v13}, Lx5/e;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;Z)Lx5/e;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_d4} :catch_b4

    goto :goto_124

    :catch_d5
    move-exception v0

    const/4 v12, 0x0

    :goto_d7
    :try_start_d7
    sget v10, Ld7/j0;->a:I
    :try_end_d9
    .catch Ljava/lang/Exception; {:try_start_d7 .. :try_end_d9} :catch_125

    const/16 v13, 0x17

    const-string v12, "MediaCodecUtil"

    if-gt v10, v13, :cond_102

    :try_start_df
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_102

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Skipping codec "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " (failed to query capabilities)"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_fe
    :goto_fe
    add-int/lit8 v11, v11, 0x1

    goto/16 :goto_1a

    :cond_102
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to query codec "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v12, v1}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
    :try_end_124
    .catch Ljava/lang/Exception; {:try_start_df .. :try_end_124} :catch_125

    :cond_124
    :goto_124
    return-object v6

    :catch_125
    move-exception v0

    new-instance v1, Lx5/i$b;

    const-string v2, "Failed to query underlying media codecs"

    invoke-direct {v1, v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static f(Landroid/media/MediaCodecInfo;Ljava/lang/String;ZLjava/lang/String;)Z
    .registers 7

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->isEncoder()Z

    move-result p0

    if-nez p0, :cond_1d8

    if-nez p2, :cond_12

    const-string p0, ".secure"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    goto/16 :goto_1d8

    :cond_12
    sget p0, Ld7/j0;->a:I

    const/16 p2, 0x15

    if-ge p0, p2, :cond_4a

    const-string p2, "CIPAACDecoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d8

    const-string p2, "CIPMP3Decoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d8

    const-string p2, "CIPVorbisDecoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d8

    const-string p2, "CIPAMRNBDecoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d8

    const-string p2, "AACDecoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1d8

    const-string p2, "MP3Decoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4a

    goto/16 :goto_1d8

    :cond_4a
    const/16 p2, 0x12

    if-ge p0, p2, :cond_74

    const-string p2, "OMX.MTK.AUDIO.DECODER.AAC"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_74

    sget-object p2, Ld7/j0;->b:Ljava/lang/String;

    const-string v0, "a70"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d8

    const-string v0, "Xiaomi"

    sget-object v1, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    const-string v0, "HM"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_74

    goto/16 :goto_1d8

    :cond_74
    const/16 p2, 0x10

    if-ne p0, p2, :cond_e4

    const-string v0, "OMX.qcom.audio.decoder.mp3"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    sget-object v0, Ld7/j0;->b:Ljava/lang/String;

    const-string v1, "dlxu"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "protou"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "ville"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "villeplus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "villec2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "gee"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "C6602"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "C6603"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "C6606"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "C6616"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "L36h"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "SO-02E"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    goto/16 :goto_1d8

    :cond_e4
    if-ne p0, p2, :cond_112

    const-string p2, "OMX.qcom.audio.decoder.aac"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_112

    sget-object p2, Ld7/j0;->b:Ljava/lang/String;

    const-string v0, "C1504"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d8

    const-string v0, "C1505"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d8

    const-string v0, "C1604"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d8

    const-string v0, "C1605"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_112

    goto/16 :goto_1d8

    :cond_112
    const/16 p2, 0x18

    const-string v0, "samsung"

    if-ge p0, p2, :cond_173

    const-string p2, "OMX.SEC.aac.dec"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_128

    const-string p2, "OMX.Exynos.AAC.Decoder"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_173

    :cond_128
    sget-object p2, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_173

    sget-object p2, Ld7/j0;->b:Ljava/lang/String;

    const-string v1, "zeroflte"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "zerolte"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "zenlte"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "SC-05G"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "marinelteatt"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "404SC"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "SC-04G"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d8

    const-string v1, "SCV31"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_173

    goto :goto_1d8

    :cond_173
    const-string p2, "jflte"

    const/16 v1, 0x13

    if-gt p0, v1, :cond_1b2

    const-string v2, "OMX.SEC.vp8.dec"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b2

    sget-object v2, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b2

    sget-object v0, Ld7/j0;->b:Ljava/lang/String;

    const-string v2, "d2"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d8

    const-string v2, "serrano"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d8

    invoke-virtual {v0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d8

    const-string v2, "santos"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d8

    const-string v2, "t0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b2

    goto :goto_1d8

    :cond_1b2
    if-gt p0, v1, :cond_1c5

    sget-object p0, Ld7/j0;->b:Ljava/lang/String;

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1c5

    const-string p0, "OMX.qcom.video.decoder.vp8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c5

    goto :goto_1d8

    :cond_1c5
    const-string p0, "audio/eac3-joc"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d6

    const-string p0, "OMX.MTK.AUDIO.DECODER.DSPAC3"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d6

    goto :goto_1d8

    :cond_1d6
    const/4 p0, 0x1

    return p0

    :cond_1d8
    :goto_1d8
    const/4 p0, 0x0

    return p0
.end method

.method public static g(Landroid/media/MediaCodecInfo;)Z
    .registers 3

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_b

    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->isSoftwareOnly()Z

    move-result p0

    return p0

    :cond_b
    invoke-virtual {p0}, Landroid/media/MediaCodecInfo;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "arc."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_65

    :cond_1c
    const-string v0, "omx.google."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "omx.ffmpeg."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "omx.sec."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string v0, ".sw."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_67

    :cond_3c
    const-string v0, "omx.qcom.video.decoder.hevcswvdec"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "c2.android."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "c2.google."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "omx."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_65

    const-string v0, "c2."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_65

    goto :goto_67

    :cond_65
    :goto_65
    const/4 p0, 0x0

    return p0

    :cond_67
    :goto_67
    const/4 p0, 0x1

    return p0
.end method

.method public static h()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    sget v0, Lx5/i;->c:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_78

    const-string v0, "video/avc"

    const/4 v2, 0x0

    invoke-static {v0, v2, v2}, Lx5/i;->d(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_14

    const/4 v0, 0x0

    goto :goto_1a

    :cond_14
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx5/e;

    :goto_1a
    if-eqz v0, :cond_76

    iget-object v0, v0, Lx5/e;->d:Landroid/media/MediaCodecInfo$CodecCapabilities;

    if-eqz v0, :cond_24

    iget-object v0, v0, Landroid/media/MediaCodecInfo$CodecCapabilities;->profileLevels:[Landroid/media/MediaCodecInfo$CodecProfileLevel;

    if-nez v0, :cond_26

    :cond_24
    new-array v0, v2, [Landroid/media/MediaCodecInfo$CodecProfileLevel;

    :cond_26
    array-length v3, v0

    const/4 v4, 0x0

    :goto_28
    if-ge v2, v3, :cond_65

    aget-object v5, v0, v2

    iget v5, v5, Landroid/media/MediaCodecInfo$CodecProfileLevel;->level:I

    const/4 v6, 0x1

    if-eq v5, v6, :cond_5c

    const/4 v6, 0x2

    if-eq v5, v6, :cond_5c

    sparse-switch v5, :sswitch_data_7c

    const/4 v5, -0x1

    goto :goto_5e

    :sswitch_39
    const/high16 v5, 0x2200000

    goto :goto_5e

    :sswitch_3c
    const/high16 v5, 0x900000

    goto :goto_5e

    :sswitch_3f
    const v5, 0x564000

    goto :goto_5e

    :sswitch_43
    const/high16 v5, 0x220000

    goto :goto_5e

    :sswitch_46
    const/high16 v5, 0x200000

    goto :goto_5e

    :sswitch_49
    const/high16 v5, 0x140000

    goto :goto_5e

    :sswitch_4c
    const v5, 0xe1000

    goto :goto_5e

    :sswitch_50
    const v5, 0x65400

    goto :goto_5e

    :sswitch_54
    const v5, 0x31800

    goto :goto_5e

    :sswitch_58
    const v5, 0x18c00

    goto :goto_5e

    :cond_5c
    const/16 v5, 0x6300

    :goto_5e
    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_65
    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_6f

    const v0, 0x54600

    goto :goto_72

    :cond_6f
    const v0, 0x2a300

    :goto_72
    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_76
    sput v2, Lx5/i;->c:I

    :cond_78
    sget v0, Lx5/i;->c:I

    return v0

    nop

    :sswitch_data_7c
    .sparse-switch
        0x8 -> :sswitch_58
        0x10 -> :sswitch_58
        0x20 -> :sswitch_58
        0x40 -> :sswitch_54
        0x80 -> :sswitch_50
        0x100 -> :sswitch_50
        0x200 -> :sswitch_4c
        0x400 -> :sswitch_49
        0x800 -> :sswitch_46
        0x1000 -> :sswitch_46
        0x2000 -> :sswitch_43
        0x4000 -> :sswitch_3f
        0x8000 -> :sswitch_3c
        0x10000 -> :sswitch_3c
        0x20000 -> :sswitch_39
        0x40000 -> :sswitch_39
        0x80000 -> :sswitch_39
    .end sparse-switch
.end method

###### Class x5.i.a (x5.i$a)
.class public final Lx5/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx5/i$a;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lx5/i$a;->b:Z

    iput-boolean p3, p0, Lx5/i$a;->c:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_26

    :cond_3
    if-eqz p1, :cond_28

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lx5/i$a;

    if-eq v0, v1, :cond_e

    goto :goto_28

    :cond_e
    check-cast p1, Lx5/i$a;

    iget-object v0, p0, Lx5/i$a;->a:Ljava/lang/String;

    iget-object v1, p1, Lx5/i$a;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-boolean v0, p0, Lx5/i$a;->b:Z

    iget-boolean v1, p1, Lx5/i$a;->b:Z

    if-ne v0, v1, :cond_28

    iget-boolean v0, p0, Lx5/i$a;->c:Z

    iget-boolean p1, p1, Lx5/i$a;->c:Z

    if-ne v0, p1, :cond_28

    :goto_26
    const/4 p1, 0x1

    return p1

    :cond_28
    :goto_28
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lx5/i$a;->a:Ljava/lang/String;

    const/16 v1, 0x1f

    invoke-static {v1, v1, v0}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-boolean v2, p0, Lx5/i$a;->b:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v2, :cond_13

    const/16 v2, 0x4cf

    goto :goto_15

    :cond_13
    const/16 v2, 0x4d5

    :goto_15
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lx5/i$a;->c:Z

    if-eqz v1, :cond_1e

    const/16 v3, 0x4cf

    :cond_1e
    add-int/2addr v0, v3

    return v0
.end method

###### Class x5.i.b (x5.i$b)
.class public final Lx5/i$b;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

###### Class x5.i.c (x5.i$c)
.class public interface abstract Lx5/i$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(I)Landroid/media/MediaCodecInfo;
.end method

.method public abstract b()I
.end method

.method public abstract c()Z
.end method

.method public abstract d(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
.end method

.method public abstract e(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
.end method

###### Class x5.i.d (x5.i$d)
.class public final Lx5/i$d;
.super Ljava/lang/Object;

# interfaces
.implements Lx5/i$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# virtual methods
.method public final a(I)Landroid/media/MediaCodecInfo;
    .registers 2

    invoke-static {p1}, Landroid/media/MediaCodecList;->getCodecInfoAt(I)Landroid/media/MediaCodecInfo;

    move-result-object p1

    return-object p1
.end method

.method public final b()I
    .registers 2

    invoke-static {}, Landroid/media/MediaCodecList;->getCodecCount()I

    move-result v0

    return v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
    .registers 4

    const-string p3, "secure-playback"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const-string p1, "video/avc"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final e(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

###### Class x5.i.e (x5.i$e)
.class public final Lx5/i$e;
.super Ljava/lang/Object;

# interfaces
.implements Lx5/i$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:I

.field public b:[Landroid/media/MediaCodecInfo;


# direct methods
.method public constructor <init>(ZZ)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_a

    if-eqz p2, :cond_8

    goto :goto_a

    :cond_8
    const/4 p1, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 p1, 0x1

    :goto_b
    iput p1, p0, Lx5/i$e;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)Landroid/media/MediaCodecInfo;
    .registers 4

    iget-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    if-nez v0, :cond_11

    new-instance v0, Landroid/media/MediaCodecList;

    iget v1, p0, Lx5/i$e;->a:I

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    iput-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    :cond_11
    iget-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final b()I
    .registers 3

    iget-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    if-nez v0, :cond_11

    new-instance v0, Landroid/media/MediaCodecList;

    iget v1, p0, Lx5/i$e;->a:I

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    invoke-virtual {v0}, Landroid/media/MediaCodecList;->getCodecInfos()[Landroid/media/MediaCodecInfo;

    move-result-object v0

    iput-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    :cond_11
    iget-object v0, p0, Lx5/i$e;->b:[Landroid/media/MediaCodecInfo;

    array-length v0, v0

    return v0
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
    .registers 4

    invoke-virtual {p3, p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureSupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final e(Ljava/lang/String;Landroid/media/MediaCodecInfo$CodecCapabilities;)Z
    .registers 3

    invoke-virtual {p2, p1}, Landroid/media/MediaCodecInfo$CodecCapabilities;->isFeatureRequired(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

###### Class x5.i.f (x5.i$f)
.class public interface abstract Lx5/i$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method
