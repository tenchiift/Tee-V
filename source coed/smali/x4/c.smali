###### Class x4.c (x4.c)
.class public final Lx4/c;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/f;


# static fields
.field public static final b:Ljava/util/regex/Pattern;

.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;

.field public static final f:Lx4/c$a;


# instance fields
.field public final a:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx4/c;->b:Ljava/util/regex/Pattern;

    const-string v0, "^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx4/c;->c:Ljava/util/regex/Pattern;

    const-string v0, "^(([0-9]*.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx4/c;->d:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lx4/c;->e:Ljava/util/regex/Pattern;

    new-instance v0, Lx4/c$a;

    const/high16 v1, 0x41f00000    # 30.0f

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v2}, Lx4/c$a;-><init>(IFI)V

    sput-object v0, Lx4/c;->f:Lx4/c$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_3
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lx4/c;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V
    :try_end_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static c(Lx4/e;)Lx4/e;
    .registers 1

    if-nez p0, :cond_7

    new-instance p0, Lx4/e;

    invoke-direct {p0}, Lx4/e;-><init>()V

    :cond_7
    return-object p0
.end method

.method public static d(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "tt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "head"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "body"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "div"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "p"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "span"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "br"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "style"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "styling"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "layout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "region"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "metadata"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "smpte:image"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "smpte:data"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "smpte:information"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_79

    goto :goto_7b

    :cond_79
    const/4 p0, 0x0

    return p0

    :cond_7b
    :goto_7b
    const/4 p0, 0x1

    return p0
.end method

.method public static e(Ljava/lang/String;Lx4/e;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x2

    sget-object v3, Lx4/c;->d:Ljava/util/regex/Pattern;

    const/4 v4, 0x1

    if-ne v1, v4, :cond_12

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    goto :goto_22

    :cond_12
    array-length v1, v0

    if-ne v1, v2, :cond_8d

    aget-object v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v1, "TtmlParser"

    const-string v3, "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first."

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_22
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v3, "\'."

    if-eqz v1, :cond_81

    const/4 p0, 0x3

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, -0x1

    sparse-switch v5, :sswitch_data_a2

    goto :goto_5b

    :sswitch_3b
    const-string v5, "px"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_44

    goto :goto_5b

    :cond_44
    const/4 v6, 0x2

    goto :goto_5b

    :sswitch_46
    const-string v5, "em"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4f

    goto :goto_5b

    :cond_4f
    const/4 v6, 0x1

    goto :goto_5b

    :sswitch_51
    const-string v5, "%"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5a

    goto :goto_5b

    :cond_5a
    const/4 v6, 0x0

    :goto_5b
    packed-switch v6, :pswitch_data_b0

    new-instance p0, Lc4/b0;

    const-string p1, "Invalid unit for fontSize: \'"

    invoke-static {p1, v1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_6a
    iput v4, p1, Lx4/e;->j:I

    goto :goto_72

    :pswitch_6d
    iput v2, p1, Lx4/e;->j:I

    goto :goto_72

    :pswitch_70
    iput p0, p1, Lx4/e;->j:I

    :goto_72
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    iput p0, p1, Lx4/e;->k:F

    return-void

    :cond_81
    new-instance p1, Lc4/b0;

    const-string v0, "Invalid expression for fontSize: \'"

    invoke-static {v0, p0, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    new-instance p0, Lc4/b0;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid number of entries for fontSize: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v0

    const-string v1, "."

    invoke-static {p1, v0, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :sswitch_data_a2
    .sparse-switch
        0x25 -> :sswitch_51
        0xca8 -> :sswitch_46
        0xe08 -> :sswitch_3b
    .end sparse-switch

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_70
        :pswitch_6d
        :pswitch_6a
    .end packed-switch
.end method

.method public static f(Lorg/xmlpull/v1/XmlPullParser;)Lx4/c$a;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const-string v0, "frameRate"

    const-string v1, "http://www.w3.org/ns/ttml#parameter"

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_11

    :cond_f
    const/16 v0, 0x1e

    :goto_11
    const-string v2, "frameRateMultiplier"

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3d

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_35

    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x1

    aget-object v2, v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v3, v2

    goto :goto_3f

    :cond_35
    new-instance p0, Lc4/b0;

    const-string v0, "frameRateMultiplier doesn\'t have 2 parts"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3d
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_3f
    sget-object v2, Lx4/c;->f:Lx4/c$a;

    iget v4, v2, Lx4/c$a;->b:I

    const-string v5, "subFrameRate"

    invoke-interface {p0, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4f

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :cond_4f
    iget v2, v2, Lx4/c$a;->c:I

    const-string v5, "tickRate"

    invoke-interface {p0, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5d

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    :cond_5d
    new-instance p0, Lx4/c$a;

    int-to-float v0, v0

    mul-float v0, v0, v3

    invoke-direct {p0, v4, v0, v2}, Lx4/c$a;-><init>(IFI)V

    return-object p0
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    :cond_4
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v0, "style"

    invoke-static {v1, v0}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_41

    invoke-static {v1, v0}, Lb5/n;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lx4/e;

    invoke-direct {v3}, Lx4/e;-><init>()V

    invoke-static {v1, v3}, Lx4/c;->i(Lorg/xmlpull/v1/XmlPullParser;Lx4/e;)Lx4/e;

    move-result-object v3

    if-eqz v0, :cond_36

    const-string v5, "\\s+"

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    :goto_25
    array-length v5, v0

    if-ge v4, v5, :cond_36

    aget-object v5, v0, v4

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx4/e;

    invoke-virtual {v3, v5}, Lx4/e;->a(Lx4/e;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_36
    iget-object v0, v3, Lx4/e;->l:Ljava/lang/String;

    if-eqz v0, :cond_3d

    invoke-virtual {v2, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3d
    move-object/from16 v4, p2

    goto/16 :goto_e7

    :cond_41
    const-string v0, "region"

    invoke-static {v1, v0}, Lb5/n;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string v0, "id"

    invoke-static {v1, v0}, Lb5/n;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "origin"

    invoke-static {v1, v0}, Lb5/n;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "extent"

    invoke-static {v1, v0}, Lb5/n;->a(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v5, :cond_dc

    if-nez v3, :cond_62

    goto/16 :goto_dc

    :cond_62
    sget-object v8, Lx4/c;->e:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    const/4 v10, 0x1

    const-string v11, "\'"

    const-string v12, "TtmlParser"

    const/high16 v13, 0x42c80000    # 100.0f

    const/4 v14, 0x1

    if-eqz v9, :cond_a0

    :try_start_76
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    div-float/2addr v9, v13

    const/4 v15, 0x2

    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_88
    .catch Ljava/lang/NumberFormatException; {:try_start_76 .. :try_end_88} :catch_8b

    div-float/2addr v0, v13

    move v5, v0

    goto :goto_a2

    :catch_8b
    move-exception v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v15, "Ignoring region with malformed origin: \'"

    invoke-direct {v9, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a0
    const/4 v5, 0x1

    const/4 v9, 0x1

    :goto_a2
    if-eqz v6, :cond_cd

    invoke-virtual {v8, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_cd

    :try_start_ae
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_b6
    .catch Ljava/lang/NumberFormatException; {:try_start_ae .. :try_end_b6} :catch_b8

    div-float/2addr v0, v13

    goto :goto_ce

    :catch_b8
    move-exception v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "Ignoring malformed region extent: \'"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_cd
    const/4 v0, 0x1

    :goto_ce
    cmpl-float v6, v9, v14

    if-eqz v6, :cond_dc

    new-instance v7, Landroid/util/Pair;

    new-instance v6, Lx4/d;

    invoke-direct {v6, v9, v5, v0, v4}, Lx4/d;-><init>(FFFI)V

    invoke-direct {v7, v3, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_dc
    :goto_dc
    if-eqz v7, :cond_3d

    iget-object v0, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v3, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object/from16 v4, p2

    invoke-virtual {v4, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_e7
    const-string v0, "head"

    invoke-static {v1, v0}, Lb5/n;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    return-void
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Lx4/b;Ljava/util/HashMap;Lx4/c$a;)Lx4/b;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v0, v4}, Lx4/c;->i(Lorg/xmlpull/v1/XmlPullParser;Lx4/e;)Lx4/e;

    move-result-object v12

    const-wide/16 v5, 0x0

    const-wide/16 v7, -0x1

    const-string v9, ""

    const/4 v10, 0x0

    move-object v13, v4

    move-wide/from16 v19, v5

    move-wide v15, v7

    move-wide/from16 v17, v15

    move-object v14, v9

    :goto_1d
    if-ge v10, v3, :cond_77

    invoke-interface {v0, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v9

    const-string v11, "begin"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_36

    invoke-static {v9, v2}, Lx4/c;->j(Ljava/lang/String;Lx4/c$a;)J

    move-result-wide v15

    :cond_33
    :goto_33
    move-object/from16 v4, p2

    goto :goto_74

    :cond_36
    const-string v11, "end"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_43

    invoke-static {v9, v2}, Lx4/c;->j(Ljava/lang/String;Lx4/c$a;)J

    move-result-wide v17

    goto :goto_33

    :cond_43
    const-string v11, "dur"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_50

    invoke-static {v9, v2}, Lx4/c;->j(Ljava/lang/String;Lx4/c$a;)J

    move-result-wide v19

    goto :goto_33

    :cond_50
    const-string v11, "style"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_63

    const-string v4, "\\s+"

    invoke-virtual {v9, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v9, v4

    if-lez v9, :cond_33

    move-object v13, v4

    goto :goto_33

    :cond_63
    const-string v11, "region"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    move-object/from16 v4, p2

    invoke-virtual {v4, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_74

    move-object v14, v9

    :cond_74
    :goto_74
    add-int/lit8 v10, v10, 0x1

    goto :goto_1d

    :cond_77
    if-eqz v1, :cond_8a

    iget-wide v2, v1, Lx4/b;->d:J

    cmp-long v4, v2, v7

    if-eqz v4, :cond_8a

    cmp-long v4, v15, v7

    if-eqz v4, :cond_84

    add-long/2addr v15, v2

    :cond_84
    cmp-long v4, v17, v7

    if-eqz v4, :cond_8a

    add-long v17, v17, v2

    :cond_8a
    cmp-long v2, v17, v7

    if-nez v2, :cond_94

    cmp-long v2, v19, v5

    if-lez v2, :cond_97

    add-long v17, v15, v19

    :cond_94
    move-wide/from16 v10, v17

    goto :goto_a0

    :cond_97
    if-eqz v1, :cond_94

    iget-wide v1, v1, Lx4/b;->e:J

    cmp-long v3, v1, v7

    if-eqz v3, :cond_94

    move-wide v10, v1

    :goto_a0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v5, Lx4/b;

    const/4 v7, 0x0

    move-wide v8, v15

    invoke-direct/range {v5 .. v14}, Lx4/b;-><init>(Ljava/lang/String;Ljava/lang/String;JJLx4/e;[Ljava/lang/String;Ljava/lang/String;)V

    return-object v5
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;Lx4/e;)Lx4/e;
    .registers 15

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_215

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x4

    const/4 v7, 0x3

    const/4 v8, -0x1

    const/4 v9, 0x2

    const/4 v10, 0x1

    sparse-switch v5, :sswitch_data_216

    :goto_1f
    const/4 v4, -0x1

    goto/16 :goto_86

    :sswitch_22
    const-string v5, "backgroundColor"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2b

    goto :goto_1f

    :cond_2b
    const/16 v4, 0x8

    goto/16 :goto_86

    :sswitch_2f
    const-string v5, "fontSize"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_38

    goto :goto_1f

    :cond_38
    const/4 v4, 0x7

    goto :goto_86

    :sswitch_3a
    const-string v5, "color"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    goto :goto_1f

    :cond_43
    const/4 v4, 0x6

    goto :goto_86

    :sswitch_45
    const-string v5, "id"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4e

    goto :goto_1f

    :cond_4e
    const/4 v4, 0x5

    goto :goto_86

    :sswitch_50
    const-string v5, "fontWeight"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_59

    goto :goto_1f

    :cond_59
    const/4 v4, 0x4

    goto :goto_86

    :sswitch_5b
    const-string v5, "textDecoration"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_64

    goto :goto_1f

    :cond_64
    const/4 v4, 0x3

    goto :goto_86

    :sswitch_66
    const-string v5, "textAlign"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6f

    goto :goto_1f

    :cond_6f
    const/4 v4, 0x2

    goto :goto_86

    :sswitch_71
    const-string v5, "fontFamily"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7a

    goto :goto_1f

    :cond_7a
    const/4 v4, 0x1

    goto :goto_86

    :sswitch_7c
    const-string v5, "fontStyle"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_85

    goto :goto_1f

    :cond_85
    const/4 v4, 0x0

    :goto_86
    const/4 v5, 0x0

    const-string v11, "\'"

    const-string v12, "TtmlParser"

    packed-switch v4, :pswitch_data_23c

    goto/16 :goto_211

    :pswitch_90
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    :try_start_94
    invoke-static {v3}, Lx4/a;->a(Ljava/lang/String;)I

    move-result v4

    iput v4, p1, Lx4/e;->d:I

    iput-boolean v10, p1, Lx4/e;->e:Z
    :try_end_9c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_94 .. :try_end_9c} :catch_9e

    goto/16 :goto_211

    :catch_9e
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "failed parsing background value: \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_211

    :pswitch_b4
    :try_start_b4
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    invoke-static {v3, p1}, Lx4/c;->e(Ljava/lang/String;Lx4/e;)V
    :try_end_bb
    .catch Lc4/b0; {:try_start_b4 .. :try_end_bb} :catch_bd

    goto/16 :goto_211

    :catch_bd
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "failed parsing fontSize value: \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_211

    :pswitch_d3
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    :try_start_d7
    invoke-static {v3}, Lx4/a;->a(Ljava/lang/String;)I

    move-result v4

    iput v4, p1, Lx4/e;->b:I

    iput-boolean v10, p1, Lx4/e;->c:Z
    :try_end_df
    .catch Ljava/lang/IllegalArgumentException; {:try_start_d7 .. :try_end_df} :catch_e1

    goto/16 :goto_211

    :catch_e1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "failed parsing color value: \'"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_211

    :pswitch_f7
    const-string v4, "style"

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_211

    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput-object v3, p1, Lx4/e;->l:Ljava/lang/String;

    goto/16 :goto_211

    :pswitch_10b
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    const-string v4, "bold"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    iput v3, p1, Lx4/e;->h:I

    goto/16 :goto_211

    :pswitch_119
    sget v4, Lb5/r;->a:I

    if-nez v3, :cond_11e

    goto :goto_124

    :cond_11e
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_124
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_252

    :goto_12e
    const/4 v7, -0x1

    goto :goto_159

    :sswitch_130
    const-string v3, "linethrough"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_159

    goto :goto_12e

    :sswitch_139
    const-string v3, "nolinethrough"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_142

    goto :goto_12e

    :cond_142
    const/4 v7, 0x2

    goto :goto_159

    :sswitch_144
    const-string v3, "underline"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14d

    goto :goto_12e

    :cond_14d
    const/4 v7, 0x1

    goto :goto_159

    :sswitch_14f
    const-string v3, "nounderline"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_158

    goto :goto_12e

    :cond_158
    const/4 v7, 0x0

    :cond_159
    :goto_159
    packed-switch v7, :pswitch_data_264

    goto/16 :goto_211

    :pswitch_15e
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput v10, p1, Lx4/e;->f:I

    goto/16 :goto_211

    :pswitch_166
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput v1, p1, Lx4/e;->f:I

    goto/16 :goto_211

    :pswitch_16e
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput v10, p1, Lx4/e;->g:I

    goto/16 :goto_211

    :pswitch_176
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput v1, p1, Lx4/e;->g:I

    goto/16 :goto_211

    :pswitch_17e
    sget v4, Lb5/r;->a:I

    if-nez v3, :cond_183

    goto :goto_189

    :cond_183
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_189
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_270

    :goto_193
    const/4 v6, -0x1

    goto :goto_1c9

    :sswitch_195
    const-string v3, "start"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c9

    goto :goto_193

    :sswitch_19e
    const-string v3, "right"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1a7

    goto :goto_193

    :cond_1a7
    const/4 v6, 0x3

    goto :goto_1c9

    :sswitch_1a9
    const-string v3, "left"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b2

    goto :goto_193

    :cond_1b2
    const/4 v6, 0x2

    goto :goto_1c9

    :sswitch_1b4
    const-string v3, "end"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1bd

    goto :goto_193

    :cond_1bd
    const/4 v6, 0x1

    goto :goto_1c9

    :sswitch_1bf
    const-string v3, "center"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c8

    goto :goto_193

    :cond_1c8
    const/4 v6, 0x0

    :cond_1c9
    :goto_1c9
    packed-switch v6, :pswitch_data_286

    goto :goto_211

    :pswitch_1cd
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iput-object v3, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    goto :goto_211

    :pswitch_1d6
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    iput-object v3, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    goto :goto_211

    :pswitch_1df
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iput-object v3, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    goto :goto_211

    :pswitch_1e8
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    iput-object v3, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    goto :goto_211

    :pswitch_1f1
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    sget-object v3, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    iput-object v3, p1, Lx4/e;->m:Landroid/text/Layout$Alignment;

    goto :goto_211

    :pswitch_1fa
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    iput-object v3, p1, Lx4/e;->a:Ljava/lang/String;

    goto :goto_211

    :pswitch_201
    invoke-static {p1}, Lx4/c;->c(Lx4/e;)Lx4/e;

    move-result-object p1

    const-string v4, "italic"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20e

    goto :goto_20f

    :cond_20e
    const/4 v9, 0x0

    :goto_20f
    iput v9, p1, Lx4/e;->i:I

    :cond_211
    :goto_211
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_6

    :cond_215
    return-object p1

    :sswitch_data_216
    .sparse-switch
        -0x5c71855e -> :sswitch_7c
        -0x48ff636d -> :sswitch_71
        -0x3f826a28 -> :sswitch_66
        -0x3468fa43 -> :sswitch_5b
        -0x2bc67c59 -> :sswitch_50
        0xd1b -> :sswitch_45
        0x5a72f63 -> :sswitch_3a
        0x15caa0f0 -> :sswitch_2f
        0x4cb7f6d5 -> :sswitch_22
    .end sparse-switch

    :pswitch_data_23c
    .packed-switch 0x0
        :pswitch_201
        :pswitch_1fa
        :pswitch_17e
        :pswitch_119
        :pswitch_10b
        :pswitch_f7
        :pswitch_d3
        :pswitch_b4
        :pswitch_90
    .end packed-switch

    :sswitch_data_252
    .sparse-switch
        -0x57195dd5 -> :sswitch_14f
        -0x3d363934 -> :sswitch_144
        0x36723ff0 -> :sswitch_139
        0x641ec051 -> :sswitch_130
    .end sparse-switch

    :pswitch_data_264
    .packed-switch 0x0
        :pswitch_176
        :pswitch_16e
        :pswitch_166
        :pswitch_15e
    .end packed-switch

    :sswitch_data_270
    .sparse-switch
        -0x514d33ab -> :sswitch_1bf
        0x188db -> :sswitch_1b4
        0x32a007 -> :sswitch_1a9
        0x677c21c -> :sswitch_19e
        0x68ac462 -> :sswitch_195
    .end sparse-switch

    :pswitch_data_286
    .packed-switch 0x0
        :pswitch_1f1
        :pswitch_1e8
        :pswitch_1df
        :pswitch_1d6
        :pswitch_1cd
    .end packed-switch
.end method

.method public static j(Ljava/lang/String;Lx4/c$a;)J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    sget-object v0, Lx4/c;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-wide v2, 0x412e848000000000L    # 1000000.0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_76

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0xe10

    mul-long v5, v5, v7

    long-to-double v5, v5

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    const-wide/16 v9, 0x3c

    mul-long v7, v7, v9

    long-to-double v7, v7

    add-double/2addr v5, v7

    const/4 p0, 0x3

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    long-to-double v7, v7

    add-double/2addr v5, v7

    const/4 p0, 0x4

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v7, 0x0

    if-eqz p0, :cond_47

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    goto :goto_48

    :cond_47
    move-wide v9, v7

    :goto_48
    add-double/2addr v5, v9

    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5a

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    long-to-float p0, v9

    iget v1, p1, Lx4/c$a;->a:F

    div-float/2addr p0, v1

    float-to-double v9, p0

    goto :goto_5b

    :cond_5a
    move-wide v9, v7

    :goto_5b
    add-double/2addr v5, v9

    const/4 p0, 0x6

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_71

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    iget p0, p1, Lx4/c$a;->b:I

    int-to-double v7, p0

    div-double/2addr v0, v7

    iget p0, p1, Lx4/c$a;->a:F

    float-to-double p0, p0

    div-double v7, v0, p0

    :cond_71
    add-double/2addr v5, v7

    :cond_72
    :goto_72
    mul-double v5, v5, v2

    double-to-long p0, v5

    return-wide p0

    :cond_76
    sget-object v0, Lx4/c;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_d9

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    const-wide p0, 0x40ac200000000000L    # 3600.0

    :goto_9b
    mul-double v5, v5, p0

    goto :goto_72

    :cond_9e
    const-string v0, "m"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a9

    const-wide/high16 p0, 0x404e000000000000L    # 60.0

    goto :goto_9b

    :cond_a9
    const-string v0, "s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b2

    goto :goto_72

    :cond_b2
    const-string v0, "ms"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c1

    const-wide p0, 0x408f400000000000L    # 1000.0

    :goto_bf
    div-double/2addr v5, p0

    goto :goto_72

    :cond_c1
    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    iget p0, p1, Lx4/c$a;->a:F

    float-to-double p0, p0

    goto :goto_bf

    :cond_cd
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_72

    iget p0, p1, Lx4/c$a;->c:I

    int-to-double p0, p0

    goto :goto_bf

    :cond_d9
    new-instance p1, Lc4/b0;

    const-string v0, "Malformed time expression: "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "application/ttml+xml"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final b(I[B)Lu4/e;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lx4/c;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, ""

    new-instance v4, Lx4/d;

    invoke-direct {v4}, Lx4/d;-><init>()V

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v4, 0x0

    invoke-direct {v3, p2, v4, p1}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/4 p1, 0x0

    invoke-interface {v0, v3, p1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    sget-object v5, Lx4/c;->f:Lx4/c$a;

    :goto_2f
    const/4 v6, 0x1

    if-eq v3, v6, :cond_ec

    invoke-virtual {p2}, Ljava/util/LinkedList;->peekLast()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx4/b;

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-nez v4, :cond_da

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9
    :try_end_40
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_40} :catch_52
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_40} :catch_4f

    const-string v10, "tt"

    if-ne v3, v8, :cond_a3

    :try_start_44
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-static {v0}, Lx4/c;->f(Lorg/xmlpull/v1/XmlPullParser;)Lx4/c$a;

    move-result-object v5

    goto :goto_55

    :catch_4f
    move-exception p1

    goto/16 :goto_ed

    :catch_52
    move-exception p1

    goto/16 :goto_f5

    :cond_55
    :goto_55
    invoke-static {v9}, Lx4/c;->d(Ljava/lang/String;)Z

    move-result v3
    :try_end_59
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_44 .. :try_end_59} :catch_52
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_59} :catch_4f

    const-string v7, "TtmlParser"

    if-nez v3, :cond_76

    :try_start_5d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring unsupported tag: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_dc

    :cond_76
    const-string v3, "head"

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-static {v0, v1, v2}, Lx4/c;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap;Ljava/util/HashMap;)V
    :try_end_81
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5d .. :try_end_81} :catch_52
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_81} :catch_4f

    goto :goto_e3

    :cond_82
    :try_start_82
    invoke-static {v0, v6, v2, v5}, Lx4/c;->h(Lorg/xmlpull/v1/XmlPullParser;Lx4/b;Ljava/util/HashMap;Lx4/c$a;)Lx4/b;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    if-eqz v6, :cond_e3

    iget-object v8, v6, Lx4/b;->k:Ljava/util/ArrayList;

    if-nez v8, :cond_96

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v6, Lx4/b;->k:Ljava/util/ArrayList;

    :cond_96
    iget-object v6, v6, Lx4/b;->k:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_9b
    .catch Lc4/b0; {:try_start_82 .. :try_end_9b} :catch_9c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_82 .. :try_end_9b} :catch_52
    .catch Ljava/io/IOException; {:try_start_82 .. :try_end_9b} :catch_4f

    goto :goto_e3

    :catch_9c
    move-exception v3

    :try_start_9d
    const-string v6, "Suppressing parser error"

    invoke-static {v7, v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_dc

    :cond_a3
    const/4 v8, 0x4

    if-ne v3, v8, :cond_bf

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lx4/b;->a(Ljava/lang/String;)Lx4/b;

    move-result-object v3

    iget-object v7, v6, Lx4/b;->k:Ljava/util/ArrayList;

    if-nez v7, :cond_b9

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Lx4/b;->k:Ljava/util/ArrayList;

    :cond_b9
    iget-object v6, v6, Lx4/b;->k:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e3

    :cond_bf
    if-ne v3, v7, :cond_e3

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d6

    new-instance p1, Lx4/f;

    invoke-virtual {p2}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4/b;

    invoke-direct {p1, v3, v1, v2}, Lx4/f;-><init>(Lx4/b;Ljava/util/HashMap;Ljava/util/HashMap;)V

    :cond_d6
    invoke-virtual {p2}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_e3

    :cond_da
    if-ne v3, v8, :cond_df

    :goto_dc
    add-int/lit8 v4, v4, 0x1

    goto :goto_e3

    :cond_df
    if-ne v3, v7, :cond_e3

    add-int/lit8 v4, v4, -0x1

    :cond_e3
    :goto_e3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3
    :try_end_ea
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9d .. :try_end_ea} :catch_52
    .catch Ljava/io/IOException; {:try_start_9d .. :try_end_ea} :catch_4f

    goto/16 :goto_2f

    :cond_ec
    return-object p1

    :goto_ed
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Unexpected error when reading input."

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :goto_f5
    new-instance p2, Lc4/b0;

    const-string v0, "Unable to parse source"

    invoke-direct {p2, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class x4.c.a (x4.c$a)
.class public final Lx4/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:F

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(IFI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lx4/c$a;->a:F

    iput p1, p0, Lx4/c$a;->b:I

    iput p3, p0, Lx4/c$a;->c:I

    return-void
.end method
