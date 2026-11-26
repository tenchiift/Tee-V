###### Class k6.d (k6.d)
.class public Lk6/d;
.super Lorg/xml/sax/helpers/DefaultHandler;

# interfaces
.implements Lc7/z$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/xml/sax/helpers/DefaultHandler;",
        "Lc7/z$a<",
        "Lk6/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:[I


# instance fields
.field public final a:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "(\\d+)(?:/(\\d+))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lk6/d;->b:Ljava/util/regex/Pattern;

    const-string v0, "CC([1-4])=.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lk6/d;->c:Ljava/util/regex/Pattern;

    const-string v0, "([1-9]|[1-5][0-9]|6[0-3])=.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lk6/d;->d:Ljava/util/regex/Pattern;

    const/16 v0, 0x15

    new-array v0, v0, [I

    fill-array-data v0, :array_22

    sput-object v0, Lk6/d;->e:[I

    return-void

    :array_22
    .array-data 4
        -0x1
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x8
        0x2
        0x3
        0x4
        0x7
        0x8
        0x18
        0x8
        0xc
        0xa
        0xc
        0xe
        0xc
        0xe
    .end array-data
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    :try_start_3
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lk6/d;->a:Lorg/xmlpull/v1/XmlPullParserFactory;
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

.method public static b(Ljava/util/ArrayList;JJIJ)J
    .registers 10

    if-ltz p5, :cond_5

    add-int/lit8 p5, p5, 0x1

    goto :goto_e

    :cond_5
    sub-long/2addr p6, p1

    sget p5, Ld7/j0;->a:I

    add-long/2addr p6, p3

    const-wide/16 v0, 0x1

    sub-long/2addr p6, v0

    div-long/2addr p6, p3

    long-to-int p5, p6

    :goto_e
    const/4 p6, 0x0

    :goto_f
    if-ge p6, p5, :cond_1d

    new-instance p7, Lk6/k$d;

    invoke-direct {p7, p1, p2, p3, p4}, Lk6/k$d;-><init>(JJ)V

    invoke-virtual {p0, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-long/2addr p1, p3

    add-int/lit8 p6, p6, 0x1

    goto :goto_f

    :cond_1d
    return-wide p1
.end method

.method public static c(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_20

    const/4 v0, 0x1

    :cond_8
    :goto_8
    if-eqz v0, :cond_20

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    if-ne v2, v1, :cond_16

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_16
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_8

    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_20
    return-void
.end method

.method public static e(Lorg/xmlpull/v1/XmlPullParser;)I
    .registers 9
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
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch v2, :sswitch_data_c8

    :goto_19
    const/4 v1, -0x1

    goto :goto_46

    :sswitch_1b
    const-string v2, "urn:dolby:dash:audio_channel_configuration:2011"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_19

    :cond_24
    const/4 v1, 0x3

    goto :goto_46

    :sswitch_26
    const-string v2, "urn:mpeg:mpegB:cicp:ChannelConfiguration"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    goto :goto_19

    :cond_2f
    const/4 v1, 0x2

    goto :goto_46

    :sswitch_31
    const-string v2, "tag:dolby.com,2014:dash:audio_channel_configuration:2011"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a

    goto :goto_19

    :cond_3a
    const/4 v1, 0x1

    goto :goto_46

    :sswitch_3c
    const-string v2, "urn:mpeg:dash:23003:3:audio_channel_configuration:2011"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    goto :goto_19

    :cond_45
    const/4 v1, 0x0

    :goto_46
    const-string v2, "value"

    packed-switch v1, :pswitch_data_da

    goto/16 :goto_bb

    :pswitch_4d
    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_55

    const/4 v0, -0x1

    goto :goto_59

    :cond_55
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    :goto_59
    if-ltz v0, :cond_bb

    sget-object v1, Lk6/d;->e:[I

    array-length v2, v1

    if-ge v0, v2, :cond_bb

    aget v7, v1, v0

    goto :goto_bb

    :pswitch_63
    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6b

    :goto_69
    const/4 v5, -0x1

    goto :goto_ae

    :cond_6b
    invoke-static {v0}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_e6

    :goto_79
    const/4 v3, -0x1

    goto :goto_a4

    :sswitch_7b
    const-string v1, "fa01"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a4

    goto :goto_79

    :sswitch_84
    const-string v1, "f801"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8d

    goto :goto_79

    :cond_8d
    const/4 v3, 0x2

    goto :goto_a4

    :sswitch_8f
    const-string v1, "a000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_98

    goto :goto_79

    :cond_98
    const/4 v3, 0x1

    goto :goto_a4

    :sswitch_9a
    const-string v1, "4000"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a3

    goto :goto_79

    :cond_a3
    const/4 v3, 0x0

    :cond_a4
    :goto_a4
    packed-switch v3, :pswitch_data_f8

    goto :goto_69

    :pswitch_a8
    const/16 v5, 0x8

    goto :goto_ae

    :pswitch_ab
    const/4 v5, 0x6

    goto :goto_ae

    :pswitch_ad
    const/4 v5, 0x1

    :goto_ae
    :pswitch_ae
    move v7, v5

    goto :goto_bb

    :pswitch_b0
    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b7

    goto :goto_bb

    :cond_b7
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    :cond_bb
    :goto_bb
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v0, "AudioChannelConfiguration"

    invoke-static {p0, v0}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_bb

    return v7

    nop

    :sswitch_data_c8
    .sparse-switch
        -0x50a2db6e -> :sswitch_3c
        -0x43d6a909 -> :sswitch_31
        -0x3aced4cf -> :sswitch_26
        0x79657164 -> :sswitch_1b
    .end sparse-switch

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_b0
        :pswitch_63
        :pswitch_4d
        :pswitch_63
    .end packed-switch

    :sswitch_data_e6
    .sparse-switch
        0x185d7c -> :sswitch_9a
        0x2cd22f -> :sswitch_8f
        0x2f3613 -> :sswitch_84
        0x2fcffc -> :sswitch_7b
    .end sparse-switch

    :pswitch_data_f8
    .packed-switch 0x0
        :pswitch_ad
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
    .end packed-switch
.end method

.method public static f(Lorg/xmlpull/v1/XmlPullParser;J)J
    .registers 5

    const/4 v0, 0x0

    const-string v1, "availabilityTimeOffset"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a

    return-wide p1

    :cond_a
    const-string p1, "INF"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    const-wide p0, 0x7fffffffffffffffL

    return-wide p0

    :cond_18
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    const p1, 0x49742400    # 1000000.0f

    mul-float p0, p0, p1

    float-to-long p0, p0

    return-wide p0
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "dvb:priority"

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_f

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x1

    :goto_10
    const-string v3, "dvb:weight"

    invoke-interface {p0, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1d

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x1

    :goto_1e
    const-string v4, "serviceLocation"

    invoke-interface {p0, v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, ""

    :cond_26
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_35

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    goto :goto_38

    :cond_35
    invoke-static {p0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_38
    const-string v5, "BaseURL"

    invoke-static {p0, v5}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_26

    if-nez v1, :cond_43

    move-object v1, v4

    :cond_43
    const/4 p0, 0x0

    if-eqz v4, :cond_5d

    invoke-static {v4}, Ld7/h0;->a(Ljava/lang/String;)[I

    move-result-object v5

    aget v5, v5, p0

    const/4 v6, -0x1

    if-eq v5, v6, :cond_5d

    new-instance p1, Lk6/b;

    invoke-direct {p1, v4, v1, v0, v3}, Lk6/b;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    new-array v0, v2, [Lk6/b;

    aput-object p1, v0, p0

    invoke-static {v0}, Lq9/z;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_5d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_62
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p0, v1, :cond_85

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk6/b;

    iget v2, v1, Lk6/b;->c:I

    iget v3, v1, Lk6/b;->d:I

    iget-object v5, v1, Lk6/b;->b:Ljava/lang/String;

    new-instance v6, Lk6/b;

    iget-object v1, v1, Lk6/b;->a:Ljava/lang/String;

    invoke-static {v1, v4}, Ld7/h0;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1, v5, v2, v3}, Lk6/b;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_62

    :cond_85
    return-object v0
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Landroid/util/Pair;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "schemeIdUri"

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/16 v6, 0x3a

    const/4 v8, 0x0

    if-eqz v2, :cond_c3

    invoke-static {v2}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_2f0

    :goto_20
    const/4 v2, -0x1

    goto :goto_4d

    :sswitch_22
    const-string v9, "urn:mpeg:dash:mp4protection:2011"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_20

    :cond_2b
    const/4 v2, 0x3

    goto :goto_4d

    :sswitch_2d
    const-string v9, "urn:uuid:edef8ba9-79d6-4ace-a3c8-27dcd51d21ed"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    goto :goto_20

    :cond_36
    const/4 v2, 0x2

    goto :goto_4d

    :sswitch_38
    const-string v9, "urn:uuid:9a04f079-9840-4286-ab92-e65be0885f95"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_41

    goto :goto_20

    :cond_41
    const/4 v2, 0x1

    goto :goto_4d

    :sswitch_43
    const-string v9, "urn:uuid:e2719d58-a985-b3c9-781a-b030af78d30e"

    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    goto :goto_20

    :cond_4c
    const/4 v2, 0x0

    :goto_4d
    packed-switch v2, :pswitch_data_302

    goto/16 :goto_c3

    :pswitch_52
    const-string v2, "value"

    invoke-interface {v0, v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v9

    const/4 v10, 0x0

    :goto_5d
    if-ge v10, v9, :cond_80

    invoke-interface {v0, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v12

    if-ne v12, v5, :cond_6a

    goto :goto_70

    :cond_6a
    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    :goto_70
    const-string v12, "default_KID"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7d

    invoke-interface {v0, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_81

    :cond_7d
    add-int/lit8 v10, v10, 0x1

    goto :goto_5d

    :cond_80
    move-object v9, v3

    :goto_81
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_b4

    const-string v10, "00000000-0000-0000-0000-000000000000"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b4

    const-string v10, "\\s+"

    invoke-virtual {v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    new-array v10, v10, [Ljava/util/UUID;

    const/4 v11, 0x0

    :goto_99
    array-length v12, v9

    if-ge v11, v12, :cond_a7

    aget-object v12, v9, v11

    invoke-static {v12}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v12

    aput-object v12, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_99

    :cond_a7
    sget-object v9, Lc5/f;->b:Ljava/util/UUID;

    invoke-static {v9, v10, v3}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v10

    if-eqz v1, :cond_b2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b2
    move-object v11, v3

    goto :goto_c6

    :cond_b4
    move-object v9, v3

    :goto_b5
    move-object v10, v9

    :goto_b6
    move-object v11, v10

    goto :goto_c6

    :pswitch_b8
    sget-object v9, Lc5/f;->d:Ljava/util/UUID;

    :goto_ba
    move-object v2, v3

    move-object v10, v2

    goto :goto_b6

    :pswitch_bd
    sget-object v9, Lc5/f;->e:Ljava/util/UUID;

    goto :goto_ba

    :pswitch_c0
    sget-object v9, Lc5/f;->c:Ljava/util/UUID;

    goto :goto_ba

    :cond_c3
    :goto_c3
    move-object v2, v3

    move-object v9, v2

    goto :goto_b5

    :goto_c6
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    const-string v12, "ms:laurl"

    invoke-static {v0, v12}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    const-string v13, "video/mp4"

    if-eqz v12, :cond_e2

    const-string v11, "licenseUrl"

    invoke-interface {v0, v3, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v8, v3

    const/4 v5, 0x1

    :goto_de
    const/16 v16, 0x0

    goto/16 :goto_2d1

    :cond_e2
    const-string v12, "%02x"

    const-string v14, ""

    const/4 v15, 0x4

    const-string v3, "-"

    if-nez v10, :cond_1ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    if-ne v7, v4, :cond_1ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ne v4, v5, :cond_fc

    goto :goto_102

    :cond_fc
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v7, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    :goto_102
    const-string v4, "pssh"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    if-ne v4, v15, :cond_1ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    invoke-static {v4}, Ls5/g;->b([B)Ls5/g$a;

    move-result-object v7

    if-nez v7, :cond_120

    const/4 v7, 0x0

    goto :goto_122

    :cond_120
    iget-object v7, v7, Ls5/g$a;->a:Ljava/util/UUID;

    :goto_122
    if-nez v7, :cond_130

    const-string v3, "MpdParser"

    const-string v4, "Skipping malformed cenc:pssh data"

    invoke-static {v3, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move-object v9, v7

    const/4 v5, 0x1

    const/4 v8, 0x0

    const/4 v10, 0x0

    goto :goto_de

    :cond_130
    if-eqz v1, :cond_1c4

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_13a

    goto/16 :goto_1c4

    :cond_13a
    array-length v9, v4

    const/4 v10, 0x0

    :goto_13c
    if-ge v10, v9, :cond_15e

    aget-byte v15, v4, v10

    invoke-static {v14}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-static {v15}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v15

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v15, v6, v8

    invoke-static {v12, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v10, v10, 0x1

    const/4 v5, -0x1

    const/16 v6, 0x3a

    goto :goto_13c

    :cond_15e
    const/4 v5, 0x1

    :goto_15f
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v9, 0x20

    if-le v6, v9, :cond_16c

    invoke-virtual {v14, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_15f

    :cond_16c
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0x8

    invoke-virtual {v14, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0xc

    invoke-virtual {v14, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x10

    invoke-virtual {v14, v9, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x14

    invoke-virtual {v14, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/util/UUID;

    aput-object v3, v6, v8

    new-instance v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object v5, Lc5/f;->b:Ljava/util/UUID;

    const/4 v9, 0x0

    invoke-static {v5, v6, v9}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v6

    invoke-direct {v3, v5, v11, v13, v6}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c4
    :goto_1c4
    move-object v10, v4

    move-object v9, v7

    const/4 v5, 0x1

    const/4 v8, 0x0

    goto/16 :goto_de

    :cond_1ca
    if-nez v10, :cond_2ca

    sget-object v4, Lc5/f;->e:Ljava/util/UUID;

    invoke-virtual {v4, v9}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2ca

    const-string v5, "mspr:pro"

    invoke-static {v0, v5}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-ne v5, v15, :cond_2ca

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v6, v5}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v4

    if-eqz v1, :cond_2c4

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2c4

    array-length v6, v5

    const/16 v7, 0x20

    if-lt v6, v7, :cond_2c4

    new-instance v6, Ld7/x;

    invoke-direct {v6, v5}, Ld7/x;-><init>([B)V

    invoke-virtual {v6}, Ld7/x;->f()I

    invoke-virtual {v6}, Ld7/x;->g()S

    invoke-virtual {v6}, Ld7/x;->g()S

    invoke-virtual {v6}, Ld7/x;->g()S

    move-result v5

    sget-object v7, Lp9/c;->d:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v5, v7}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "<KID>"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_22d

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    add-int/lit8 v6, v6, 0x5

    const-string v7, "</KID>"

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_22e

    :cond_22d
    const/4 v5, 0x0

    :goto_22e
    if-eqz v5, :cond_2c4

    invoke-static {v5, v8}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_236
    if-ge v7, v6, :cond_258

    aget-byte v10, v5, v7

    invoke-static {v14}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    const/4 v15, 0x1

    const/16 v16, 0x0

    new-array v8, v15, [Ljava/lang/Object;

    aput-object v10, v8, v16

    invoke-static {v12, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x0

    goto :goto_236

    :cond_258
    const/4 v15, 0x1

    const/16 v16, 0x0

    :goto_25b
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v7, 0x20

    if-le v5, v7, :cond_268

    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_25b

    :cond_268
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v6, 0x8

    const/4 v7, 0x0

    invoke-virtual {v14, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0xc

    invoke-virtual {v14, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v6, 0x10

    invoke-virtual {v14, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0x14

    invoke-virtual {v14, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v3

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/util/UUID;

    const/16 v16, 0x0

    aput-object v3, v6, v16

    new-instance v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    sget-object v7, Lc5/f;->b:Ljava/util/UUID;

    const/4 v8, 0x0

    invoke-static {v7, v6, v8}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v6

    invoke-direct {v3, v7, v11, v13, v6}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c8

    :cond_2c4
    const/4 v5, 0x1

    const/4 v8, 0x0

    const/16 v16, 0x0

    :goto_2c8
    move-object v10, v4

    goto :goto_2d1

    :cond_2ca
    const/4 v5, 0x1

    const/4 v8, 0x0

    const/16 v16, 0x0

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_2d1
    const-string v3, "ContentProtection"

    invoke-static {v0, v3}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2e7

    if-eqz v9, :cond_2e1

    new-instance v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {v3, v9, v11, v13, v10}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    goto :goto_2e2

    :cond_2e1
    move-object v3, v8

    :goto_2e2
    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :cond_2e7
    move-object v3, v8

    const/4 v4, 0x2

    const/4 v5, -0x1

    const/16 v6, 0x3a

    const/4 v8, 0x0

    goto/16 :goto_c6

    nop

    :sswitch_data_2f0
    .sparse-switch
        -0x7610741f -> :sswitch_43
        0x1d2c5beb -> :sswitch_38
        0x2d06c692 -> :sswitch_2d
        0x6c0c9d2a -> :sswitch_22
    .end sparse-switch

    :pswitch_data_302
    .packed-switch 0x0
        :pswitch_c0
        :pswitch_bd
        :pswitch_b8
        :pswitch_52
    .end packed-switch
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;)I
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

    const/4 p0, 0x2

    return p0

    :cond_22
    const-string v0, "text"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2c

    const/4 p0, 0x3

    return p0

    :cond_2c
    :goto_2c
    const/4 p0, -0x1

    return p0
.end method

.method public static j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;
    .registers 6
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

    if-nez v1, :cond_b

    const-string v1, ""

    :cond_b
    const-string v2, "value"

    invoke-interface {p0, v0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_14

    move-object v2, v0

    :cond_14
    const-string v3, "id"

    invoke-interface {p0, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v0, v3

    :cond_1e
    :goto_1e
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {p0, p1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    new-instance p0, Lk6/e;

    invoke-direct {p0, v1, v2, v0}, Lk6/e;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J
    .registers 14

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_8

    return-wide p2

    :cond_8
    sget-object p1, Ld7/j0;->h:Ljava/util/regex/Pattern;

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

.method public static l(Lorg/xmlpull/v1/XmlPullParser;F)F
    .registers 4

    const/4 v0, 0x0

    const-string v1, "frameRate"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_33

    sget-object v0, Lk6/d;->b:Ljava/util/regex/Pattern;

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

.method public static m(Lorg/xmlpull/v1/XmlPullParser;Lk6/b;)Lk6/c;
    .registers 149
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v13, 0x0

    const-string v1, "availabilityStartTime"

    invoke-interface {v0, v13, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v1, :cond_13

    move-wide/from16 v17, v14

    goto :goto_19

    :cond_13
    invoke-static {v1}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide v1

    move-wide/from16 v17, v1

    :goto_19
    const-string v1, "mediaPresentationDuration"

    invoke-static {v0, v1, v14, v15}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v19

    const-string v1, "minBufferTime"

    invoke-static {v0, v1, v14, v15}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v21

    const-string v1, "type"

    invoke-interface {v0, v13, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dynamic"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_3c

    const-string v1, "minimumUpdatePeriod"

    invoke-static {v0, v1, v14, v15}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v1

    move-wide/from16 v24, v1

    goto :goto_3e

    :cond_3c
    move-wide/from16 v24, v14

    :goto_3e
    if-eqz v23, :cond_48

    const-string v1, "timeShiftBufferDepth"

    invoke-static {v0, v1, v14, v15}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v1

    move-wide v10, v1

    goto :goto_49

    :cond_48
    move-wide v10, v14

    :goto_49
    if-eqz v23, :cond_54

    const-string v1, "suggestedPresentationDelay"

    invoke-static {v0, v1, v14, v15}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v1

    move-wide/from16 v28, v1

    goto :goto_56

    :cond_54
    move-wide/from16 v28, v14

    :goto_56
    const-string v1, "publishTime"

    invoke-interface {v0, v13, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_61

    move-wide/from16 v30, v14

    goto :goto_67

    :cond_61
    invoke-static {v1}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide v1

    move-wide/from16 v30, v1

    :goto_67
    const-wide/16 v26, 0x0

    if-eqz v23, :cond_6e

    move-wide/from16 v1, v26

    goto :goto_6f

    :cond_6e
    move-wide v1, v14

    :goto_6f
    const/4 v12, 0x1

    new-array v3, v12, [Lk6/b;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-static {v3}, Lq9/z;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    new-instance v36, Ljava/util/ArrayList;

    invoke-direct/range {v36 .. v36}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v23, :cond_87

    move-wide v6, v14

    goto :goto_89

    :cond_87
    move-wide/from16 v6, v26

    :goto_89
    move-object/from16 v33, v13

    move-object/from16 v34, v33

    move-object/from16 v35, v34

    move-object/from16 v37, v35

    const/16 v16, 0x0

    const/16 v32, 0x0

    :goto_95
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v8, "BaseURL"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_bc

    if-nez v16, :cond_a8

    invoke-static {v0, v1, v2}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v1

    const/16 v16, 0x1

    :cond_a8
    invoke-static {v0, v3}, Lk6/d;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_af
    move-object/from16 v43, v3

    move-object/from16 v44, v5

    :goto_b3
    move-wide v11, v10

    move-object/from16 v4, v36

    :goto_b6
    const/16 v129, 0x0

    const/16 v141, 0x1

    goto/16 :goto_11b9

    :cond_bc
    const-string v9, "ProgramInformation"

    invoke-static {v0, v9}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v38

    move-wide/from16 v39, v14

    const-string v14, "lang"

    if-eqz v38, :cond_134

    const-string v8, "moreInformationURL"

    invoke-interface {v0, v13, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_d3

    move-object/from16 v45, v13

    goto :goto_d5

    :cond_d3
    move-object/from16 v45, v8

    :goto_d5
    invoke-interface {v0, v13, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_de

    move-object/from16 v46, v13

    goto :goto_e0

    :cond_de
    move-object/from16 v46, v8

    :goto_e0
    move-object v8, v13

    move-object v14, v8

    move-object v15, v14

    :goto_e3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v4, "Title"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f9

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    :goto_f2
    move-object/from16 v42, v8

    move-object/from16 v43, v14

    move-object/from16 v44, v15

    goto :goto_117

    :cond_f9
    const-string v4, "Source"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_106

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v14

    goto :goto_f2

    :cond_106
    const-string v4, "Copyright"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_113

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v15

    goto :goto_f2

    :cond_113
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_f2

    :goto_117
    invoke-static {v0, v9}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12c

    new-instance v41, Lk6/h;

    invoke-direct/range {v41 .. v46}, Lk6/h;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v43, v3

    move-object/from16 v44, v5

    move-wide v11, v10

    move-object/from16 v4, v36

    move-object/from16 v33, v41

    goto :goto_b6

    :cond_12c
    move-object/from16 v8, v42

    move-object/from16 v14, v43

    move-object/from16 v15, v44

    const/4 v4, 0x0

    goto :goto_e3

    :cond_134
    const-string v4, "UTCTiming"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    const-string v15, "value"

    const-string v9, "schemeIdUri"

    if-eqz v4, :cond_155

    invoke-interface {v0, v13, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v13, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lg4/k;

    invoke-direct {v9, v4, v8, v12}, Lg4/k;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    move-object/from16 v43, v3

    move-object/from16 v44, v5

    move-object/from16 v34, v9

    goto/16 :goto_b3

    :cond_155
    const-string v4, "Location"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_167

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v35

    goto/16 :goto_af

    :cond_167
    const-string v4, "ServiceDescription"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v41

    if-eqz v41, :cond_21d

    const v41, -0x800001

    move-wide/from16 v8, v39

    move-wide v14, v8

    move-wide/from16 v42, v14

    const v37, -0x800001

    const v44, -0x800001

    :goto_17d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v12, "Latency"

    invoke-static {v0, v12}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v12

    const-string v13, "max"

    move-wide/from16 v47, v1

    const-string v1, "min"

    if-eqz v12, :cond_1c3

    const-string v2, "target"

    const/4 v12, 0x0

    invoke-interface {v0, v12, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_19a

    move-wide/from16 v8, v39

    goto :goto_19e

    :cond_19a
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    :goto_19e
    invoke-interface {v0, v12, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a7

    move-wide/from16 v1, v39

    goto :goto_1ab

    :cond_1a7
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    :goto_1ab
    invoke-interface {v0, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_1b4

    move-wide/from16 v13, v39

    goto :goto_1b8

    :cond_1b4
    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    :goto_1b8
    move-wide/from16 v52, v1

    move-wide/from16 v50, v8

    move-wide/from16 v54, v13

    move/from16 v56, v37

    :goto_1c0
    move/from16 v57, v44

    goto :goto_1f5

    :cond_1c3
    const/4 v12, 0x0

    const-string v2, "PlaybackRate"

    invoke-static {v0, v2}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1ec

    invoke-interface {v0, v12, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1d6

    const v37, -0x800001

    goto :goto_1dc

    :cond_1d6
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    move/from16 v37, v1

    :goto_1dc
    invoke-interface {v0, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1e6

    const v44, -0x800001

    goto :goto_1ec

    :cond_1e6
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    move/from16 v44, v1

    :cond_1ec
    :goto_1ec
    move-wide/from16 v50, v8

    move-wide/from16 v52, v14

    move/from16 v56, v37

    move-wide/from16 v54, v42

    goto :goto_1c0

    :goto_1f5
    invoke-static {v0, v4}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_20d

    new-instance v49, Lk6/l;

    invoke-direct/range {v49 .. v57}, Lk6/l;-><init>(JJJFF)V

    move-object/from16 v43, v3

    move-object/from16 v44, v5

    move-wide v11, v10

    move-object/from16 v4, v36

    move-wide/from16 v1, v47

    move-object/from16 v37, v49

    goto/16 :goto_b6

    :cond_20d
    move-wide/from16 v1, v47

    move-wide/from16 v8, v50

    move-wide/from16 v14, v52

    move-wide/from16 v42, v54

    move/from16 v37, v56

    move/from16 v44, v57

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto/16 :goto_17d

    :cond_21d
    move-wide/from16 v47, v1

    const-string v13, "Period"

    invoke-static {v0, v13}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11a5

    if-nez v32, :cond_11a5

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_231

    move-object v12, v5

    goto :goto_232

    :cond_231
    move-object v12, v3

    :goto_232
    const-string v1, "id"

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v50

    const-string v2, "start"

    invoke-static {v0, v2, v6, v7}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v51

    cmp-long v2, v17, v39

    if-eqz v2, :cond_24b

    add-long v41, v17, v51

    move-object v4, v3

    move-wide/from16 v2, v41

    :goto_248
    move-object/from16 p1, v13

    goto :goto_24f

    :cond_24b
    move-object v4, v3

    move-wide/from16 v2, v39

    goto :goto_248

    :goto_24f
    const-string v13, "duration"

    move-wide/from16 v41, v2

    move-object/from16 v43, v4

    move-object/from16 v44, v5

    move-wide/from16 v2, v39

    invoke-static {v0, v13, v2, v3}, Lk6/d;->k(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v4

    new-instance v53, Ljava/util/ArrayList;

    invoke-direct/range {v53 .. v53}, Ljava/util/ArrayList;-><init>()V

    new-instance v54, Ljava/util/ArrayList;

    invoke-direct/range {v54 .. v54}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-wide/from16 v58, v4

    move-wide/from16 v3, v47

    const/16 v49, 0x0

    const-wide v55, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v57, 0x0

    :goto_279
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2b8

    if-nez v57, :cond_28a

    invoke-static {v0, v3, v4}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v3

    const/16 v57, 0x1

    :cond_28a
    invoke-static {v0, v12}, Lk6/d;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v107, v1

    move-object/from16 v65, v2

    move-wide/from16 v70, v3

    move-wide/from16 v75, v6

    move-object/from16 v127, v8

    move-object/from16 v78, v9

    move-object/from16 v64, v12

    move-object/from16 v62, v13

    move-object/from16 v101, v14

    move-object/from16 v63, v15

    move-object/from16 v38, v36

    move-wide/from16 v2, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-wide/from16 v6, v58

    const/16 v129, 0x0

    const/16 v141, 0x1

    move-object/from16 v1, p1

    :goto_2b5
    move-wide v11, v10

    goto/16 :goto_1115

    :cond_2b8
    const-string v5, "AdaptationSet"

    invoke-static {v0, v5}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v60

    const-string v61, ""

    move-object/from16 v62, v13

    const-string v13, "SegmentBase"

    move-object/from16 v63, v15

    const-string v15, "SegmentList"

    move-object/from16 v64, v12

    const-string v12, "SegmentTemplate"

    if-eqz v60, :cond_e6c

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v60

    move-object/from16 v65, v2

    if-nez v60, :cond_2dc

    move-object/from16 v60, v12

    move-object/from16 v12, v65

    :goto_2da
    const/4 v2, 0x0

    goto :goto_2e1

    :cond_2dc
    move-object/from16 v60, v12

    move-object/from16 v12, v64

    goto :goto_2da

    :goto_2e1
    invoke-interface {v0, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_2ea

    const/16 v68, -0x1

    goto :goto_2f0

    :cond_2ea
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v46

    move/from16 v68, v46

    :goto_2f0
    invoke-static {v0}, Lk6/d;->i(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v67

    const-string v2, "mimeType"

    move-wide/from16 v70, v3

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v66

    const-string v4, "codecs"

    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v72

    move-object/from16 v73, v5

    const-string v5, "width"

    invoke-interface {v0, v3, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_312

    const/16 v74, -0x1

    :goto_30f
    move-wide/from16 v75, v6

    goto :goto_319

    :cond_312
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v46

    move/from16 v74, v46

    goto :goto_30f

    :goto_319
    const-string v6, "height"

    invoke-interface {v0, v3, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_324

    const/16 v77, -0x1

    goto :goto_32a

    :cond_324
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    move/from16 v77, v7

    :goto_32a
    const/high16 v7, -0x40800000    # -1.0f

    invoke-static {v0, v7}, Lk6/d;->l(Lorg/xmlpull/v1/XmlPullParser;F)F

    move-result v7

    move-object/from16 v78, v9

    const-string v9, "audioSamplingRate"

    invoke-interface {v0, v3, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_33d

    const/16 v79, -0x1

    goto :goto_343

    :cond_33d
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v46

    move/from16 v79, v46

    :goto_343
    invoke-interface {v0, v3, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v80

    move-wide/from16 v81, v10

    const-string v10, "label"

    invoke-interface {v0, v3, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v83, v10

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v84, v11

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v85, v15

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v86, v13

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v87, v9

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v88, v9

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move/from16 v89, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v92, v1

    move-object/from16 v93, v2

    move-object/from16 v90, v5

    move-object/from16 v94, v49

    move-wide/from16 v95, v55

    move-wide/from16 v1, v70

    move-object/from16 v5, v80

    const/16 v91, 0x0

    const/16 v97, -0x1

    move-object/from16 v80, v6

    move/from16 v6, v67

    const/16 v67, 0x0

    :goto_3a2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v98

    if-eqz v98, :cond_401

    if-nez v91, :cond_3b3

    invoke-static {v0, v1, v2}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v1

    const/16 v91, 0x1

    :cond_3b3
    move-wide/from16 v98, v1

    invoke-static {v0, v12}, Lk6/d;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object/from16 v132, v3

    move-object/from16 v126, v4

    move/from16 v69, v6

    move-object/from16 v127, v8

    move-object/from16 v101, v14

    move-object/from16 v121, v15

    move-object/from16 v38, v36

    move-wide/from16 v102, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v14, v60

    move-wide/from16 v41, v70

    move-object/from16 v4, v73

    move-object/from16 v136, v78

    move-object/from16 v8, v84

    move-object/from16 v15, v86

    move-object/from16 v123, v87

    move-object/from16 v134, v88

    move/from16 v113, v89

    move-object/from16 v70, v90

    move-object/from16 v140, v92

    move-wide/from16 v1, v98

    const/4 v3, -0x1

    const/16 v141, 0x1

    move-object/from16 v54, v7

    move-object/from16 v71, v10

    move-object/from16 v53, v11

    move-object/from16 v98, v12

    :goto_3f3
    move-object/from16 v73, v13

    move-wide/from16 v6, v58

    move-wide/from16 v11, v81

    move-object/from16 v13, v85

    move-object/from16 v85, v9

    move-object/from16 v9, v83

    goto/16 :goto_d18

    :cond_401
    move-object/from16 v98, v12

    const-string v12, "ContentProtection"

    invoke-static {v0, v12}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v99

    if-eqz v99, :cond_458

    invoke-static {v0, v7}, Lk6/d;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Landroid/util/Pair;

    move-result-object v12

    move-wide/from16 v99, v1

    iget-object v1, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_419

    move-object/from16 v67, v1

    check-cast v67, Ljava/lang/String;

    :cond_419
    iget-object v1, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_422

    check-cast v1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_422
    :goto_422
    move-object/from16 v132, v3

    move-object/from16 v126, v4

    move/from16 v69, v6

    move-object/from16 v127, v8

    move-object/from16 v101, v14

    move-object/from16 v121, v15

    move-object/from16 v38, v36

    move-wide/from16 v102, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v14, v60

    move-wide/from16 v41, v70

    move-object/from16 v4, v73

    move-object/from16 v136, v78

    move-object/from16 v8, v84

    move-object/from16 v15, v86

    move-object/from16 v123, v87

    move-object/from16 v134, v88

    move/from16 v113, v89

    move-object/from16 v70, v90

    move-object/from16 v140, v92

    move-wide/from16 v1, v99

    const/4 v3, -0x1

    const/16 v141, 0x1

    move-object/from16 v54, v7

    move-object/from16 v71, v10

    move-object/from16 v53, v11

    goto :goto_3f3

    :cond_458
    move-wide/from16 v99, v1

    const-string v1, "ContentComponent"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_48a

    const/4 v2, 0x0

    invoke-interface {v0, v2, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v5, :cond_46b

    move-object v5, v1

    goto :goto_475

    :cond_46b
    if-nez v1, :cond_46e

    goto :goto_475

    :cond_46e
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ld7/a;->d(Z)V

    :goto_475
    invoke-static {v0}, Lk6/d;->i(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v6, v2, :cond_47e

    move v6, v1

    goto :goto_422

    :cond_47e
    if-ne v1, v2, :cond_481

    goto :goto_422

    :cond_481
    if-ne v6, v1, :cond_485

    const/4 v1, 0x1

    goto :goto_486

    :cond_485
    const/4 v1, 0x0

    :goto_486
    invoke-static {v1}, Ld7/a;->d(Z)V

    goto :goto_422

    :cond_48a
    const/4 v2, -0x1

    const-string v1, "Role"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v69

    if-eqz v69, :cond_4dc

    invoke-static {v0, v1}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_49a
    move-object/from16 v132, v3

    move-object/from16 v126, v4

    move/from16 v118, v6

    move-object/from16 v127, v8

    move-object/from16 v101, v14

    :goto_4a4
    move-object/from16 v121, v15

    move-object/from16 v38, v36

    move-wide/from16 v102, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v14, v60

    move-wide/from16 v41, v70

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v8, v84

    move-object/from16 v15, v86

    move-object/from16 v123, v87

    move-object/from16 v134, v88

    move/from16 v113, v89

    move-object/from16 v70, v90

    move-object/from16 v140, v92

    const/16 v141, 0x1

    move-object/from16 v54, v7

    move-object/from16 v71, v10

    move-object/from16 v53, v11

    move-object/from16 v73, v13

    move-wide/from16 v6, v58

    move-wide/from16 v11, v81

    move-object/from16 v13, v85

    move-object/from16 v59, v5

    move-object/from16 v85, v9

    move-wide/from16 v4, v95

    goto/16 :goto_d11

    :cond_4dc
    const-string v1, "AudioChannelConfiguration"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v69

    if-eqz v69, :cond_4ec

    invoke-static {v0}, Lk6/d;->e(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v1

    move/from16 v97, v1

    goto/16 :goto_422

    :cond_4ec
    const-string v2, "Accessibility"

    invoke-static {v0, v2}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v101

    if-eqz v101, :cond_4fc

    invoke-static {v0, v2}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49a

    :cond_4fc
    const-string v2, "EssentialProperty"

    invoke-static {v0, v2}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v101

    if-eqz v101, :cond_50c

    invoke-static {v0, v2}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49a

    :cond_50c
    move-object/from16 v101, v14

    const-string v14, "SupplementalProperty"

    invoke-static {v0, v14}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v102

    if-eqz v102, :cond_527

    invoke-static {v0, v14}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v132, v3

    move-object/from16 v126, v4

    move/from16 v118, v6

    move-object/from16 v127, v8

    goto/16 :goto_4a4

    :cond_527
    move-object/from16 v102, v14

    const-string v14, "Representation"

    invoke-static {v0, v14}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v103

    move-object/from16 v104, v14

    const-string v14, "InbandEventStream"

    if-eqz v103, :cond_bde

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v103

    if-nez v103, :cond_548

    move-object/from16 v103, v14

    move-object v14, v9

    :goto_53e
    move-object/from16 v105, v3

    move-object/from16 v106, v12

    move-object/from16 v3, v92

    move-object/from16 v92, v2

    const/4 v2, 0x0

    goto :goto_54d

    :cond_548
    move-object/from16 v103, v14

    move-object/from16 v14, v98

    goto :goto_53e

    :goto_54d
    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v107, v3

    const-string v3, "bandwidth"

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_560

    move-object/from16 v3, v93

    const/16 v93, -0x1

    goto :goto_56a

    :cond_560
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    move-object/from16 v145, v93

    move/from16 v93, v3

    move-object/from16 v3, v145

    :goto_56a
    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_573

    move-object/from16 v108, v66

    goto :goto_575

    :cond_573
    move-object/from16 v108, v46

    :goto_575
    invoke-interface {v0, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    move-object/from16 v109, v3

    move-object/from16 v3, v90

    if-nez v46, :cond_582

    move-object/from16 v90, v72

    goto :goto_584

    :cond_582
    move-object/from16 v90, v46

    :goto_584
    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_593

    move-object/from16 v110, v80

    move-object/from16 v80, v3

    move-object/from16 v3, v110

    move/from16 v110, v74

    goto :goto_59f

    :cond_593
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v46

    move-object/from16 v110, v80

    move-object/from16 v80, v3

    move-object/from16 v3, v110

    move/from16 v110, v46

    :goto_59f
    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    if-nez v46, :cond_5b0

    move/from16 v111, v89

    move-object/from16 v89, v3

    move/from16 v3, v111

    move/from16 v111, v77

    :goto_5ad
    move-object/from16 v112, v12

    goto :goto_5bd

    :cond_5b0
    invoke-static/range {v46 .. v46}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v46

    move/from16 v111, v89

    move-object/from16 v89, v3

    move/from16 v3, v111

    move/from16 v111, v46

    goto :goto_5ad

    :goto_5bd
    invoke-static {v0, v3}, Lk6/d;->l(Lorg/xmlpull/v1/XmlPullParser;F)F

    move-result v12

    move/from16 v113, v3

    move-object/from16 v3, v87

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v87

    if-nez v87, :cond_5d0

    move/from16 v2, v79

    :goto_5cd
    move/from16 v87, v12

    goto :goto_5d5

    :cond_5d0
    invoke-static/range {v87 .. v87}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_5cd

    :goto_5d5
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v119, v12

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v120, v12

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v121, v15

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object/from16 v114, v13

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    move/from16 v124, v2

    move-object/from16 v123, v3

    move/from16 v118, v6

    move-object/from16 v117, v7

    move-object/from16 v122, v94

    move-wide/from16 v2, v95

    move/from16 v125, v97

    move-wide/from16 v6, v99

    const/16 v115, 0x0

    const/16 v116, 0x0

    :goto_60a
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v126

    if-eqz v126, :cond_680

    if-nez v116, :cond_61b

    invoke-static {v0, v6, v7}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v6

    const/16 v116, 0x1

    :cond_61b
    move-object/from16 v126, v4

    invoke-static {v0, v14}, Lk6/d;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_624
    move-object/from16 v127, v8

    move-object/from16 v128, v13

    move-object/from16 v38, v36

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v144, v60

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v133, v84

    move-object/from16 v138, v85

    move-object/from16 v137, v86

    move/from16 v142, v87

    move-object/from16 v134, v88

    move-object/from16 v8, v92

    move/from16 v45, v93

    move-object/from16 v4, v104

    move-object/from16 v132, v105

    move-object/from16 v13, v106

    move-object/from16 v140, v107

    move-object/from16 v93, v109

    move-object/from16 v73, v114

    move-object/from16 v54, v117

    move/from16 v135, v124

    move-object/from16 v86, v1

    move-wide/from16 v87, v2

    move-object/from16 v85, v9

    move-object/from16 v53, v11

    move-object/from16 v36, v14

    move-object v3, v15

    move-object/from16 v9, v102

    move-object/from16 v1, v103

    :goto_661
    move-object/from16 v14, v119

    move-object/from16 v15, v120

    move/from16 v2, v125

    move-wide/from16 v102, v41

    move-wide/from16 v41, v70

    move-object/from16 v70, v80

    move-object/from16 v80, v89

    move-object/from16 v71, v10

    move-object v10, v12

    move-wide/from16 v11, v81

    move-wide/from16 v81, v6

    move-wide/from16 v6, v58

    move/from16 v58, v118

    move-object/from16 v59, v5

    move-object/from16 v118, v115

    goto/16 :goto_86a

    :cond_680
    move-object/from16 v126, v4

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_68d

    invoke-static {v0}, Lk6/d;->e(Lorg/xmlpull/v1/XmlPullParser;)I

    move-result v125

    goto :goto_624

    :cond_68d
    move-object/from16 v4, v86

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v86

    if-eqz v86, :cond_6db

    move-object/from16 v86, v1

    move-object/from16 v1, v122

    check-cast v1, Lk6/k$e;

    invoke-static {v0, v1}, Lk6/d;->q(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$e;)Lk6/k$e;

    move-result-object v122

    move-object/from16 v137, v4

    move-object/from16 v127, v8

    move-object/from16 v128, v13

    move-object/from16 v38, v36

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v144, v60

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v133, v84

    move-object/from16 v138, v85

    move/from16 v142, v87

    move-object/from16 v134, v88

    move-object/from16 v8, v92

    move/from16 v45, v93

    move-object/from16 v1, v103

    move-object/from16 v4, v104

    move-object/from16 v132, v105

    move-object/from16 v13, v106

    move-object/from16 v140, v107

    move-object/from16 v93, v109

    move-object/from16 v73, v114

    move-object/from16 v54, v117

    move/from16 v135, v124

    move-wide/from16 v87, v2

    move-object/from16 v85, v9

    move-object/from16 v53, v11

    move-object/from16 v36, v14

    move-object v3, v15

    move-object/from16 v9, v102

    goto :goto_661

    :cond_6db
    move-object/from16 v86, v1

    move-object/from16 v1, v85

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v85

    if-eqz v85, :cond_757

    move-object/from16 v127, v8

    move-object/from16 v85, v9

    invoke-static {v0, v2, v3}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v8

    check-cast v122, Lk6/k$b;

    move-object/from16 v138, v1

    move-object/from16 v137, v4

    move-object/from16 v128, v13

    move-object/from16 v38, v36

    move-wide/from16 v2, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-wide/from16 v41, v70

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v70, v80

    move-object/from16 v133, v84

    move-object/from16 v134, v88

    move-object/from16 v80, v89

    move-object/from16 v13, v92

    move-object/from16 v132, v105

    move-object/from16 v140, v107

    move-object/from16 v54, v117

    move-object/from16 v1, v122

    move/from16 v135, v124

    move-object/from16 v71, v10

    move-object/from16 v53, v11

    move-object/from16 v36, v14

    move-wide/from16 v10, v81

    move/from16 v14, v93

    move-object/from16 v93, v109

    move-wide/from16 v145, v58

    move-object/from16 v59, v5

    move-wide/from16 v4, v145

    move/from16 v58, v118

    invoke-static/range {v0 .. v11}, Lk6/d;->r(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$b;JJJJJ)Lk6/k$b;

    move-result-object v122

    move-wide/from16 v81, v6

    move-wide v6, v4

    move-wide/from16 v145, v10

    move-object v10, v12

    move-wide/from16 v11, v145

    move/from16 v45, v14

    move-object/from16 v144, v60

    move/from16 v142, v87

    move-object/from16 v1, v103

    move-object/from16 v4, v104

    move-object/from16 v73, v114

    move-object/from16 v118, v115

    move-object/from16 v14, v119

    move-wide/from16 v87, v8

    move-object v8, v13

    move-object/from16 v9, v102

    move-object/from16 v13, v106

    move-wide/from16 v102, v2

    move-object v3, v15

    move-object/from16 v15, v120

    :goto_753
    move/from16 v2, v125

    goto/16 :goto_86a

    :cond_757
    move-object/from16 v138, v1

    move-object/from16 v137, v4

    move-object/from16 v127, v8

    move-object/from16 v85, v9

    move-object/from16 v128, v13

    move-object/from16 v38, v36

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-object/from16 v1, v60

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v133, v84

    move-object/from16 v134, v88

    move-object/from16 v13, v92

    move-object/from16 v132, v105

    move-object/from16 v140, v107

    move-object/from16 v54, v117

    move/from16 v135, v124

    move-object/from16 v53, v11

    move-object/from16 v36, v14

    move/from16 v14, v93

    move-object/from16 v93, v109

    move-wide/from16 v145, v58

    move-object/from16 v59, v5

    move-wide/from16 v4, v41

    move-wide/from16 v41, v70

    move-object/from16 v70, v80

    move-object/from16 v80, v89

    move/from16 v58, v118

    move-object/from16 v71, v10

    move-wide/from16 v10, v81

    move-wide/from16 v81, v6

    move-wide/from16 v6, v145

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7df

    move-object v8, v12

    move-wide v11, v10

    invoke-static {v0, v2, v3}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v9

    check-cast v122, Lk6/k$c;

    move-object/from16 v144, v1

    move-wide v3, v4

    move-wide v5, v6

    move-object/from16 v143, v8

    move-object/from16 v92, v13

    move/from16 v45, v14

    move-object/from16 v60, v15

    move-wide/from16 v7, v81

    move/from16 v142, v87

    move-object/from16 v13, v106

    move-object/from16 v2, v114

    move-object/from16 v14, v119

    move-object/from16 v15, v120

    move-object/from16 v1, v122

    invoke-static/range {v0 .. v12}, Lk6/d;->s(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$c;Ljava/util/List;JJJJJ)Lk6/k$c;

    move-result-object v122

    move-object/from16 v73, v2

    move-wide v6, v5

    move-wide v4, v3

    move-wide/from16 v87, v9

    :goto_7cb
    move-object/from16 v3, v60

    move-object/from16 v8, v92

    move-object/from16 v9, v102

    move-object/from16 v1, v103

    move-object/from16 v118, v115

    move/from16 v2, v125

    move-object/from16 v10, v143

    move-wide/from16 v102, v4

    move-object/from16 v4, v104

    goto/16 :goto_86a

    :cond_7df
    move-object/from16 v144, v1

    move-object/from16 v143, v12

    move-object/from16 v92, v13

    move/from16 v45, v14

    move-object/from16 v60, v15

    move/from16 v142, v87

    move-object/from16 v13, v106

    move-object/from16 v73, v114

    move-object/from16 v14, v119

    move-object/from16 v15, v120

    move-wide v11, v10

    invoke-static {v0, v13}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_813

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lk6/d;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/ArrayList;)Landroid/util/Pair;

    move-result-object v8

    iget-object v1, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_807

    move-object/from16 v115, v1

    check-cast v115, Ljava/lang/String;

    :cond_807
    iget-object v1, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_810

    check-cast v1, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_810
    move-wide/from16 v87, v2

    goto :goto_7cb

    :cond_813
    move-object/from16 v1, v103

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_82d

    invoke-static {v0, v1}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v8

    invoke-virtual {v15, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v87, v2

    move-object/from16 v3, v60

    move-object/from16 v8, v92

    move-object/from16 v9, v102

    move-object/from16 v10, v143

    goto :goto_862

    :cond_82d
    move-object/from16 v8, v92

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_845

    invoke-static {v0, v8}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v9

    move-object/from16 v10, v143

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v87, v2

    move-object/from16 v3, v60

    move-object/from16 v9, v102

    goto :goto_862

    :cond_845
    move-object/from16 v9, v102

    move-object/from16 v10, v143

    invoke-static {v0, v9}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v78

    if-eqz v78, :cond_85b

    move-wide/from16 v87, v2

    invoke-static {v0, v9}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v2

    move-object/from16 v3, v60

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_862

    :cond_85b
    move-wide/from16 v87, v2

    move-object/from16 v3, v60

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_862
    move-wide/from16 v102, v4

    move-object/from16 v4, v104

    move-object/from16 v118, v115

    goto/16 :goto_753

    :goto_86a
    invoke-static {v0, v4}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b76

    invoke-static/range {v108 .. v108}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_87d

    invoke-static/range {v90 .. v90}, Ld7/s;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_87a
    move-object/from16 v5, v108

    goto :goto_8d2

    :cond_87d
    invoke-static/range {v108 .. v108}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_888

    invoke-static/range {v90 .. v90}, Ld7/s;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_87a

    :cond_888
    invoke-static/range {v108 .. v108}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8ba

    const-string v1, "application/x-rawcc"

    move-object/from16 v5, v108

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b8

    if-nez v90, :cond_89b

    goto :goto_8b6

    :cond_89b
    invoke-static/range {v90 .. v90}, Ld7/j0;->M(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v4, v1

    const/4 v8, 0x0

    :goto_8a1
    if-ge v8, v4, :cond_8b6

    aget-object v9, v1, v8

    invoke-static {v9}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8b3

    invoke-static {v9}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8b3

    move-object v1, v9

    goto :goto_8d2

    :cond_8b3
    add-int/lit8 v8, v8, 0x1

    goto :goto_8a1

    :cond_8b6
    :goto_8b6
    const/4 v1, 0x0

    goto :goto_8d2

    :cond_8b8
    move-object v1, v5

    goto :goto_8d2

    :cond_8ba
    move-object/from16 v5, v108

    const-string v1, "application/mp4"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8b6

    invoke-static/range {v90 .. v90}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "text/vtt"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8d2

    const-string v1, "application/x-mp4-vtt"

    :cond_8d2
    :goto_8d2
    const-string v4, "audio/eac3"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_925

    const/4 v1, 0x0

    :goto_8db
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    const-string v9, "audio/eac3-joc"

    const-string v13, "ec+3"

    if-ge v1, v8, :cond_918

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lk6/e;

    move/from16 v60, v1

    iget-object v1, v8, Lk6/e;->a:Ljava/lang/String;

    iget-object v8, v8, Lk6/e;->b:Ljava/lang/String;

    move-object/from16 v78, v3

    const-string v3, "tag:dolby.com,2018:dash:EC3_ExtensionType:2018"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_903

    const-string v3, "JOC"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_911

    :cond_903
    const-string v3, "tag:dolby.com,2014:dash:DolbyDigitalPlusExtensionType:2014"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_913

    invoke-virtual {v13, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_913

    :cond_911
    move-object v1, v9

    goto :goto_91b

    :cond_913
    add-int/lit8 v1, v60, 0x1

    move-object/from16 v3, v78

    goto :goto_8db

    :cond_918
    move-object/from16 v78, v3

    move-object v1, v4

    :goto_91b
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_922

    goto :goto_928

    :cond_922
    :goto_922
    move-object/from16 v13, v90

    goto :goto_928

    :cond_925
    move-object/from16 v78, v3

    goto :goto_922

    :goto_928
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_92a
    invoke-virtual/range {v53 .. v53}, Ljava/util/ArrayList;->size()I

    move-result v8

    const-string v9, "urn:mpeg:dash:role:2011"

    if-ge v4, v8, :cond_96a

    move-object/from16 v8, v53

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v53

    move/from16 v60, v4

    move-object/from16 v4, v53

    check-cast v4, Lk6/e;

    move-wide/from16 v105, v6

    iget-object v6, v4, Lk6/e;->a:Ljava/lang/String;

    invoke-static {v9, v6}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_963

    iget-object v4, v4, Lk6/e;->b:Ljava/lang/String;

    if-nez v4, :cond_94e

    :goto_94c
    const/4 v4, 0x0

    goto :goto_962

    :cond_94e
    const-string v6, "forced_subtitle"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_961

    const-string v6, "main"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_95f

    goto :goto_94c

    :cond_95f
    const/4 v4, 0x1

    goto :goto_962

    :cond_961
    const/4 v4, 0x2

    :goto_962
    or-int/2addr v3, v4

    :cond_963
    add-int/lit8 v4, v60, 0x1

    move-object/from16 v53, v8

    move-wide/from16 v6, v105

    goto :goto_92a

    :cond_96a
    move-wide/from16 v105, v6

    move-object/from16 v8, v53

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_970
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_991

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lk6/e;

    move/from16 v53, v4

    iget-object v4, v7, Lk6/e;->a:Ljava/lang/String;

    invoke-static {v9, v4}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_98e

    iget-object v4, v7, Lk6/e;->b:Ljava/lang/String;

    invoke-static {v4}, Lk6/d;->o(Ljava/lang/String;)I

    move-result v4

    or-int/2addr v4, v6

    move v6, v4

    :cond_98e
    add-int/lit8 v4, v53, 0x1

    goto :goto_970

    :cond_991
    move/from16 v53, v6

    const/4 v4, 0x0

    const/4 v7, 0x0

    :goto_995
    invoke-virtual/range {v71 .. v71}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v4, v6, :cond_a26

    move-object/from16 v6, v71

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v60

    move/from16 v71, v4

    move-object/from16 v4, v60

    check-cast v4, Lk6/e;

    move/from16 v60, v7

    iget-object v7, v4, Lk6/e;->a:Ljava/lang/String;

    move-object/from16 v81, v8

    iget-object v8, v4, Lk6/e;->b:Ljava/lang/String;

    invoke-static {v9, v7}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_9be

    invoke-static {v8}, Lk6/d;->o(Ljava/lang/String;)I

    move-result v4

    :goto_9b9
    or-int v4, v60, v4

    move v7, v4

    goto/16 :goto_a1e

    :cond_9be
    const-string v7, "urn:tva:metadata:cs:AudioPurposeCS:2007"

    iget-object v4, v4, Lk6/e;->a:Ljava/lang/String;

    invoke-static {v7, v4}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a1c

    if-nez v8, :cond_9cc

    :goto_9ca
    const/4 v4, 0x0

    goto :goto_9b9

    :cond_9cc
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v4

    packed-switch v4, :pswitch_data_120e

    :goto_9d3
    :pswitch_9d3
    const/4 v4, -0x1

    goto :goto_a0b

    :pswitch_9d5
    const-string v4, "6"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9de

    goto :goto_9d3

    :cond_9de
    const/4 v4, 0x4

    goto :goto_a0b

    :pswitch_9e0
    const-string v4, "4"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9e9

    goto :goto_9d3

    :cond_9e9
    const/4 v4, 0x3

    goto :goto_a0b

    :pswitch_9eb
    const-string v4, "3"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9f4

    goto :goto_9d3

    :cond_9f4
    const/4 v4, 0x2

    goto :goto_a0b

    :pswitch_9f6
    const-string v4, "2"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9ff

    goto :goto_9d3

    :cond_9ff
    const/4 v4, 0x1

    goto :goto_a0b

    :pswitch_a01
    const-string v4, "1"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a0a

    goto :goto_9d3

    :cond_a0a
    const/4 v4, 0x0

    :goto_a0b
    packed-switch v4, :pswitch_data_121e

    goto :goto_9ca

    :pswitch_a0f
    const/4 v4, 0x1

    goto :goto_9b9

    :pswitch_a11
    const/16 v4, 0x8

    goto :goto_9b9

    :pswitch_a14
    const/4 v4, 0x4

    goto :goto_9b9

    :pswitch_a16
    const/16 v4, 0x800

    goto :goto_9b9

    :pswitch_a19
    const/16 v4, 0x200

    goto :goto_9b9

    :cond_a1c
    move/from16 v7, v60

    :goto_a1e
    add-int/lit8 v4, v71, 0x1

    move-object/from16 v71, v6

    move-object/from16 v8, v81

    goto/16 :goto_995

    :cond_a26
    move/from16 v60, v7

    move-object/from16 v81, v8

    move-object/from16 v6, v71

    or-int v4, v53, v60

    invoke-static {v10}, Lk6/d;->p(Ljava/util/ArrayList;)I

    move-result v7

    or-int/2addr v4, v7

    invoke-static/range {v78 .. v78}, Lk6/d;->p(Ljava/util/ArrayList;)I

    move-result v7

    or-int/2addr v4, v7

    new-instance v7, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v7}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    move-object/from16 v8, v112

    iput-object v8, v7, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v5, v7, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    iput-object v1, v7, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v13, v7, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    move/from16 v5, v45

    iput v5, v7, Lcom/google/android/exoplayer2/Format$b;->g:I

    iput v3, v7, Lcom/google/android/exoplayer2/Format$b;->d:I

    iput v4, v7, Lcom/google/android/exoplayer2/Format$b;->e:I

    move-object/from16 v3, v59

    iput-object v3, v7, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a68

    move/from16 v4, v110

    iput v4, v7, Lcom/google/android/exoplayer2/Format$b;->p:I

    move/from16 v1, v111

    iput v1, v7, Lcom/google/android/exoplayer2/Format$b;->q:I

    move/from16 v1, v142

    iput v1, v7, Lcom/google/android/exoplayer2/Format$b;->r:F

    :cond_a65
    :goto_a65
    const/4 v8, 0x1

    goto/16 :goto_b0f

    :cond_a68
    invoke-static {v1}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_a75

    iput v2, v7, Lcom/google/android/exoplayer2/Format$b;->x:I

    move/from16 v1, v135

    iput v1, v7, Lcom/google/android/exoplayer2/Format$b;->y:I

    goto :goto_a65

    :cond_a75
    invoke-static {v1}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a65

    const-string v2, "application/cea-608"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "MpdParser"

    if-eqz v2, :cond_ac7

    const/4 v1, 0x0

    :goto_a86
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_ac5

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk6/e;

    iget-object v5, v2, Lk6/e;->a:Ljava/lang/String;

    iget-object v2, v2, Lk6/e;->b:Ljava/lang/String;

    const-string v8, "urn:scte:dash:cc:cea-608:2015"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ac1

    if-eqz v2, :cond_ac1

    sget-object v5, Lk6/d;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_ab6

    const/4 v8, 0x1

    invoke-virtual {v5, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_b0d

    :cond_ab6
    const/4 v8, 0x1

    const-string v5, "Unable to parse CEA-608 channel number from: "

    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_ac2

    :cond_ac1
    const/4 v8, 0x1

    :goto_ac2
    add-int/lit8 v1, v1, 0x1

    goto :goto_a86

    :cond_ac5
    const/4 v8, 0x1

    goto :goto_b0c

    :cond_ac7
    const/4 v8, 0x1

    const-string v2, "application/cea-708"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b0c

    const/4 v1, 0x0

    :goto_ad1
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_b0c

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk6/e;

    iget-object v5, v2, Lk6/e;->a:Ljava/lang/String;

    iget-object v2, v2, Lk6/e;->b:Ljava/lang/String;

    const-string v9, "urn:scte:dash:cc:cea-708:2015"

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b09

    if-eqz v2, :cond_b09

    sget-object v5, Lk6/d;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-eqz v9, :cond_b00

    invoke-virtual {v5, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_b0d

    :cond_b00
    const-string v5, "Unable to parse CEA-708 service block number from: "

    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b09
    add-int/lit8 v1, v1, 0x1

    goto :goto_ad1

    :cond_b0c
    :goto_b0c
    const/4 v2, -0x1

    :goto_b0d
    iput v2, v7, Lcom/google/android/exoplayer2/Format$b;->C:I

    :goto_b0f
    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v7}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    if-eqz v122, :cond_b19

    :goto_b16
    move-object/from16 v117, v122

    goto :goto_b1f

    :cond_b19
    new-instance v122, Lk6/k$e;

    invoke-direct/range {v122 .. v122}, Lk6/k$e;-><init>()V

    goto :goto_b16

    :goto_b1f
    new-instance v114, Lk6/d$a;

    invoke-virtual/range {v128 .. v128}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b30

    move-object/from16 v116, v128

    :goto_b29
    move-object/from16 v115, v1

    move-object/from16 v119, v14

    move-object/from16 v120, v15

    goto :goto_b33

    :cond_b30
    move-object/from16 v116, v36

    goto :goto_b29

    :goto_b33
    invoke-direct/range {v114 .. v120}, Lk6/d$a;-><init>(Lcom/google/android/exoplayer2/Format;Ljava/util/ArrayList;Lk6/k;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    move-object/from16 v2, v114

    move-object/from16 v1, v115

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v1

    move/from16 v14, v58

    const/4 v15, -0x1

    if-ne v14, v15, :cond_b49

    move v14, v1

    :goto_b46
    move-object/from16 v7, v134

    goto :goto_b55

    :cond_b49
    if-ne v1, v15, :cond_b4c

    goto :goto_b46

    :cond_b4c
    if-ne v14, v1, :cond_b50

    const/4 v1, 0x1

    goto :goto_b51

    :cond_b50
    const/4 v1, 0x0

    :goto_b51
    invoke-static {v1}, Ld7/a;->d(Z)V

    goto :goto_b46

    :goto_b55
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v5, v3

    move-object/from16 v71, v6

    move-object/from16 v134, v7

    move/from16 v69, v14

    move-object/from16 v53, v81

    move-object/from16 v9, v83

    move-wide/from16 v1, v99

    move-wide/from16 v6, v105

    move-object/from16 v8, v133

    move-object/from16 v15, v137

    move-object/from16 v13, v138

    move-object/from16 v4, v139

    move-object/from16 v14, v144

    const/4 v3, -0x1

    const/16 v141, 0x1

    goto/16 :goto_d18

    :cond_b76
    move-object/from16 v78, v3

    move-wide/from16 v105, v6

    move-object/from16 v119, v14

    move/from16 v14, v58

    move-object/from16 v3, v59

    const/16 v141, 0x1

    move/from16 v125, v2

    move-object v5, v3

    move-object/from16 v104, v4

    move-object/from16 v92, v8

    move-object/from16 v120, v15

    move-object/from16 v117, v54

    move-object/from16 v114, v73

    move-object/from16 v15, v78

    move-object/from16 v89, v80

    move-wide/from16 v6, v81

    move-wide/from16 v2, v87

    move-object/from16 v109, v93

    move-wide/from16 v58, v105

    move-object/from16 v115, v118

    move-object/from16 v4, v126

    move-object/from16 v8, v127

    move-object/from16 v54, v131

    move-object/from16 v105, v132

    move-object/from16 v84, v133

    move-object/from16 v88, v134

    move/from16 v124, v135

    move-object/from16 v78, v136

    move-object/from16 v73, v139

    move-object/from16 v107, v140

    move/from16 v87, v142

    move-object/from16 v60, v144

    move-wide/from16 v81, v11

    move-object/from16 v106, v13

    move/from16 v118, v14

    move-object/from16 v14, v36

    move-object/from16 v36, v38

    move/from16 v93, v45

    move-object/from16 v11, v53

    move-object/from16 v80, v70

    move-object/from16 v13, v128

    move-object/from16 v53, v130

    move-object v12, v10

    move-object/from16 v10, v71

    move-wide/from16 v70, v41

    move-wide/from16 v41, v102

    move-object/from16 v103, v1

    move-object/from16 v102, v9

    move-object/from16 v9, v85

    move-object/from16 v1, v86

    move-object/from16 v86, v137

    move-object/from16 v85, v138

    goto/16 :goto_60a

    :cond_bde
    move-object/from16 v132, v3

    move-object/from16 v126, v4

    move-object v3, v5

    move-object/from16 v127, v8

    move-object v1, v14

    move-object/from16 v121, v15

    move-object/from16 v38, v36

    move-wide/from16 v102, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-wide/from16 v105, v58

    move-object/from16 v144, v60

    move-wide/from16 v41, v70

    move-object/from16 v139, v73

    move-object/from16 v136, v78

    move-object/from16 v133, v84

    move-object/from16 v138, v85

    move-object/from16 v2, v86

    move-object/from16 v123, v87

    move/from16 v113, v89

    move-object/from16 v70, v90

    move-object/from16 v140, v92

    const/4 v15, -0x1

    const/16 v141, 0x1

    move v14, v6

    move-object/from16 v54, v7

    move-object/from16 v85, v9

    move-object v6, v10

    move-object/from16 v53, v11

    move-object/from16 v73, v13

    move-wide/from16 v11, v81

    move-object/from16 v7, v88

    invoke-static {v0, v2}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c40

    move-object/from16 v1, v94

    check-cast v1, Lk6/k$e;

    invoke-static {v0, v1}, Lk6/d;->q(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$e;)Lk6/k$e;

    move-result-object v94

    move-object v15, v2

    move-object v5, v3

    move-object/from16 v71, v6

    move-object/from16 v134, v7

    move/from16 v69, v14

    move-object/from16 v9, v83

    move-wide/from16 v1, v99

    move-wide/from16 v6, v105

    move-object/from16 v8, v133

    move-object/from16 v13, v138

    :goto_c39
    move-object/from16 v4, v139

    move-object/from16 v14, v144

    :goto_c3d
    const/4 v3, -0x1

    goto/16 :goto_d18

    :cond_c40
    move-object/from16 v13, v138

    invoke-static {v0, v13}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c78

    move-wide/from16 v4, v95

    invoke-static {v0, v4, v5}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v8

    move-object/from16 v1, v94

    check-cast v1, Lk6/k$b;

    move-object/from16 v86, v2

    move-object/from16 v59, v3

    move-object/from16 v71, v6

    move-object/from16 v88, v7

    move-wide v10, v11

    move-wide/from16 v6, v99

    move-wide/from16 v2, v102

    move-wide/from16 v4, v105

    invoke-static/range {v0 .. v11}, Lk6/d;->r(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$b;JJJJJ)Lk6/k$b;

    move-result-object v94

    move-wide v11, v10

    move-wide v6, v4

    move-wide/from16 v95, v8

    move/from16 v69, v14

    move-object/from16 v5, v59

    move-object/from16 v9, v83

    move-object/from16 v15, v86

    move-object/from16 v134, v88

    move-wide/from16 v1, v99

    move-object/from16 v8, v133

    goto :goto_c39

    :cond_c78
    move-object/from16 v86, v2

    move-object/from16 v59, v3

    move-object/from16 v71, v6

    move-object/from16 v88, v7

    move-wide/from16 v4, v95

    move-wide/from16 v2, v102

    move-wide/from16 v6, v105

    move-object/from16 v8, v144

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_cba

    invoke-static {v0, v4, v5}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v9

    move-object/from16 v1, v94

    check-cast v1, Lk6/k$c;

    move-wide v3, v2

    move-wide v5, v6

    move/from16 v118, v14

    move-object/from16 v2, v73

    move-object/from16 v15, v86

    move-object/from16 v134, v88

    move-object v14, v8

    move-wide/from16 v7, v99

    invoke-static/range {v0 .. v12}, Lk6/d;->s(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$c;Ljava/util/List;JJJJJ)Lk6/k$c;

    move-result-object v94

    move-wide v2, v3

    move-wide v6, v5

    move-wide/from16 v102, v2

    move-wide/from16 v95, v9

    move-object/from16 v5, v59

    move-object/from16 v9, v83

    move-wide/from16 v1, v99

    move/from16 v69, v118

    move-object/from16 v8, v133

    :goto_cb7
    move-object/from16 v4, v139

    goto :goto_c3d

    :cond_cba
    move/from16 v118, v14

    move-object/from16 v15, v86

    move-object/from16 v134, v88

    move-object v14, v8

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_cd3

    invoke-static {v0, v1}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    move-result-object v1

    move-object/from16 v8, v133

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v102, v2

    goto :goto_d11

    :cond_cd3
    move-object/from16 v8, v133

    const-string v1, "Label"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d05

    move-object/from16 v9, v61

    :goto_cdf
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v10

    move-wide/from16 v102, v2

    const/4 v2, 0x4

    if-ne v10, v2, :cond_cf0

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v9

    goto :goto_cf3

    :cond_cf0
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_cf3
    invoke-static {v0, v1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d02

    move-wide/from16 v95, v4

    move-object/from16 v5, v59

    :goto_cfd
    move-wide/from16 v1, v99

    move/from16 v69, v118

    goto :goto_cb7

    :cond_d02
    move-wide/from16 v2, v102

    goto :goto_cdf

    :cond_d05
    move-wide/from16 v102, v2

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_d11

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :cond_d11
    :goto_d11
    move-wide/from16 v95, v4

    move-object/from16 v5, v59

    move-object/from16 v9, v83

    goto :goto_cfd

    :goto_d18
    invoke-static {v0, v4}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_e2a

    invoke-virtual/range {v54 .. v54}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d3c

    move-object/from16 v10, v54

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_d39

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    move-object/from16 v3, v132

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d3f

    :cond_d39
    move-object/from16 v3, v132

    goto :goto_d3f

    :cond_d3c
    move-object/from16 v3, v132

    const/4 v1, 0x0

    :goto_d3f
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual/range {v134 .. v134}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    :goto_d49
    invoke-virtual/range {v134 .. v134}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_e0e

    move-object/from16 v5, v134

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lk6/d$a;

    iget-object v13, v10, Lk6/d$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v13}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v13

    if-eqz v9, :cond_d61

    iput-object v9, v13, Lcom/google/android/exoplayer2/Format$b;->b:Ljava/lang/String;

    :cond_d61
    iget-object v14, v10, Lk6/d$a;->d:Ljava/lang/String;

    if-nez v14, :cond_d67

    move-object/from16 v14, v67

    :cond_d67
    iget-object v15, v10, Lk6/d$a;->e:Ljava/util/ArrayList;

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v36

    if-nez v36, :cond_dcf

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v36

    add-int/lit8 v36, v36, -0x1

    move/from16 v1, v36

    :goto_d7a
    if-ltz v1, :cond_dc1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v36

    move-object/from16 v105, v3

    move-object/from16 v3, v36

    check-cast v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    move/from16 v36, v4

    iget-object v4, v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->e:[B

    if-eqz v4, :cond_d8f

    move-object/from16 v88, v5

    goto :goto_db8

    :cond_d8f
    move-object/from16 v88, v5

    const/4 v4, 0x0

    :goto_d92
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_db8

    invoke-virtual {v15, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    move/from16 v45, v4

    iget-object v4, v5, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->e:[B

    if-eqz v4, :cond_db5

    iget-object v4, v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->e:[B

    if-eqz v4, :cond_da9

    goto :goto_db5

    :cond_da9
    iget-object v4, v3, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->b:Ljava/util/UUID;

    invoke-virtual {v5, v4}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;->a(Ljava/util/UUID;)Z

    move-result v4

    if-eqz v4, :cond_db5

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_db8

    :cond_db5
    :goto_db5
    add-int/lit8 v4, v45, 0x1

    goto :goto_d92

    :cond_db8
    :goto_db8
    add-int/lit8 v1, v1, -0x1

    move/from16 v4, v36

    move-object/from16 v5, v88

    move-object/from16 v3, v105

    goto :goto_d7a

    :cond_dc1
    move-object/from16 v105, v3

    move/from16 v36, v4

    move-object/from16 v88, v5

    new-instance v1, Lcom/google/android/exoplayer2/drm/DrmInitData;

    invoke-direct {v1, v14, v15}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    iput-object v1, v13, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    goto :goto_dd5

    :cond_dcf
    move-object/from16 v105, v3

    move/from16 v36, v4

    move-object/from16 v88, v5

    :goto_dd5
    iget-object v1, v10, Lk6/d$a;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v13}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v4, v10, Lk6/d$a;->b:Lq9/r;

    iget-object v5, v10, Lk6/d$a;->c:Lk6/k;

    instance-of v10, v5, Lk6/k$e;

    if-eqz v10, :cond_def

    new-instance v10, Lk6/j$b;

    check-cast v5, Lk6/k$e;

    invoke-direct {v10, v3, v4, v5, v1}, Lk6/j$b;-><init>(Lcom/google/android/exoplayer2/Format;Lq9/r;Lk6/k$e;Ljava/util/ArrayList;)V

    goto :goto_dfa

    :cond_def
    instance-of v10, v5, Lk6/k$a;

    if-eqz v10, :cond_e06

    new-instance v10, Lk6/j$a;

    check-cast v5, Lk6/k$a;

    invoke-direct {v10, v3, v4, v5, v1}, Lk6/j$a;-><init>(Lcom/google/android/exoplayer2/Format;Lq9/r;Lk6/k$a;Ljava/util/ArrayList;)V

    :goto_dfa
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v36, 0x1

    move-object/from16 v134, v88

    move-object/from16 v3, v105

    const/4 v1, 0x0

    goto/16 :goto_d49

    :cond_e06
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "segmentBase must be of type SingleSegmentBase or MultiSegmentBase"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e0e
    new-instance v67, Lk6/a;

    move-object/from16 v70, v2

    move-object/from16 v72, v121

    invoke-direct/range {v67 .. v73}, Lk6/a;-><init>(IILjava/util/ArrayList;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    move-object/from16 v2, v67

    move-object/from16 v1, v130

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v70, v41

    move-wide/from16 v2, v102

    move-object/from16 v78, v136

    move-object/from16 v107, v140

    const/16 v129, 0x0

    goto/16 :goto_110e

    :cond_e2a
    const/16 v129, 0x0

    move-wide/from16 v58, v6

    move-object/from16 v84, v8

    move-object/from16 v83, v9

    move-wide/from16 v81, v11

    move-object/from16 v60, v14

    move-object/from16 v86, v15

    move-object/from16 v36, v38

    move-object/from16 v11, v53

    move-object/from16 v7, v54

    move/from16 v6, v69

    move-object/from16 v90, v70

    move-object/from16 v10, v71

    move-object/from16 v9, v85

    move-object/from16 v12, v98

    move-object/from16 v14, v101

    move/from16 v89, v113

    move-object/from16 v15, v121

    move-object/from16 v87, v123

    move-object/from16 v8, v127

    move-object/from16 v53, v130

    move-object/from16 v54, v131

    move-object/from16 v3, v132

    move-object/from16 v88, v134

    move-object/from16 v78, v136

    move-object/from16 v92, v140

    move-object/from16 v85, v13

    move-wide/from16 v70, v41

    move-object/from16 v13, v73

    move-wide/from16 v41, v102

    move-object/from16 v73, v4

    move-object/from16 v4, v126

    goto/16 :goto_3a2

    :cond_e6c
    move-object/from16 v38, v15

    move-object v15, v13

    move-object/from16 v13, v38

    move-object/from16 v140, v1

    move-object/from16 v65, v2

    move-wide/from16 v75, v6

    move-object/from16 v127, v8

    move-object/from16 v136, v9

    move-object/from16 v101, v14

    move-object/from16 v38, v36

    move-wide/from16 v102, v41

    move-object/from16 v130, v53

    move-object/from16 v131, v54

    move-wide/from16 v6, v58

    const/16 v129, 0x0

    const/16 v141, 0x1

    move-wide/from16 v41, v3

    move-object v14, v12

    move-wide v11, v10

    const-string v1, "EventStream"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1083

    move-object/from16 v2, v136

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_ea5

    move-object/from16 v67, v61

    :goto_ea2
    move-object/from16 v4, v63

    goto :goto_ea8

    :cond_ea5
    move-object/from16 v67, v4

    goto :goto_ea2

    :goto_ea8
    invoke-interface {v0, v3, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_eb1

    move-object/from16 v68, v61

    goto :goto_eb3

    :cond_eb1
    move-object/from16 v68, v5

    :goto_eb3
    const-string v5, "timescale"

    invoke-interface {v0, v3, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_ec0

    const-wide/16 v8, 0x1

    :goto_ebd
    move-wide/from16 v73, v8

    goto :goto_ec5

    :cond_ec0
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    goto :goto_ebd

    :goto_ec5
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/io/ByteArrayOutputStream;

    const/16 v8, 0x200

    invoke-direct {v5, v8}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    :goto_ed1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v8, "Event"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1012

    move-object/from16 v10, v140

    const/4 v9, 0x0

    invoke-interface {v0, v9, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_eea

    move-wide/from16 v13, v26

    :goto_ee7
    move-object/from16 v15, v62

    goto :goto_eef

    :cond_eea
    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    goto :goto_ee7

    :goto_eef
    invoke-interface {v0, v9, v15}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v36

    if-nez v36, :cond_efd

    const-wide v69, -0x7fffffffffffffffL    # -4.9E-324

    :goto_efa
    move-object/from16 v78, v2

    goto :goto_f04

    :cond_efd
    invoke-static/range {v36 .. v36}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v45

    move-wide/from16 v69, v45

    goto :goto_efa

    :goto_f04
    const-string v2, "presentationTime"

    invoke-interface {v0, v9, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f0f

    move-wide/from16 v45, v26

    goto :goto_f13

    :cond_f0f
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v45

    :goto_f13
    const-wide/16 v71, 0x3e8

    invoke-static/range {v69 .. v74}, Ld7/j0;->K(JJJ)J

    move-result-wide v53

    const-wide/32 v71, 0xf4240

    move-wide/from16 v69, v45

    invoke-static/range {v69 .. v74}, Ld7/j0;->K(JJJ)J

    move-result-wide v58

    move-wide/from16 v60, v73

    const-string v2, "messageData"

    invoke-interface {v0, v9, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f2d

    const/4 v2, 0x0

    :cond_f2d
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->reset()V

    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v9

    sget-object v36, Lp9/c;->c:Ljava/nio/charset/Charset;

    move-object/from16 v63, v4

    invoke-virtual/range {v36 .. v36}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v5, v4}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    :goto_f42
    invoke-static {v0, v8}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_fe0

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    packed-switch v4, :pswitch_data_122c

    :goto_f4f
    move-object/from16 v36, v5

    :cond_f51
    :goto_f51
    move-wide/from16 v105, v6

    goto/16 :goto_fd7

    :pswitch_f55
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->docdecl(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f5d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->comment(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f65
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->processingInstruction(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f6d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->ignorableWhitespace(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f75
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->entityRef(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f7d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->cdsect(Ljava/lang/String;)V

    goto :goto_f4f

    :pswitch_f85
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v9, v4}, Lorg/xmlpull/v1/XmlSerializer;->text(Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_f4f

    :pswitch_f8d
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v36, v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v9, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    goto :goto_f51

    :pswitch_f9b
    move-object/from16 v36, v5

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getNamespace()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v9, v4, v5}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v4, 0x0

    :goto_fa9
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v5

    if-ge v4, v5, :cond_f51

    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object v5

    move-wide/from16 v105, v6

    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v9, v5, v6, v7}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v6, v105

    goto :goto_fa9

    :pswitch_fc5
    move-object/from16 v36, v5

    move-wide/from16 v105, v6

    invoke-interface {v9}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    goto :goto_fd7

    :pswitch_fcd
    move-object/from16 v36, v5

    move-wide/from16 v105, v6

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    invoke-interface {v9, v5, v4}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    :goto_fd7
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    move-object/from16 v5, v36

    move-wide/from16 v6, v105

    goto/16 :goto_f42

    :cond_fe0
    move-object/from16 v36, v5

    move-wide/from16 v105, v6

    invoke-interface {v9}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    invoke-virtual/range {v36 .. v36}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-static/range {v58 .. v59}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    if-nez v2, :cond_ff4

    :goto_ff1
    move-object/from16 v73, v4

    goto :goto_ffb

    :cond_ff4
    sget-object v4, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    goto :goto_ff1

    :goto_ffb
    new-instance v66, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    move-wide/from16 v71, v13

    move-wide/from16 v69, v53

    invoke-direct/range {v66 .. v73}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;-><init>(Ljava/lang/String;Ljava/lang/String;JJ[B)V

    move-object/from16 v6, v66

    move-object/from16 v4, v67

    move-object/from16 v2, v68

    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1027

    :cond_1012
    move-object/from16 v78, v2

    move-object/from16 v63, v4

    move-object/from16 v36, v5

    move-wide/from16 v105, v6

    move-object/from16 v15, v62

    move-object/from16 v4, v67

    move-object/from16 v2, v68

    move-wide/from16 v60, v73

    move-object/from16 v10, v140

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_1027
    invoke-static {v0, v1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_106f

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [J

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v5, v5, [Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    const/4 v6, 0x0

    :goto_103a
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_1059

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v8, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    aput-wide v8, v1, v6

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    aput-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_103a

    :cond_1059
    new-instance v3, Lk6/f;

    invoke-direct {v3, v4, v2, v1, v5}, Lk6/f;-><init>(Ljava/lang/String;Ljava/lang/String;[J[Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;)V

    move-object/from16 v5, v131

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v107, v10

    move-object/from16 v62, v15

    move-wide/from16 v70, v41

    move-wide/from16 v2, v102

    move-wide/from16 v6, v105

    goto/16 :goto_110e

    :cond_106f
    move-object/from16 v68, v2

    move-object/from16 v67, v4

    move-object/from16 v140, v10

    move-object/from16 v62, v15

    move-object/from16 v5, v36

    move-wide/from16 v73, v60

    move-object/from16 v4, v63

    move-object/from16 v2, v78

    move-wide/from16 v6, v105

    goto/16 :goto_ed1

    :cond_1083
    move-wide/from16 v105, v6

    move-object/from16 v5, v131

    move-object/from16 v78, v136

    move-object/from16 v10, v140

    invoke-static {v0, v15}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10a4

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lk6/d;->q(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$e;)Lk6/k$e;

    move-result-object v49

    move-object/from16 v1, p1

    move-object/from16 v131, v5

    move-object/from16 v107, v10

    move-wide/from16 v70, v41

    move-wide/from16 v2, v102

    move-wide/from16 v6, v105

    goto/16 :goto_1115

    :cond_10a4
    invoke-static {v0, v13}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10d0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v0, v1, v2}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v8

    move-wide/from16 v39, v1

    const/4 v1, 0x0

    move-object/from16 v131, v5

    move-object/from16 v107, v10

    move-wide v10, v11

    move-wide/from16 v12, v39

    move-wide/from16 v6, v41

    move-wide/from16 v2, v102

    move-wide/from16 v4, v105

    invoke-static/range {v0 .. v11}, Lk6/d;->r(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$b;JJJJJ)Lk6/k$b;

    move-result-object v49

    move-wide/from16 v70, v6

    move-object/from16 v1, p1

    move-wide v6, v4

    move-wide/from16 v55, v8

    goto/16 :goto_2b5

    :cond_10d0
    move-object/from16 v131, v5

    move-object/from16 v107, v10

    move-wide v10, v11

    move-wide/from16 v70, v41

    move-wide/from16 v2, v102

    move-wide/from16 v6, v105

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {v0, v14}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1102

    move-wide/from16 v81, v10

    invoke-static {v0, v12, v13}, Lk6/d;->f(Lorg/xmlpull/v1/XmlPullParser;J)J

    move-result-wide v9

    sget-object v1, Lq9/r;->b:Lq9/r$b;

    move-wide v3, v2

    sget-object v2, Lq9/l0;->e:Lq9/l0;

    const/4 v1, 0x0

    move-wide v5, v6

    move-wide/from16 v7, v70

    move-wide/from16 v11, v81

    invoke-static/range {v0 .. v12}, Lk6/d;->s(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$c;Ljava/util/List;JJJJJ)Lk6/k$c;

    move-result-object v49

    move-wide v2, v3

    move-wide v6, v5

    move-object/from16 v1, p1

    move-wide/from16 v55, v9

    goto :goto_1115

    :cond_1102
    move-wide v11, v10

    const-string v1, "AssetIdentifier"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1111

    invoke-static {v0, v1}, Lk6/d;->j(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Lk6/e;

    :goto_110e
    move-object/from16 v1, p1

    goto :goto_1115

    :cond_1111
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_110e

    :goto_1115
    invoke-static {v0, v1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1182

    new-instance v49, Lk6/g;

    move-object/from16 v53, v130

    move-object/from16 v54, v131

    invoke-direct/range {v49 .. v54}, Lk6/g;-><init>(Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/List;)V

    move-object/from16 v1, v49

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lk6/g;

    iget-wide v3, v2, Lk6/g;->b:J

    const-wide v39, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v3, v39

    if-nez v5, :cond_115e

    if-eqz v23, :cond_1146

    move-object/from16 v4, v38

    move-wide/from16 v6, v75

    const/16 v32, 0x1

    goto :goto_117f

    :cond_1146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unable to determine start of period "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v38 .. v38}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_115e
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide v39, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v3, v39

    if-nez v1, :cond_1177

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    :goto_1174
    move-object/from16 v4, v38

    goto :goto_117c

    :cond_1177
    iget-wide v5, v2, Lk6/g;->b:J

    add-long/2addr v5, v3

    move-wide v6, v5

    goto :goto_1174

    :goto_117c
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_117f
    move-wide/from16 v1, v47

    goto :goto_11b9

    :cond_1182
    move-object/from16 p1, v1

    move-wide/from16 v41, v2

    move-wide/from16 v58, v6

    move-wide v10, v11

    move-object/from16 v36, v38

    move-object/from16 v13, v62

    move-object/from16 v15, v63

    move-object/from16 v12, v64

    move-object/from16 v2, v65

    move-wide/from16 v3, v70

    move-wide/from16 v6, v75

    move-object/from16 v9, v78

    move-object/from16 v14, v101

    move-object/from16 v1, v107

    move-object/from16 v8, v127

    move-object/from16 v53, v130

    move-object/from16 v54, v131

    goto/16 :goto_279

    :cond_11a5
    move-object/from16 v43, v3

    move-object/from16 v44, v5

    move-wide/from16 v75, v6

    move-wide v11, v10

    move-object/from16 v4, v36

    const/16 v129, 0x0

    const/16 v141, 0x1

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    move-wide/from16 v1, v47

    move-wide/from16 v6, v75

    :goto_11b9
    const-string v3, "MPD"

    invoke-static {v0, v3}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    const-wide v39, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_11ff

    cmp-long v0, v19, v39

    if-nez v0, :cond_11d5

    cmp-long v0, v6, v39

    if-eqz v0, :cond_11d1

    if-eqz v23, :cond_11d1

    :goto_11d0
    goto :goto_11d5

    :cond_11d1
    if-eqz v0, :cond_11d7

    move-wide/from16 v19, v6

    :cond_11d5
    :goto_11d5
    const/4 v3, 0x0

    goto :goto_11e2

    :cond_11d7
    if-eqz v23, :cond_11da

    goto :goto_11d0

    :cond_11da
    const-string v0, "Unable to determine duration of static manifest."

    const/4 v3, 0x0

    invoke-static {v3, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :goto_11e2
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11f8

    new-instance v16, Lk6/c;

    move-object/from16 v36, v4

    move-wide/from16 v26, v11

    move-object/from16 v32, v33

    move-object/from16 v33, v34

    move-object/from16 v34, v37

    invoke-direct/range {v16 .. v36}, Lk6/c;-><init>(JJJZJJJJLk6/h;Lg4/k;Lk6/l;Landroid/net/Uri;Ljava/util/ArrayList;)V

    return-object v16

    :cond_11f8
    const-string v0, "No periods found."

    invoke-static {v3, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_11ff
    move-object/from16 v36, v4

    move-wide v10, v11

    move-wide/from16 v14, v39

    move-object/from16 v3, v43

    move-object/from16 v5, v44

    const/4 v4, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto/16 :goto_95

    nop

    :pswitch_data_120e
    .packed-switch 0x31
        :pswitch_a01
        :pswitch_9f6
        :pswitch_9eb
        :pswitch_9e0
        :pswitch_9d3
        :pswitch_9d5
    .end packed-switch

    :pswitch_data_121e
    .packed-switch 0x0
        :pswitch_a19
        :pswitch_a16
        :pswitch_a14
        :pswitch_a11
        :pswitch_a0f
    .end packed-switch

    :pswitch_data_122c
    .packed-switch 0x0
        :pswitch_fcd
        :pswitch_fc5
        :pswitch_f9b
        :pswitch_f8d
        :pswitch_f85
        :pswitch_f7d
        :pswitch_f75
        :pswitch_f6d
        :pswitch_f65
        :pswitch_f5d
        :pswitch_f55
    .end packed-switch
.end method

.method public static n(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lk6/i;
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
    new-instance v1, Lk6/i;

    invoke-direct/range {v1 .. v6}, Lk6/i;-><init>(Ljava/lang/String;JJ)V

    return-object v1
.end method

.method public static o(Ljava/lang/String;)I
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_5

    goto/16 :goto_a6

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x4

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, -0x1

    sparse-switch v1, :sswitch_data_c0

    goto/16 :goto_a3

    :sswitch_14
    const-string v1, "supplementary"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    goto/16 :goto_a3

    :cond_1e
    const/16 v6, 0xb

    goto/16 :goto_a3

    :sswitch_22
    const-string v1, "emergency"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c

    goto/16 :goto_a3

    :cond_2c
    const/16 v6, 0xa

    goto/16 :goto_a3

    :sswitch_30
    const-string v1, "commentary"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    goto/16 :goto_a3

    :cond_3a
    const/16 v6, 0x9

    goto/16 :goto_a3

    :sswitch_3e
    const-string v1, "caption"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_48

    goto/16 :goto_a3

    :cond_48
    const/16 v6, 0x8

    goto/16 :goto_a3

    :sswitch_4c
    const-string v1, "sign"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_55

    goto :goto_a3

    :cond_55
    const/4 v6, 0x7

    goto :goto_a3

    :sswitch_57
    const-string v1, "main"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_60

    goto :goto_a3

    :cond_60
    const/4 v6, 0x6

    goto :goto_a3

    :sswitch_62
    const-string v1, "dub"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6b

    goto :goto_a3

    :cond_6b
    const/4 v6, 0x5

    goto :goto_a3

    :sswitch_6d
    const-string v1, "alternate"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_76

    goto :goto_a3

    :cond_76
    const/4 v6, 0x4

    goto :goto_a3

    :sswitch_78
    const-string v1, "forced_subtitle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_81

    goto :goto_a3

    :cond_81
    const/4 v6, 0x3

    goto :goto_a3

    :sswitch_83
    const-string v1, "enhanced-audio-intelligibility"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8c

    goto :goto_a3

    :cond_8c
    const/4 v6, 0x2

    goto :goto_a3

    :sswitch_8e
    const-string v1, "description"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_97

    goto :goto_a3

    :cond_97
    const/4 v6, 0x1

    goto :goto_a3

    :sswitch_99
    const-string v1, "subtitle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a2

    goto :goto_a3

    :cond_a2
    const/4 v6, 0x0

    :goto_a3
    packed-switch v6, :pswitch_data_f2

    :goto_a6
    return v0

    :pswitch_a7
    return v3

    :pswitch_a8
    const/16 p0, 0x20

    return p0

    :pswitch_ab
    return v2

    :pswitch_ac
    const/16 p0, 0x40

    return p0

    :pswitch_af
    const/16 p0, 0x100

    return p0

    :pswitch_b2
    return v5

    :pswitch_b3
    const/16 p0, 0x10

    return p0

    :pswitch_b6
    return v4

    :pswitch_b7
    const/16 p0, 0x800

    return p0

    :pswitch_ba
    const/16 p0, 0x200

    return p0

    :pswitch_bd
    const/16 p0, 0x80

    return p0

    :sswitch_data_c0
    .sparse-switch
        -0x7ad0b3e8 -> :sswitch_99
        -0x66ca7c04 -> :sswitch_8e
        -0x5e3a5c50 -> :sswitch_83
        -0x5dde3142 -> :sswitch_78
        -0x53ecbf86 -> :sswitch_6d
        0x185f1 -> :sswitch_62
        0x3305b9 -> :sswitch_57
        0x35ddbd -> :sswitch_4c
        0x20ef99e6 -> :sswitch_3e
        0x3597fba9 -> :sswitch_30
        0x6118c591 -> :sswitch_22
        0x6e96bb0f -> :sswitch_14
    .end sparse-switch

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_bd
        :pswitch_b6
        :pswitch_b3
        :pswitch_b2
        :pswitch_af
        :pswitch_ac
        :pswitch_ab
        :pswitch_a8
        :pswitch_a7
    .end packed-switch
.end method

.method public static p(Ljava/util/ArrayList;)I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1d

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk6/e;

    const-string v3, "http://dashif.org/guidelines/trickmode"

    iget-object v2, v2, Lk6/e;->a:Ljava/lang/String;

    invoke-static {v3, v2}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/16 v1, 0x4000

    :cond_1a
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1d
    return v1
.end method

.method public static q(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$e;)Lk6/k$e;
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

    iget-wide v4, v1, Lk6/k;->b:J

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

    iget-wide v7, v1, Lk6/k;->c:J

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
    if-eqz v1, :cond_38

    iget-wide v7, v1, Lk6/k$e;->d:J

    goto :goto_39

    :cond_38
    move-wide v7, v4

    :goto_39
    if-eqz v1, :cond_3d

    iget-wide v4, v1, Lk6/k$e;->e:J

    :cond_3d
    const-string v13, "indexRange"

    invoke-interface {v0, v6, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_5b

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

    add-long/2addr v4, v2

    :cond_5b
    move-wide v15, v4

    move-wide v13, v7

    if-eqz v1, :cond_61

    iget-object v6, v1, Lk6/k;->a:Lk6/i;

    :cond_61
    :goto_61
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v1, "Initialization"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_76

    const-string v1, "sourceURL"

    const-string v2, "range"

    invoke-static {v0, v1, v2}, Lk6/d;->n(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lk6/i;

    move-result-object v6

    :goto_74
    move-object v8, v6

    goto :goto_7a

    :cond_76
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_74

    :goto_7a
    const-string v1, "SegmentBase"

    invoke-static {v0, v1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_88

    new-instance v7, Lk6/k$e;

    invoke-direct/range {v7 .. v16}, Lk6/k$e;-><init>(Lk6/i;JJJJ)V

    return-object v7

    :cond_88
    move-object v6, v8

    goto :goto_61
.end method

.method public static r(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$b;JJJJJ)Lk6/k$b;
    .registers 37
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

    iget-wide v4, v1, Lk6/k;->b:J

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
    if-eqz v1, :cond_21

    iget-wide v4, v1, Lk6/k;->c:J

    goto :goto_23

    :cond_21
    const-wide/16 v4, 0x0

    :goto_23
    const-string v7, "presentationTimeOffset"

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2d

    :goto_2b
    move-wide v11, v4

    goto :goto_32

    :cond_2d
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_2b

    :goto_32
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_3c

    iget-wide v7, v1, Lk6/k$a;->e:J

    goto :goto_3d

    :cond_3c
    move-wide v7, v4

    :goto_3d
    const-string v13, "duration"

    invoke-interface {v0, v6, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_47

    :goto_45
    move-wide v15, v7

    goto :goto_4c

    :cond_47
    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    goto :goto_45

    :goto_4c
    if-eqz v1, :cond_50

    iget-wide v2, v1, Lk6/k$a;->d:J

    :cond_50
    const-string v7, "startNumber"

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_5a

    :goto_58
    move-wide v13, v2

    goto :goto_5f

    :cond_5a
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_58

    :goto_5f
    cmp-long v2, p8, v4

    if-nez v2, :cond_66

    move-wide/from16 v2, p6

    goto :goto_68

    :cond_66
    move-wide/from16 v2, p8

    :goto_68
    const-wide v7, 0x7fffffffffffffffL

    cmp-long v17, v2, v7

    if-nez v17, :cond_74

    move-wide/from16 v18, v4

    goto :goto_76

    :cond_74
    move-wide/from16 v18, v2

    :goto_76
    move-object v2, v6

    move-object v3, v2

    :cond_78
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v4, "Initialization"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8e

    const-string v2, "sourceURL"

    const-string v4, "range"

    invoke-static {v0, v2, v4}, Lk6/d;->n(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lk6/i;

    move-result-object v2

    move-wide/from16 v4, p4

    goto :goto_bd

    :cond_8e
    const-string v4, "SegmentTimeline"

    invoke-static {v0, v4}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9d

    move-wide/from16 v4, p4

    invoke-static {v0, v9, v10, v4, v5}, Lk6/d;->t(Lorg/xmlpull/v1/XmlPullParser;JJ)Ljava/util/ArrayList;

    move-result-object v3

    goto :goto_bd

    :cond_9d
    move-wide/from16 v4, p4

    const-string v7, "SegmentURL"

    invoke-static {v0, v7}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ba

    if-nez v6, :cond_ae

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :cond_ae
    const-string v7, "media"

    const-string v8, "mediaRange"

    invoke-static {v0, v7, v8}, Lk6/d;->n(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lk6/i;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_bd

    :cond_ba
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_bd
    const-string v7, "SegmentList"

    invoke-static {v0, v7}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_78

    if-eqz v1, :cond_d6

    if-eqz v2, :cond_ca

    goto :goto_cc

    :cond_ca
    iget-object v2, v1, Lk6/k;->a:Lk6/i;

    :goto_cc
    if-eqz v3, :cond_cf

    goto :goto_d1

    :cond_cf
    iget-object v3, v1, Lk6/k$a;->f:Ljava/util/List;

    :goto_d1
    if-eqz v6, :cond_d4

    goto :goto_d6

    :cond_d4
    iget-object v6, v1, Lk6/k$b;->j:Ljava/util/List;

    :cond_d6
    :goto_d6
    move-object v8, v2

    move-object/from16 v17, v3

    move-object/from16 v20, v6

    new-instance v7, Lk6/k$b;

    invoke-static/range {p10 .. p11}, Lc5/f;->b(J)J

    move-result-wide v21

    invoke-static/range {p2 .. p3}, Lc5/f;->b(J)J

    move-result-wide v23

    invoke-direct/range {v7 .. v24}, Lk6/k$b;-><init>(Lk6/i;JJJJLjava/util/List;JLjava/util/List;JJ)V

    return-object v7
.end method

.method public static s(Lorg/xmlpull/v1/XmlPullParser;Lk6/k$c;Ljava/util/List;JJJJJ)Lk6/k$c;
    .registers 41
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

    iget-wide v4, v1, Lk6/k;->b:J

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
    if-eqz v1, :cond_21

    iget-wide v4, v1, Lk6/k;->c:J

    goto :goto_23

    :cond_21
    const-wide/16 v4, 0x0

    :goto_23
    const-string v7, "presentationTimeOffset"

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_2d

    :goto_2b
    move-wide v11, v4

    goto :goto_32

    :cond_2d
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    goto :goto_2b

    :goto_32
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v1, :cond_3c

    iget-wide v7, v1, Lk6/k$a;->e:J

    goto :goto_3d

    :cond_3c
    move-wide v7, v4

    :goto_3d
    const-string v13, "duration"

    invoke-interface {v0, v6, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_48

    :goto_45
    move-wide/from16 v17, v7

    goto :goto_4d

    :cond_48
    invoke-static {v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    goto :goto_45

    :goto_4d
    if-eqz v1, :cond_51

    iget-wide v2, v1, Lk6/k$a;->d:J

    :cond_51
    const-string v7, "startNumber"

    invoke-interface {v0, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_5b

    :goto_59
    move-wide v13, v2

    goto :goto_60

    :cond_5b
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_59

    :goto_60
    const/4 v2, 0x0

    :goto_61
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_84

    move-object/from16 v3, p2

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lk6/e;

    const-string v8, "http://dashif.org/guidelines/last-segment-number"

    iget-object v15, v7, Lk6/e;->a:Ljava/lang/String;

    invoke-static {v8, v15}, Lcd/f;->j(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_81

    iget-object v2, v7, Lk6/e;->b:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    :goto_7f
    move-wide v15, v2

    goto :goto_87

    :cond_81
    add-int/lit8 v2, v2, 0x1

    goto :goto_61

    :cond_84
    const-wide/16 v2, -0x1

    goto :goto_7f

    :goto_87
    cmp-long v2, p9, v4

    if-nez v2, :cond_8e

    move-wide/from16 v2, p7

    goto :goto_90

    :cond_8e
    move-wide/from16 v2, p9

    :goto_90
    const-wide v7, 0x7fffffffffffffffL

    cmp-long v19, v2, v7

    if-nez v19, :cond_9c

    move-wide/from16 v20, v4

    goto :goto_9e

    :cond_9c
    move-wide/from16 v20, v2

    :goto_9e
    if-eqz v1, :cond_a3

    iget-object v2, v1, Lk6/k$c;->k:Lg4/j;

    goto :goto_a4

    :cond_a3
    move-object v2, v6

    :goto_a4
    const-string v3, "media"

    invoke-static {v0, v3, v2}, Lk6/d;->u(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;

    move-result-object v23

    if-eqz v1, :cond_af

    iget-object v2, v1, Lk6/k$c;->j:Lg4/j;

    goto :goto_b0

    :cond_af
    move-object v2, v6

    :goto_b0
    const-string v3, "initialization"

    invoke-static {v0, v3, v2}, Lk6/d;->u(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;

    move-result-object v22

    move-object v2, v6

    :cond_b7
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v3, "Initialization"

    invoke-static {v0, v3}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ce

    const-string v3, "sourceURL"

    const-string v4, "range"

    invoke-static {v0, v3, v4}, Lk6/d;->n(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lk6/i;

    move-result-object v3

    move-object v6, v3

    move-wide/from16 v3, p5

    goto :goto_e2

    :cond_ce
    const-string v3, "SegmentTimeline"

    invoke-static {v0, v3}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_dd

    move-wide/from16 v3, p5

    invoke-static {v0, v9, v10, v3, v4}, Lk6/d;->t(Lorg/xmlpull/v1/XmlPullParser;JJ)Ljava/util/ArrayList;

    move-result-object v2

    goto :goto_e2

    :cond_dd
    move-wide/from16 v3, p5

    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_e2
    const-string v5, "SegmentTemplate"

    invoke-static {v0, v5}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b7

    if-eqz v1, :cond_f6

    if-eqz v6, :cond_ef

    goto :goto_f1

    :cond_ef
    iget-object v6, v1, Lk6/k;->a:Lk6/i;

    :goto_f1
    if-eqz v2, :cond_f4

    goto :goto_f6

    :cond_f4
    iget-object v2, v1, Lk6/k$a;->f:Ljava/util/List;

    :cond_f6
    :goto_f6
    move-object/from16 v19, v2

    move-object v8, v6

    new-instance v7, Lk6/k$c;

    invoke-static/range {p11 .. p12}, Lc5/f;->b(J)J

    move-result-wide v24

    invoke-static/range {p3 .. p4}, Lc5/f;->b(J)J

    move-result-wide v26

    invoke-direct/range {v7 .. v27}, Lk6/k$c;-><init>(Lk6/i;JJJJJLjava/util/List;JLg4/j;Lg4/j;JJ)V

    return-object v7
.end method

.method public static t(Lorg/xmlpull/v1/XmlPullParser;JJ)Ljava/util/ArrayList;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v2, 0x0

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v11, 0x0

    move-wide v5, v9

    const/4 v4, 0x0

    const/4 v7, 0x0

    :cond_12
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v8, "S"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5c

    const-string v8, "t"

    const/4 v12, 0x0

    invoke-interface {v0, v12, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_28

    move-wide v13, v9

    goto :goto_2c

    :cond_28
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    :goto_2c
    if-eqz v4, :cond_36

    move-wide v4, v5

    move v6, v7

    move-wide v7, v13

    invoke-static/range {v1 .. v8}, Lk6/d;->b(Ljava/util/ArrayList;JJIJ)J

    move-result-wide v2

    goto :goto_37

    :cond_36
    move-wide v7, v13

    :goto_37
    cmp-long v4, v7, v9

    if-eqz v4, :cond_3c

    move-wide v2, v7

    :cond_3c
    const-string v4, "d"

    invoke-interface {v0, v12, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_46

    move-wide v5, v9

    goto :goto_4b

    :cond_46
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    move-wide v5, v4

    :goto_4b
    const-string v4, "r"

    invoke-interface {v0, v12, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_55

    const/4 v7, 0x0

    goto :goto_5a

    :cond_55
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v7, v4

    :goto_5a
    const/4 v4, 0x1

    goto :goto_5f

    :cond_5c
    invoke-static {v0}, Lk6/d;->c(Lorg/xmlpull/v1/XmlPullParser;)V

    :goto_5f
    const-string v8, "SegmentTimeline"

    invoke-static {v0, v8}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_12

    if-eqz v4, :cond_7c

    const-wide/16 v16, 0x3e8

    move-wide/from16 v14, p1

    move-wide/from16 v12, p3

    invoke-static/range {v12 .. v17}, Ld7/j0;->K(JJJ)J

    move-result-wide v8

    move-object v0, v1

    move-wide v1, v2

    move-wide v3, v5

    move v5, v7

    move-wide v6, v8

    invoke-static/range {v0 .. v7}, Lk6/d;->b(Ljava/util/ArrayList;JJIJ)J

    move-object v1, v0

    :cond_7c
    return-object v1
.end method

.method public static u(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Lg4/j;)Lg4/j;
    .registers 16

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_107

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

    if-ge v4, v6, :cond_101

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

    const/4 v9, 0x1

    if-eqz v7, :cond_8b

    aput v9, v0, v5

    goto/16 :goto_f8

    :cond_8b
    const-string v7, "%0"

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v8, :cond_b0

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "d"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_ab

    const-string v12, "x"

    invoke-virtual {v10, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_ab

    invoke-virtual {v10, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_ab
    invoke-virtual {v4, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_b2

    :cond_b0
    const-string v10, "%01d"

    :goto_b2
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v11, 0x2

    sparse-switch v7, :sswitch_data_108

    goto :goto_de

    :sswitch_be
    const-string v7, "Bandwidth"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c7

    goto :goto_de

    :cond_c7
    const/4 v8, 0x2

    goto :goto_de

    :sswitch_c9
    const-string v7, "Time"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d2

    goto :goto_de

    :cond_d2
    const/4 v8, 0x1

    goto :goto_de

    :sswitch_d4
    const-string v7, "Number"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_dd

    goto :goto_de

    :cond_dd
    const/4 v8, 0x0

    :goto_de
    packed-switch v8, :pswitch_data_116

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid template: "

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_ed
    const/4 v4, 0x3

    aput v4, v0, v5

    goto :goto_f6

    :pswitch_f1
    aput p2, v0, v5

    goto :goto_f6

    :pswitch_f4
    aput v11, v0, v5

    :goto_f6
    aput-object v10, v1, v5

    :goto_f8
    add-int/lit8 v5, v5, 0x1

    aput-object v3, p1, v5

    add-int/lit8 v6, v6, 0x1

    move v4, v6

    goto/16 :goto_16

    :cond_101
    new-instance p0, Lg4/j;

    invoke-direct {p0, p1, v0, v1, v5}, Lg4/j;-><init>([Ljava/lang/String;[I[Ljava/lang/String;I)V

    return-object p0

    :cond_107
    return-object p2

    :sswitch_data_108
    .sparse-switch
        -0x74423897 -> :sswitch_d4
        0x27c6ed -> :sswitch_c9
        0x246e091 -> :sswitch_be
    .end sparse-switch

    :pswitch_data_116
    .packed-switch 0x0
        :pswitch_f4
        :pswitch_f1
        :pswitch_ed
    .end packed-switch
.end method


# virtual methods
.method public bridge synthetic a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lk6/d;->d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;

    move-result-object p1

    return-object p1
.end method

.method public d(Landroid/net/Uri;Ljava/io/InputStream;)Lk6/c;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lk6/d;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    invoke-interface {v1, p2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result p2

    const/4 v2, 0x2

    if-ne p2, v2, :cond_2e

    const-string p2, "MPD"

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2e

    new-instance p2, Lk6/b;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-direct {p2, p1, p1, v2, v2}, Lk6/b;-><init>(Ljava/lang/String;Ljava/lang/String;II)V

    invoke-static {v1, p2}, Lk6/d;->m(Lorg/xmlpull/v1/XmlPullParser;Lk6/b;)Lk6/c;

    move-result-object p1

    return-object p1

    :catch_2c
    move-exception p1

    goto :goto_35

    :cond_2e
    const-string p1, "inputStream does not contain a valid media presentation description"

    invoke-static {v0, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
    :try_end_35
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_35} :catch_2c

    :goto_35
    invoke-static {p1, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

###### Class k6.d.a (k6.d$a)
.class public final Lk6/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "Lk6/b;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lk6/k;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lk6/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Ljava/util/ArrayList;Lk6/k;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk6/d$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-static {p2}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p1

    iput-object p1, p0, Lk6/d$a;->b:Lq9/r;

    iput-object p3, p0, Lk6/d$a;->c:Lk6/k;

    iput-object p4, p0, Lk6/d$a;->d:Ljava/lang/String;

    iput-object p5, p0, Lk6/d$a;->e:Ljava/util/ArrayList;

    iput-object p6, p0, Lk6/d$a;->f:Ljava/util/ArrayList;

    return-void
.end method
