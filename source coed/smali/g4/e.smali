###### Class g4.e (g4.e)
.class public final Lg4/e;
.super Lorg/xml/sax/helpers/DefaultHandler;

# interfaces
.implements La5/s$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/xml/sax/helpers/DefaultHandler;",
        "La5/s$a<",
        "Lg4/d;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(\\d+)(?:/(\\d+))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lg4/e;->b:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    :try_start_3
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lg4/e;->a:Lorg/xmlpull/v1/XmlPullParserFactory;
    :try_end_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static b(Lorg/xmlpull/v1/XmlPullParser;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const-string v1, "schemeIdUri"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a

    move-object v1, v0

    :cond_a
    const-string v2, "urn:mpeg:dash:23003:3:audio_channel_configuration:2011"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_20

    const-string v1, "value"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1c

    goto :goto_20

    :cond_1c
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    :cond_20
    :goto_20
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v0, "AudioChannelConfiguration"

    invoke-static {p0, v0}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    return v2
.end method

.method public static c(Lorg/xmlpull/v1/XmlPullParser;)Lg4/b;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "schemeIdUri"

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    move-object v4, v1

    move-object v5, v4

    const/4 v3, 0x0

    :cond_b
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v6, "cenc:pssh"

    invoke-static {p0, v6}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3a

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    const/4 v7, 0x4

    if-ne v6, v7, :cond_3a

    new-instance v5, Lh4/a$b;

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    const-string v4, "video/mp4"

    invoke-direct {v5, v4, v3}, Lh4/a$b;-><init>(Ljava/lang/String;[B)V

    invoke-static {v3}, Lcd/f;->p([B)Landroid/util/Pair;

    move-result-object v3

    if-nez v3, :cond_34

    move-object v4, v1

    goto :goto_39

    :cond_34
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/util/UUID;

    move-object v4, v3

    :goto_39
    const/4 v3, 0x1

    :cond_3a
    const-string v6, "ContentProtection"

    invoke-static {p0, v6}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    if-eqz v3, :cond_4e

    if-nez v4, :cond_4e

    const-string p0, "MPDParser"

    const-string v0, "Skipped unsupported ContentProtection element"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_4e
    new-instance p0, Lg4/b;

    invoke-direct {p0, v0, v4, v5}, Lg4/b;-><init>(Ljava/lang/String;Ljava/util/UUID;Lh4/a$b;)V

    return-object p0
.end method

.method public static d(Lorg/xmlpull/v1/XmlPullParser;)I
    .registers 3

    const/4 v0, 0x0

    const-string v1, "contentType"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_2c

    :cond_e
    const-string v0, "audio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const-string v0, "video"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 p0, 0x0

    return p0

    :cond_22
    const-string v0, "text"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 p0, 0x2

    return p0

    :cond_2c
    :goto_2c
    const/4 p0, -0x1

    return p0
.end method

.method public static e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J
    .registers 14

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    return-wide p2

    :cond_8
    sget-object p1, Lb5/r;->f:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    const-wide v0, 0x408f400000000000L    # 1000.0

    const-wide v2, 0x40ac200000000000L    # 3600.0

    if-eqz p2, :cond_a0

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 p2, 0x3

    invoke-virtual {p1, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    const-wide/16 v4, 0x0

    if-eqz p2, :cond_3c

    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p2

    const-wide v6, 0x417e1852c0000000L    # 3.1556908E7

    mul-double p2, p2, v6

    goto :goto_3d

    :cond_3c
    move-wide p2, v4

    :goto_3d
    const/4 v6, 0x5

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_50

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-wide v8, 0x4144103580000000L    # 2629739.0

    mul-double v6, v6, v8

    goto :goto_51

    :cond_50
    move-wide v6, v4

    :goto_51
    add-double/2addr p2, v6

    const/4 v6, 0x7

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_65

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    const-wide v8, 0x40f5180000000000L    # 86400.0

    mul-double v6, v6, v8

    goto :goto_66

    :cond_65
    move-wide v6, v4

    :goto_66
    add-double/2addr p2, v6

    const/16 v6, 0xa

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_76

    invoke-static {v6}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    mul-double v6, v6, v2

    goto :goto_77

    :cond_76
    move-wide v6, v4

    :goto_77
    add-double/2addr p2, v6

    const/16 v2, 0xc

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_89

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-wide/high16 v6, 0x404e000000000000L    # 60.0

    mul-double v2, v2, v6

    goto :goto_8a

    :cond_89
    move-wide v2, v4

    :goto_8a
    add-double/2addr p2, v2

    const/16 v2, 0xe

    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_97

    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    :cond_97
    add-double/2addr p2, v4

    mul-double p2, p2, v0

    double-to-long p1, p2

    if-nez p0, :cond_9f

    neg-long p0, p1

    return-wide p0

    :cond_9f
    return-wide p1

    :cond_a0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    mul-double p0, p0, v2

    mul-double p0, p0, v0

    double-to-long p0, p0

    return-wide p0
.end method

.method public static f(Lorg/xmlpull/v1/XmlPullParser;F)F
    .registers 4

    const/4 v0, 0x0

    const-string v1, "frameRate"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_33

    sget-object v0, Lg4/e;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_33

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    int-to-float p1, p1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p1, p0

    return p1

    :cond_31
    int-to-float p0, p1

    return p0

    :cond_33
    return p1
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lg4/d;
    .registers 83
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Ljava/text/ParseException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "availabilityStartTime"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, -0x1

    if-nez v2, :cond_f

    move-wide v8, v3

    goto :goto_14

    :cond_f
    invoke-static {v2}, Lb5/r;->l(Ljava/lang/String;)J

    move-result-wide v5

    move-wide v8, v5

    :goto_14
    const-string v2, "mediaPresentationDuration"

    invoke-static {v0, v2, v3, v4}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v5

    const-string v2, "minBufferTime"

    invoke-static {v0, v2, v3, v4}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    const-string v2, "type"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2f

    const-string v10, "dynamic"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move v12, v2

    goto :goto_30

    :cond_2f
    const/4 v12, 0x0

    :goto_30
    if-eqz v12, :cond_3a

    const-string v2, "minimumUpdatePeriod"

    invoke-static {v0, v2, v3, v4}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v10

    move-wide v13, v10

    goto :goto_3b

    :cond_3a
    move-wide v13, v3

    :goto_3b
    if-eqz v12, :cond_45

    const-string v2, "timeShiftBufferDepth"

    invoke-static {v0, v2, v3, v4}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v10

    move-wide v15, v10

    goto :goto_46

    :cond_45
    move-wide v15, v3

    :goto_46
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v12, :cond_4f

    move-wide v10, v3

    goto :goto_51

    :cond_4f
    const-wide/16 v10, 0x0

    :goto_51
    move-object/from16 v20, v1

    move-object/from16 v21, v20

    move-wide/from16 v17, v8

    move-wide v7, v10

    const/4 v11, 0x0

    const/16 v19, 0x0

    move-object/from16 v10, p1

    :goto_5d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v9, "BaseURL"

    invoke-static {v0, v9}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v22

    const/16 v23, 0x1

    if-eqz v22, :cond_97

    if-nez v11, :cond_85

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v4, v2

    move-wide/from16 v26, v5

    move-object v10, v9

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    const/4 v11, 0x1

    move-object v5, v1

    goto/16 :goto_5b7

    :cond_85
    move-object v4, v2

    move-wide/from16 v26, v5

    move-wide/from16 v28, v7

    move-object/from16 v36, v10

    move/from16 v37, v11

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    move-object v5, v1

    goto/16 :goto_5b4

    :cond_97
    const-string v3, "UTCTiming"

    invoke-static {v0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_bf

    const-string v3, "schemeIdUri"

    invoke-interface {v0, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "value"

    invoke-interface {v0, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lg4/k;

    const/4 v1, 0x0

    invoke-direct {v9, v3, v4, v1}, Lg4/k;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v4, v2

    move-wide/from16 v26, v5

    move-object/from16 v20, v9

    :goto_b6
    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    const/4 v5, 0x0

    goto/16 :goto_5b7

    :cond_bf
    const-string v1, "Location"

    invoke-static {v0, v1}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_cf

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v21

    move-object v4, v2

    move-wide/from16 v26, v5

    goto :goto_b6

    :cond_cf
    const-string v1, "Period"

    invoke-static {v0, v1}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5a4

    if-nez v19, :cond_5a4

    const-string v3, "id"

    const/4 v4, 0x0

    invoke-interface {v0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v4, "start"

    move-wide/from16 v26, v5

    invoke-static {v0, v4, v7, v8}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v4

    const-string v6, "duration"

    move-wide/from16 v28, v7

    const-wide/16 v7, -0x1

    invoke-static {v0, v6, v7, v8}, Lg4/e;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v30

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v7, v10

    const/4 v8, 0x0

    const/16 v32, 0x0

    :goto_fa
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v9}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v33

    if-eqz v33, :cond_13f

    if-nez v8, :cond_125

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v45, v2

    move-object/from16 v72, v3

    move-wide/from16 v47, v4

    move-object v3, v6

    move-object/from16 v36, v10

    move/from16 v37, v11

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    const/4 v5, 0x0

    const/4 v8, 0x1

    goto/16 :goto_52a

    :cond_125
    move-object/from16 v50, v1

    move-object/from16 v45, v2

    move-object/from16 v72, v3

    move-wide/from16 v47, v4

    move-object v3, v6

    move-object/from16 v33, v7

    move/from16 v35, v8

    move-object/from16 v36, v10

    move/from16 v37, v11

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    :goto_13c
    const/4 v5, 0x0

    goto/16 :goto_50c

    :cond_13f
    move-object/from16 v33, v7

    const-string v7, "AdaptationSet"

    invoke-static {v0, v7}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v34

    move/from16 v35, v8

    const-string v8, "SegmentBase"

    move-object/from16 v36, v10

    const-string v10, "SegmentList"

    move/from16 v37, v11

    const-string v11, "SegmentTemplate"

    if-eqz v34, :cond_4ef

    move/from16 v34, v12

    const/4 v12, 0x0

    invoke-interface {v0, v12, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_15f

    goto :goto_162

    :cond_15f
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    :goto_162
    invoke-static {v0}, Lg4/e;->d(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v38

    move-wide/from16 v39, v13

    const-string v13, "mimeType"

    invoke-interface {v0, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v41, v14

    const-string v14, "codecs"

    invoke-interface {v0, v12, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v42

    move-wide/from16 v43, v15

    const-string v15, "width"

    invoke-interface {v0, v12, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-nez v16, :cond_183

    const/16 v16, -0x1

    goto :goto_187

    :cond_183
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v16

    :goto_187
    const-string v12, "height"

    move-object/from16 v45, v2

    const/4 v2, 0x0

    invoke-interface {v0, v2, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_195

    const/16 v46, -0x1

    goto :goto_19b

    :cond_195
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v46, v22

    :goto_19b
    const/high16 v2, -0x40800000    # -1.0f

    invoke-static {v0, v2}, Lg4/e;->f(Lorg/xmlpull/v1/XmlPullParser;F)F

    move-result v2

    move-wide/from16 v47, v4

    const-string v4, "audioSamplingRate"

    const/4 v5, 0x0

    invoke-interface {v0, v5, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    if-nez v22, :cond_1b1

    const/16 v49, -0x1

    :goto_1ae
    move-object/from16 v50, v1

    goto :goto_1b8

    :cond_1b1
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v22

    move/from16 v49, v22

    goto :goto_1ae

    :goto_1b8
    const-string v1, "lang"

    invoke-interface {v0, v5, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v51

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v65, v5

    move-object/from16 v63, v7

    move-object/from16 v67, v32

    move-object/from16 v5, v33

    move-object/from16 v7, v51

    const/16 v64, 0x0

    const/16 v66, -0x1

    const/16 v68, 0x0

    move-object/from16 v51, v6

    move/from16 v6, v38

    const/16 v38, 0x0

    :goto_1d9
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v9}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v52

    if-eqz v52, :cond_21e

    if-nez v64, :cond_209

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-object/from16 v69, v11

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v11}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v71, v1

    move/from16 v73, v2

    move-object/from16 v72, v3

    move-object/from16 v74, v4

    move-object/from16 v61, v7

    move-object/from16 v52, v12

    move-object v7, v13

    move-object/from16 v1, v63

    move-object/from16 v13, v65

    move-object/from16 v2, v69

    const/4 v12, -0x1

    const/16 v64, 0x1

    goto/16 :goto_4c3

    :cond_209
    move-object/from16 v71, v1

    move/from16 v73, v2

    move-object/from16 v72, v3

    move-object/from16 v74, v4

    move-object/from16 v70, v5

    move-object/from16 v61, v7

    move-object v2, v11

    move-object/from16 v52, v12

    move-object v7, v13

    move-object/from16 v13, v65

    :goto_21b
    const/4 v12, -0x1

    goto/16 :goto_45d

    :cond_21e
    move-object/from16 v69, v11

    const-string v11, "ContentProtection"

    invoke-static {v0, v11}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v52

    if-eqz v52, :cond_253

    invoke-static {v0}, Lg4/e;->c(Lorg/xmlpull/v1/XmlPullParser;)Lg4/b;

    move-result-object v11

    if-eqz v11, :cond_23f

    if-nez v38, :cond_235

    new-instance v38, Ljava/util/ArrayList;

    invoke-direct/range {v38 .. v38}, Ljava/util/ArrayList;-><init>()V

    :cond_235
    move-object/from16 v70, v5

    move-object/from16 v5, v38

    invoke-static {v5, v11}, Lg4/e$a;->a(Ljava/util/ArrayList;Lg4/b;)V

    move-object/from16 v38, v5

    goto :goto_241

    :cond_23f
    move-object/from16 v70, v5

    :goto_241
    move-object/from16 v71, v1

    move/from16 v73, v2

    move-object/from16 v72, v3

    move-object/from16 v74, v4

    move-object/from16 v61, v7

    move-object/from16 v52, v12

    move-object v7, v13

    move-object/from16 v13, v65

    move-object/from16 v2, v69

    goto :goto_21b

    :cond_253
    move-object/from16 v70, v5

    const-string v5, "ContentComponent"

    invoke-static {v0, v5}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_29c

    const/4 v5, 0x0

    invoke-interface {v0, v5, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v7, :cond_266

    move-object v7, v11

    goto :goto_270

    :cond_266
    if-nez v11, :cond_269

    goto :goto_270

    :cond_269
    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, La1/h;->f(Z)V

    :goto_270
    invoke-static {v0}, Lg4/e;->d(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v5

    const/4 v11, -0x1

    if-ne v6, v11, :cond_279

    move v6, v5

    goto :goto_284

    :cond_279
    if-ne v5, v11, :cond_27c

    goto :goto_284

    :cond_27c
    if-ne v6, v5, :cond_280

    const/4 v5, 0x1

    goto :goto_281

    :cond_280
    const/4 v5, 0x0

    :goto_281
    invoke-static {v5}, La1/h;->f(Z)V

    :goto_284
    move-object/from16 v71, v1

    move/from16 v73, v2

    move-object/from16 v72, v3

    move-object/from16 v74, v4

    move-object/from16 v61, v7

    move-object/from16 v52, v12

    move-object v7, v13

    move-object/from16 v1, v63

    move-object/from16 v13, v65

    move-object/from16 v2, v69

    move-object/from16 v5, v70

    const/4 v12, -0x1

    goto/16 :goto_4c3

    :cond_29c
    const-string v5, "Representation"

    invoke-static {v0, v5}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v52

    move-object/from16 v71, v1

    const-string v1, "AudioChannelConfiguration"

    if-eqz v52, :cond_477

    move-object/from16 v61, v7

    const/4 v7, 0x0

    invoke-interface {v0, v7, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v53

    move-object/from16 v72, v3

    const-string v3, "bandwidth"

    invoke-interface {v0, v7, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2bc

    const/16 v60, -0x1

    goto :goto_2c2

    :cond_2bc
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move/from16 v60, v3

    :goto_2c2
    invoke-interface {v0, v7, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2cb

    move-object/from16 v54, v41

    goto :goto_2cd

    :cond_2cb
    move-object/from16 v54, v3

    :goto_2cd
    invoke-interface {v0, v7, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2d6

    move-object/from16 v62, v42

    goto :goto_2d8

    :cond_2d6
    move-object/from16 v62, v3

    :goto_2d8
    invoke-interface {v0, v7, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2e1

    move/from16 v55, v16

    goto :goto_2e7

    :cond_2e1
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move/from16 v55, v3

    :goto_2e7
    invoke-interface {v0, v7, v12}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2f0

    move/from16 v56, v46

    goto :goto_2f6

    :cond_2f0
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move/from16 v56, v3

    :goto_2f6
    invoke-static {v0, v2}, Lg4/e;->f(Lorg/xmlpull/v1/XmlPullParser;F)F

    move-result v57

    invoke-interface {v0, v7, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_303

    move/from16 v59, v49

    goto :goto_309

    :cond_303
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move/from16 v59, v3

    :goto_309
    move/from16 v58, v66

    move-object/from16 v52, v67

    move-object/from16 v7, v70

    const/4 v3, 0x0

    :goto_310
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v9}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v73

    if-eqz v73, :cond_33c

    if-nez v3, :cond_333

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move/from16 v73, v2

    move-object/from16 v74, v4

    move-object/from16 v80, v7

    move-object/from16 v4, v52

    move-object/from16 v2, v69

    const/4 v3, 0x1

    goto/16 :goto_3ad

    :cond_333
    move/from16 v73, v2

    move-object/from16 v74, v4

    move-object/from16 v2, v69

    move/from16 v69, v3

    goto :goto_387

    :cond_33c
    invoke-static {v0, v1}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v73

    if-eqz v73, :cond_351

    invoke-static {v0}, Lg4/e;->b(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v58

    move/from16 v73, v2

    :goto_348
    move-object/from16 v74, v4

    move-object/from16 v80, v7

    move-object/from16 v4, v52

    move-object/from16 v2, v69

    goto :goto_3ad

    :cond_351
    invoke-static {v0, v8}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v73

    if-eqz v73, :cond_362

    move/from16 v73, v2

    move-object/from16 v2, v52

    check-cast v2, Lg4/i$e;

    invoke-static {v0, v2}, Lg4/e;->i(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$e;)Lg4/i$e;

    move-result-object v52

    goto :goto_348

    :cond_362
    move/from16 v73, v2

    invoke-static {v0, v10}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_373

    move-object/from16 v2, v52

    check-cast v2, Lg4/i$b;

    invoke-static {v0, v2}, Lg4/e;->j(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$b;)Lg4/i$b;

    move-result-object v52

    goto :goto_348

    :cond_373
    move-object/from16 v2, v69

    invoke-static {v0, v2}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v69

    if-eqz v69, :cond_38e

    move/from16 v69, v3

    move-object/from16 v3, v52

    check-cast v3, Lg4/i$c;

    invoke-static {v0, v3}, Lg4/e;->k(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$c;)Lg4/i$c;

    move-result-object v52

    :cond_385
    move-object/from16 v74, v4

    :goto_387
    move-object/from16 v80, v7

    move-object/from16 v4, v52

    move/from16 v3, v69

    goto :goto_3ad

    :cond_38e
    move/from16 v69, v3

    invoke-static {v0, v11}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_385

    invoke-static {v0}, Lg4/e;->c(Lorg/xmlpull/v1/XmlPullParser;)Lg4/b;

    move-result-object v3

    if-eqz v3, :cond_385

    if-nez v38, :cond_3a3

    new-instance v38, Ljava/util/ArrayList;

    invoke-direct/range {v38 .. v38}, Ljava/util/ArrayList;-><init>()V

    :cond_3a3
    move-object/from16 v74, v4

    move-object/from16 v4, v38

    invoke-static {v4, v3}, Lg4/e$a;->a(Ljava/util/ArrayList;Lg4/b;)V

    move-object/from16 v38, v4

    goto :goto_387

    :goto_3ad
    invoke-static {v0, v5}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_46b

    new-instance v78, Le4/o;

    move-object/from16 v52, v78

    invoke-direct/range {v52 .. v62}, Le4/o;-><init>(Ljava/lang/String;Ljava/lang/String;IIFIIILjava/lang/String;Ljava/lang/String;)V

    if-eqz v4, :cond_3c1

    :goto_3bc
    move-object/from16 v52, v12

    move-object v7, v13

    const/4 v11, -0x1

    goto :goto_3c7

    :cond_3c1
    new-instance v4, Lg4/i$e;

    invoke-direct {v4}, Lg4/i$e;-><init>()V

    goto :goto_3bc

    :goto_3c7
    int-to-long v12, v11

    instance-of v1, v4, Lg4/i$e;

    if-eqz v1, :cond_3da

    new-instance v75, Lg4/h$b;

    move-object/from16 v79, v4

    check-cast v79, Lg4/i$e;

    move-wide/from16 v76, v12

    invoke-direct/range {v75 .. v80}, Lg4/h$b;-><init>(JLe4/o;Lg4/i$e;Ljava/lang/String;)V

    :goto_3d7
    move-object/from16 v1, v75

    goto :goto_3ea

    :cond_3da
    move-wide/from16 v76, v12

    instance-of v1, v4, Lg4/i$a;

    if-eqz v1, :cond_463

    new-instance v75, Lg4/h$a;

    move-object/from16 v79, v4

    check-cast v79, Lg4/i$a;

    invoke-direct/range {v75 .. v80}, Lg4/h$a;-><init>(JLe4/o;Lg4/i$a;Ljava/lang/String;)V

    goto :goto_3d7

    :goto_3ea
    if-nez v68, :cond_3ee

    const/16 v68, 0x1

    :cond_3ee
    iget-object v3, v1, Lg4/h;->a:Le4/o;

    iget-object v4, v3, Le4/o;->b:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3fb

    :cond_3f8
    const/4 v11, -0x1

    :cond_3f9
    :goto_3f9
    const/4 v12, -0x1

    goto :goto_448

    :cond_3fb
    invoke-static {v4}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v11, "video"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_409

    const/4 v11, 0x0

    goto :goto_3f9

    :cond_409
    invoke-static {v4}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v11, "audio"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_417

    const/4 v11, 0x1

    goto :goto_3f9

    :cond_417
    invoke-static {v4}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v11, "text"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v11, 0x2

    if-nez v5, :cond_3f9

    const-string v5, "application/ttml+xml"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_42d

    goto :goto_3f9

    :cond_42d
    const-string v5, "application/mp4"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f8

    iget-object v3, v3, Le4/o;->i:Ljava/lang/String;

    const-string v4, "stpp"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3f9

    const-string v4, "wvtt"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f8

    goto :goto_3f9

    :goto_448
    if-ne v6, v12, :cond_44e

    move v6, v11

    :goto_44b
    move-object/from16 v13, v65

    goto :goto_45a

    :cond_44e
    if-ne v11, v12, :cond_451

    goto :goto_44b

    :cond_451
    if-ne v6, v11, :cond_455

    const/4 v3, 0x1

    goto :goto_456

    :cond_455
    const/4 v3, 0x0

    :goto_456
    invoke-static {v3}, La1/h;->f(Z)V

    goto :goto_44b

    :goto_45a
    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_45d
    move-object/from16 v1, v63

    move-object/from16 v5, v70

    goto/16 :goto_4c3

    :cond_463
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "segmentBase must be of type SingleSegmentBase or MultiSegmentBase"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_46b
    move-object/from16 v69, v2

    move-object/from16 v52, v4

    move/from16 v2, v73

    move-object/from16 v4, v74

    move-object/from16 v7, v80

    goto/16 :goto_310

    :cond_477
    move/from16 v73, v2

    move-object/from16 v72, v3

    move-object/from16 v74, v4

    move-object/from16 v61, v7

    move-object/from16 v52, v12

    move-object v7, v13

    move-object/from16 v13, v65

    move-object/from16 v2, v69

    const/4 v12, -0x1

    invoke-static {v0, v1}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_492

    invoke-static {v0}, Lg4/e;->b(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v66

    goto :goto_45d

    :cond_492
    invoke-static {v0, v8}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4a1

    move-object/from16 v1, v67

    check-cast v1, Lg4/i$e;

    invoke-static {v0, v1}, Lg4/e;->i(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$e;)Lg4/i$e;

    move-result-object v67

    goto :goto_45d

    :cond_4a1
    invoke-static {v0, v10}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4b0

    move-object/from16 v1, v67

    check-cast v1, Lg4/i$b;

    invoke-static {v0, v1}, Lg4/e;->j(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$b;)Lg4/i$b;

    move-result-object v67

    goto :goto_45d

    :cond_4b0
    invoke-static {v0, v2}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4bf

    move-object/from16 v1, v67

    check-cast v1, Lg4/i$c;

    invoke-static {v0, v1}, Lg4/e;->k(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$c;)Lg4/i$c;

    move-result-object v67

    goto :goto_45d

    :cond_4bf
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    goto :goto_45d

    :goto_4c3
    invoke-static {v0, v1}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4db

    if-nez v38, :cond_4cd

    const/4 v4, 0x0

    goto :goto_4cf

    :cond_4cd
    move-object/from16 v4, v38

    :goto_4cf
    new-instance v1, Lg4/a;

    invoke-direct {v1, v6, v13, v4}, Lg4/a;-><init>(ILjava/util/ArrayList;Ljava/util/ArrayList;)V

    move-object/from16 v3, v51

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13c

    :cond_4db
    move-object/from16 v63, v1

    move-object v11, v2

    move-object/from16 v65, v13

    move-object/from16 v12, v52

    move-object/from16 v1, v71

    move-object/from16 v3, v72

    move/from16 v2, v73

    move-object/from16 v4, v74

    move-object v13, v7

    move-object/from16 v7, v61

    goto/16 :goto_1d9

    :cond_4ef
    move-object/from16 v50, v1

    move-object/from16 v45, v2

    move-object/from16 v72, v3

    move-wide/from16 v47, v4

    move-object v3, v6

    move-object v2, v11

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    invoke-static {v0, v8}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_513

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lg4/e;->i(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$e;)Lg4/i$e;

    move-result-object v1

    :goto_50a
    move-object/from16 v32, v1

    :cond_50c
    :goto_50c
    move-object/from16 v7, v33

    move/from16 v8, v35

    move-object/from16 v1, v50

    goto :goto_52a

    :cond_513
    const/4 v5, 0x0

    invoke-static {v0, v10}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_51f

    invoke-static {v0, v5}, Lg4/e;->j(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$b;)Lg4/i$b;

    move-result-object v1

    goto :goto_50a

    :cond_51f
    invoke-static {v0, v2}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50c

    invoke-static {v0, v5}, Lg4/e;->k(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$c;)Lg4/i$c;

    move-result-object v1

    goto :goto_50a

    :goto_52a
    invoke-static {v0, v1}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_591

    new-instance v1, Lg4/f;

    move-wide/from16 v10, v47

    invoke-direct {v1, v10, v11, v3}, Lg4/f;-><init>(JLjava/util/ArrayList;)V

    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lg4/f;

    iget-wide v3, v2, Lg4/f;->a:J

    const-wide/16 v24, -0x1

    cmp-long v6, v3, v24

    if-nez v6, :cond_571

    if-eqz v34, :cond_559

    move-wide/from16 v7, v28

    move-object/from16 v10, v36

    move/from16 v11, v37

    move-object/from16 v4, v45

    const/16 v19, 0x1

    goto/16 :goto_5b7

    :cond_559
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to determine start of period "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v45 .. v45}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_571
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v24, -0x1

    cmp-long v1, v3, v24

    if-nez v1, :cond_584

    const-wide/16 v7, -0x1

    :goto_581
    move-object/from16 v4, v45

    goto :goto_589

    :cond_584
    iget-wide v6, v2, Lg4/f;->a:J

    add-long/2addr v3, v6

    move-wide v7, v3

    goto :goto_581

    :goto_589
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_58c
    move-object/from16 v10, v36

    move/from16 v11, v37

    goto :goto_5b7

    :cond_591
    move-object v6, v3

    move/from16 v12, v34

    move-object/from16 v10, v36

    move/from16 v11, v37

    move-wide/from16 v13, v39

    move-wide/from16 v15, v43

    move-object/from16 v2, v45

    move-wide/from16 v4, v47

    move-object/from16 v3, v72

    goto/16 :goto_fa

    :cond_5a4
    move-object v4, v2

    move-wide/from16 v26, v5

    move-wide/from16 v28, v7

    move-object/from16 v36, v10

    move/from16 v37, v11

    move/from16 v34, v12

    move-wide/from16 v39, v13

    move-wide/from16 v43, v15

    const/4 v5, 0x0

    :goto_5b4
    move-wide/from16 v7, v28

    goto :goto_58c

    :goto_5b7
    const-string v1, "MPD"

    invoke-static {v0, v1}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5fa

    const-wide/16 v24, -0x1

    cmp-long v0, v26, v24

    if-nez v0, :cond_5d6

    cmp-long v0, v7, v24

    if-eqz v0, :cond_5cb

    move-wide v10, v7

    goto :goto_5d8

    :cond_5cb
    if-eqz v34, :cond_5ce

    goto :goto_5d6

    :cond_5ce
    new-instance v0, Lc4/b0;

    const-string v1, "Unable to determine duration of static manifest."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5d6
    :goto_5d6
    move-wide/from16 v10, v26

    :goto_5d8
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5f2

    new-instance v7, Lg4/d;

    move-object/from16 v19, v4

    move-wide/from16 v8, v17

    move-object/from16 v17, v20

    move-object/from16 v18, v21

    move/from16 v12, v34

    move-wide/from16 v13, v39

    move-wide/from16 v15, v43

    invoke-direct/range {v7 .. v19}, Lg4/d;-><init>(JJZJJLg4/k;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object v7

    :cond_5f2
    new-instance v0, Lc4/b0;

    const-string v1, "No periods found."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5fa
    move-object/from16 v45, v4

    move-wide/from16 v3, v17

    move-object/from16 v17, v20

    move-object/from16 v18, v21

    const-wide/16 v24, -0x1

    move-object v1, v5

    move-wide/from16 v5, v26

    move/from16 v12, v34

    move-wide/from16 v13, v39

    move-wide/from16 v15, v43

    move-object/from16 v2, v45

    move-wide/from16 v17, v3

    move-wide/from16 v3, v24

    goto/16 :goto_5d
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lg4/g;
    .registers 10

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, p2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-wide/16 p1, -0x1

    if-eqz p0, :cond_2e

    const-string v0, "-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    array-length v3, p0

    const/4 v4, 0x2

    if-ne v3, v4, :cond_2c

    const/4 p1, 0x1

    aget-object p0, p0, p1

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    sub-long/2addr p0, v0

    const-wide/16 v3, 0x1

    add-long/2addr p0, v3

    move-wide v5, p0

    :goto_2a
    move-wide v3, v0

    goto :goto_31

    :cond_2c
    :goto_2c
    move-wide v5, p1

    goto :goto_2a

    :cond_2e
    const-wide/16 v0, 0x0

    goto :goto_2c

    :goto_31
    new-instance v1, Lg4/g;

    invoke-direct/range {v1 .. v6}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    return-object v1
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$e;)Lg4/i$e;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide/16 v2, 0x1

    if-eqz v1, :cond_b

    iget-wide v4, v1, Lg4/i;->b:J

    goto :goto_c

    :cond_b
    move-wide v4, v2

    :goto_c
    const/4 v6, 0x0

    const-string v7, "timescale"

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_17

    :goto_15
    move-wide v9, v4

    goto :goto_1c

    :cond_17
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_15

    :goto_1c
    const-wide/16 v4, 0x0

    if-eqz v1, :cond_23

    iget-wide v7, v1, Lg4/i;->c:J

    goto :goto_24

    :cond_23
    move-wide v7, v4

    :goto_24
    const-string v11, "presentationTimeOffset"

    invoke-interface {v0, v6, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2e

    :goto_2c
    move-wide v11, v7

    goto :goto_33

    :cond_2e
    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    goto :goto_2c

    :goto_33
    if-eqz v1, :cond_37

    iget-wide v4, v1, Lg4/i$e;->d:J

    :cond_37
    if-eqz v1, :cond_3c

    iget-wide v7, v1, Lg4/i$e;->e:J

    goto :goto_3e

    :cond_3c
    const-wide/16 v7, -0x1

    :goto_3e
    const-string v13, "indexRange"

    invoke-interface {v0, v6, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_5f

    const-string v4, "-"

    invoke-virtual {v13, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aget-object v5, v4, v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    const/4 v5, 0x1

    aget-object v4, v4, v5

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    sub-long/2addr v4, v7

    add-long/2addr v2, v4

    move-wide v15, v2

    move-wide v13, v7

    goto :goto_61

    :cond_5f
    move-wide v13, v4

    move-wide v15, v7

    :goto_61
    if-eqz v1, :cond_65

    iget-object v6, v1, Lg4/i;->a:Lg4/g;

    :cond_65
    :goto_65
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v1, "Initialization"

    invoke-static {v0, v1}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_78

    const-string v1, "sourceURL"

    const-string v2, "range"

    invoke-static {v0, v1, v2}, Lg4/e;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lg4/g;

    move-result-object v6

    :cond_78
    move-object v8, v6

    const-string v1, "SegmentBase"

    invoke-static {v0, v1}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_87

    new-instance v7, Lg4/i$e;

    invoke-direct/range {v7 .. v16}, Lg4/i$e;-><init>(Lg4/g;JJJJ)V

    return-object v7

    :cond_87
    move-object v6, v8

    goto :goto_65
.end method

.method public static j(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$b;)Lg4/i$b;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_5

    iget-wide v0, p1, Lg4/i;->b:J

    goto :goto_7

    :cond_5
    const-wide/16 v0, 0x1

    :goto_7
    const/4 v2, 0x0

    const-string v3, "timescale"

    invoke-interface {p0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_12

    :goto_10
    move-wide v5, v0

    goto :goto_17

    :cond_12
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_10

    :goto_17
    if-eqz p1, :cond_1c

    iget-wide v0, p1, Lg4/i;->c:J

    goto :goto_1e

    :cond_1c
    const-wide/16 v0, 0x0

    :goto_1e
    const-string v3, "presentationTimeOffset"

    invoke-interface {p0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_28

    :goto_26
    move-wide v7, v0

    goto :goto_2d

    :cond_28
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_26

    :goto_2d
    if-eqz p1, :cond_32

    iget-wide v0, p1, Lg4/i$a;->e:J

    goto :goto_34

    :cond_32
    const-wide/16 v0, -0x1

    :goto_34
    const-string v3, "duration"

    invoke-interface {p0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_3e

    :goto_3c
    move-wide v10, v0

    goto :goto_43

    :cond_3e
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_3c

    :goto_43
    if-eqz p1, :cond_48

    iget v0, p1, Lg4/i$a;->d:I

    goto :goto_49

    :cond_48
    const/4 v0, 0x1

    :goto_49
    const-string v1, "startNumber"

    invoke-interface {p0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_53

    :goto_51
    move v9, v0

    goto :goto_58

    :cond_53
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_51

    :goto_58
    move-object v0, v2

    move-object v1, v0

    :cond_5a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v3, "Initialization"

    invoke-static {p0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6e

    const-string v0, "sourceURL"

    const-string v3, "range"

    invoke-static {p0, v0, v3}, Lg4/e;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lg4/g;

    move-result-object v0

    goto :goto_95

    :cond_6e
    const-string v3, "SegmentTimeline"

    invoke-static {p0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7b

    invoke-static {p0}, Lg4/e;->l(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_95

    :cond_7b
    const-string v3, "SegmentURL"

    invoke-static {p0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_95

    if-nez v2, :cond_8a

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :cond_8a
    const-string v3, "media"

    const-string v4, "mediaRange"

    invoke-static {p0, v3, v4}, Lg4/e;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lg4/g;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_95
    :goto_95
    const-string v3, "SegmentList"

    invoke-static {p0, v3}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5a

    if-eqz p1, :cond_ae

    if-eqz v0, :cond_a2

    goto :goto_a4

    :cond_a2
    iget-object v0, p1, Lg4/i;->a:Lg4/g;

    :goto_a4
    if-eqz v1, :cond_a7

    goto :goto_a9

    :cond_a7
    iget-object v1, p1, Lg4/i$a;->f:Ljava/util/List;

    :goto_a9
    if-eqz v2, :cond_ac

    goto :goto_ae

    :cond_ac
    iget-object v2, p1, Lg4/i$b;->g:Ljava/util/List;

    :cond_ae
    :goto_ae
    move-object v4, v0

    move-object v12, v1

    move-object v13, v2

    new-instance v3, Lg4/i$b;

    invoke-direct/range {v3 .. v13}, Lg4/i$b;-><init>(Lg4/g;JJIJLjava/util/List;Ljava/util/List;)V

    return-object v3
.end method

.method public static k(Lorg/xmlpull/v1/XmlPullParser;Lg4/i$c;)Lg4/i$c;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_9

    iget-wide v2, v1, Lg4/i;->b:J

    goto :goto_b

    :cond_9
    const-wide/16 v2, 0x1

    :goto_b
    const/4 v4, 0x0

    const-string v5, "timescale"

    invoke-interface {v0, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_16

    :goto_14
    move-wide v7, v2

    goto :goto_1b

    :cond_16
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_14

    :goto_1b
    if-eqz v1, :cond_20

    iget-wide v2, v1, Lg4/i;->c:J

    goto :goto_22

    :cond_20
    const-wide/16 v2, 0x0

    :goto_22
    const-string v5, "presentationTimeOffset"

    invoke-interface {v0, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_2c

    :goto_2a
    move-wide v9, v2

    goto :goto_31

    :cond_2c
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_2a

    :goto_31
    if-eqz v1, :cond_36

    iget-wide v2, v1, Lg4/i$a;->e:J

    goto :goto_38

    :cond_36
    const-wide/16 v2, -0x1

    :goto_38
    const-string v5, "duration"

    invoke-interface {v0, v4, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_42

    :goto_40
    move-wide v12, v2

    goto :goto_47

    :cond_42
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_40

    :goto_47
    if-eqz v1, :cond_4c

    iget v2, v1, Lg4/i$a;->d:I

    goto :goto_4d

    :cond_4c
    const/4 v2, 0x1

    :goto_4d
    const-string v3, "startNumber"

    invoke-interface {v0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_57

    :goto_55
    move v11, v2

    goto :goto_5c

    :cond_57
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_55

    :goto_5c
    if-eqz v1, :cond_61

    iget-object v2, v1, Lg4/i$c;->h:Lg4/j;

    goto :goto_62

    :cond_61
    move-object v2, v4

    :goto_62
    const-string v3, "media"

    invoke-static {v0, v3, v2}, Lg4/e;->m(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;

    move-result-object v16

    if-eqz v1, :cond_6d

    iget-object v2, v1, Lg4/i$c;->g:Lg4/j;

    goto :goto_6e

    :cond_6d
    move-object v2, v4

    :goto_6e
    const-string v3, "initialization"

    invoke-static {v0, v3, v2}, Lg4/e;->m(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;

    move-result-object v15

    move-object v2, v4

    :cond_75
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v3, "Initialization"

    invoke-static {v0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8a

    const-string v3, "sourceURL"

    const-string v4, "range"

    invoke-static {v0, v3, v4}, Lg4/e;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lg4/g;

    move-result-object v3

    move-object v4, v3

    goto :goto_96

    :cond_8a
    const-string v3, "SegmentTimeline"

    invoke-static {v0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_96

    invoke-static {v0}, Lg4/e;->l(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/ArrayList;

    move-result-object v2

    :cond_96
    :goto_96
    const-string v3, "SegmentTemplate"

    invoke-static {v0, v3}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_75

    if-eqz v1, :cond_aa

    if-eqz v4, :cond_a3

    goto :goto_a5

    :cond_a3
    iget-object v4, v1, Lg4/i;->a:Lg4/g;

    :goto_a5
    if-eqz v2, :cond_a8

    goto :goto_aa

    :cond_a8
    iget-object v2, v1, Lg4/i$a;->f:Ljava/util/List;

    :cond_aa
    :goto_aa
    move-object v14, v2

    move-object v6, v4

    new-instance v5, Lg4/i$c;

    invoke-direct/range {v5 .. v16}, Lg4/i$c;-><init>(Lg4/g;JJIJLjava/util/List;Lg4/j;Lg4/j;)V

    return-object v5
.end method

.method public static l(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x0

    :cond_7
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v3, "S"

    invoke-static {p0, v3}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_52

    const-string v3, "t"

    const/4 v4, 0x0

    invoke-interface {p0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1c

    goto :goto_20

    :cond_1c
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    :goto_20
    const-string v3, "d"

    invoke-interface {p0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2b

    const-wide/16 v5, -0x1

    goto :goto_2f

    :cond_2b
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    :goto_2f
    const-string v3, "r"

    invoke-interface {p0, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_3a

    const/4 v3, 0x0

    goto :goto_3e

    :cond_3a
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :goto_3e
    add-int/lit8 v3, v3, 0x1

    :goto_40
    if-ge v4, v3, :cond_52

    new-instance v7, Lg4/i$d;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-wide v1, v7, Lg4/i$d;->a:J

    iput-wide v5, v7, Lg4/i$d;->b:J

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-long/2addr v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_52
    const-string v3, "SegmentTimeline"

    invoke-static {p0, v3}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    return-object v0
.end method

.method public static m(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;
    .registers 14

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_e8

    const/4 p1, 0x5

    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x4

    new-array v0, p2, [I

    new-array v1, p2, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, p1, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_16
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_e2

    const-string v6, "$"

    invoke-virtual {p0, v6, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_41

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, p1, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    goto :goto_16

    :cond_41
    if-eq v7, v4, :cond_5c

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, p1, v5

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v5

    move v4, v7

    goto :goto_16

    :cond_5c
    const-string v7, "$$"

    invoke-virtual {p0, v7, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_74

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, p1, v5

    invoke-static {v7, v8, v6}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, p1, v5

    add-int/lit8 v4, v4, 0x2

    goto :goto_16

    :cond_74
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v6, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {p0, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v7, "RepresentationID"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8a

    const/4 v4, 0x1

    aput v4, v0, v5

    goto :goto_cd

    :cond_8a
    const-string v7, "%0"

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v8, :cond_a7

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "d"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_a2

    invoke-virtual {v8, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_a2
    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_a9

    :cond_a7
    const-string v8, "%01d"

    :goto_a9
    const-string v7, "Number"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b5

    const/4 v4, 0x2

    aput v4, v0, v5

    goto :goto_cb

    :cond_b5
    const-string v7, "Bandwidth"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c1

    const/4 v4, 0x3

    aput v4, v0, v5

    goto :goto_cb

    :cond_c1
    const-string v7, "Time"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d6

    aput p2, v0, v5

    :goto_cb
    aput-object v8, v1, v5

    :goto_cd
    add-int/lit8 v5, v5, 0x1

    aput-object v3, p1, v5

    add-int/lit8 v6, v6, 0x1

    move v4, v6

    goto/16 :goto_16

    :cond_d6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid template: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e2
    new-instance p0, Lg4/j;

    invoke-direct {p0, p1, v0, v1, v5}, Lg4/j;-><init>([Ljava/lang/String;[I[Ljava/lang/String;I)V

    return-object p0

    :cond_e8
    return-object p2
.end method


# virtual methods
.method public final a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lg4/e;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p2

    const/4 v1, 0x2

    if-ne p2, v1, :cond_26

    const-string p2, "MPD"

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_26

    invoke-static {v0, p1}, Lg4/e;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lg4/d;

    move-result-object p1

    return-object p1

    :catch_22
    move-exception p1

    goto :goto_2e

    :catch_24
    move-exception p1

    goto :goto_34

    :cond_26
    new-instance p1, Lc4/b0;

    const-string p2, "inputStream does not contain a valid media presentation description"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_2e} :catch_24
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_2e} :catch_22

    :goto_2e
    new-instance p2, Lc4/b0;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :goto_34
    new-instance p2, Lc4/b0;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class g4.e.a (g4.e$a)
.class public final Lg4/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lg4/b;",
        ">;"
    }
.end annotation


# direct methods
.method public static a(Ljava/util/ArrayList;Lg4/b;)V
    .registers 5

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_23

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg4/b;

    iget-object v1, v1, Lg4/b;->a:Ljava/lang/String;

    iget-object v2, p1, Lg4/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, La1/h;->f(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_23
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_26
    return-void
.end method
