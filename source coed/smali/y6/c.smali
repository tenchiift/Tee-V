###### Class y6.c (y6.c)
.class public final Ly6/c;
.super Lr6/b;


# static fields
.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;

.field public static final e:Ljava/util/regex/Pattern;

.field public static final f:Ljava/util/regex/Pattern;

.field public static final g:Ljava/util/regex/Pattern;

.field public static final h:Ljava/util/regex/Pattern;

.field public static final i:Ljava/util/regex/Pattern;

.field public static final j:Ly6/c$b;

.field public static final k:Ly6/c$a;


# instance fields
.field public final b:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-string v0, "^([0-9][0-9]+):([0-9][0-9]):([0-9][0-9])(?:(\\.[0-9]+)|:([0-9][0-9])(?:\\.([0-9]+))?)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->c:Ljava/util/regex/Pattern;

    const-string v0, "^([0-9]+(?:\\.[0-9]+)?)(h|m|s|ms|f|t)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->d:Ljava/util/regex/Pattern;

    const-string v0, "^(([0-9]*.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->e:Ljava/util/regex/Pattern;

    const-string v0, "^([-+]?\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->f:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+\\.?\\d*?)% (\\d+\\.?\\d*?)%$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->g:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+\\.?\\d*?)px (\\d+\\.?\\d*?)px$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->h:Ljava/util/regex/Pattern;

    const-string v0, "^(\\d+) (\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ly6/c;->i:Ljava/util/regex/Pattern;

    new-instance v0, Ly6/c$b;

    const/high16 v1, 0x41f00000    # 30.0f

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1, v2}, Ly6/c$b;-><init>(IFI)V

    sput-object v0, Ly6/c;->j:Ly6/c$b;

    new-instance v0, Ly6/c$a;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Ly6/c$a;-><init>(I)V

    sput-object v0, Ly6/c;->k:Ly6/c$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    const-string v0, "TtmlDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    :try_start_5
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Ly6/c;->b:Lorg/xmlpull/v1/XmlPullParserFactory;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V
    :try_end_f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Couldn\'t create XmlPullParserFactory instance"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static c(Ly6/f;)Ly6/f;
    .registers 1

    if-nez p0, :cond_7

    new-instance p0, Ly6/f;

    invoke-direct {p0}, Ly6/f;-><init>()V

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

    const-string v0, "image"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "data"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b

    const-string v0, "information"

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

.method public static e(Lorg/xmlpull/v1/XmlPullParser;Ly6/c$a;)Ly6/c$a;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    const-string v0, "Invalid cell resolution "

    const-string v1, "http://www.w3.org/ns/ttml#parameter"

    const-string v2, "cellResolution"

    invoke-interface {p0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_d

    return-object p1

    :cond_d
    sget-object v1, Ly6/c;->i:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const-string v3, "Ignoring malformed cell resolution: "

    const-string v4, "TtmlDecoder"

    if-nez v2, :cond_25

    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_25
    const/4 v2, 0x1

    :try_start_26
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v5, 0x2

    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-eqz v2, :cond_47

    if-eqz v1, :cond_47

    new-instance v0, Ly6/c$a;

    invoke-direct {v0, v1}, Ly6/c$a;-><init>(I)V

    return-object v0

    :cond_47
    new-instance v5, Lr6/f;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v5
    :try_end_61
    .catch Ljava/lang/NumberFormatException; {:try_start_26 .. :try_end_61} :catch_61

    :catch_61
    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public static f(Ljava/lang/String;Ly6/f;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    sget v0, Ld7/j0;->a:I

    const-string v0, "\\s+"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x2

    sget-object v4, Ly6/c;->e:Ljava/util/regex/Pattern;

    const/4 v5, 0x1

    if-ne v2, v5, :cond_15

    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    goto :goto_25

    :cond_15
    array-length v2, v0

    if-ne v2, v3, :cond_8e

    aget-object v0, v0, v5

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const-string v2, "TtmlDecoder"

    const-string v4, "Multiple values in fontSize attribute. Picking the second value for vertical font size and ignoring the first."

    invoke-static {v2, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_25
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const-string v4, "\'."

    if-eqz v2, :cond_82

    const/4 p0, 0x3

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_a2

    goto :goto_5d

    :sswitch_3d
    const-string v6, "px"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_46

    goto :goto_5d

    :cond_46
    const/4 v1, 0x2

    goto :goto_5d

    :sswitch_48
    const-string v6, "em"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_51

    goto :goto_5d

    :cond_51
    const/4 v1, 0x1

    goto :goto_5d

    :sswitch_53
    const-string v6, "%"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5c

    goto :goto_5d

    :cond_5c
    const/4 v1, 0x0

    :goto_5d
    packed-switch v1, :pswitch_data_b0

    new-instance p0, Lr6/f;

    const-string p1, "Invalid unit for fontSize: \'"

    invoke-static {p1, v2, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_6c
    iput v5, p1, Ly6/f;->j:I

    goto :goto_74

    :pswitch_6f
    iput v3, p1, Ly6/f;->j:I

    goto :goto_74

    :pswitch_72
    iput p0, p1, Ly6/f;->j:I

    :goto_74
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    iput p0, p1, Ly6/f;->k:F

    return-void

    :cond_82
    new-instance p1, Lr6/f;

    const-string v0, "Invalid expression for fontSize: \'"

    invoke-static {v0, p0, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8e
    new-instance p0, Lr6/f;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid number of entries for fontSize: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v0

    const-string v1, "."

    invoke-static {p1, v0, v1}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p0

    :sswitch_data_a2
    .sparse-switch
        0x25 -> :sswitch_53
        0xca8 -> :sswitch_48
        0xe08 -> :sswitch_3d
    .end sparse-switch

    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
    .end packed-switch
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;)Ly6/c$b;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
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

    if-eqz v2, :cond_40

    sget v3, Ld7/j0;->a:I

    const/4 v3, -0x1

    const-string v4, " "

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x2

    if-ne v3, v4, :cond_38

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

    goto :goto_42

    :cond_38
    new-instance p0, Lr6/f;

    const-string v0, "frameRateMultiplier doesn\'t have 2 parts"

    invoke-direct {p0, v0}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_40
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_42
    sget-object v2, Ly6/c;->j:Ly6/c$b;

    iget v4, v2, Ly6/c$b;->b:I

    const-string v5, "subFrameRate"

    invoke-interface {p0, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_52

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :cond_52
    iget v2, v2, Ly6/c$b;->c:I

    const-string v5, "tickRate"

    invoke-interface {p0, v1, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_60

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    :cond_60
    new-instance p0, Ly6/c$b;

    int-to-float v0, v0

    mul-float v0, v0, v3

    invoke-direct {p0, v4, v0, v2}, Ly6/c$b;-><init>(IFI)V

    return-object p0
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap;Ly6/c$a;Ly6/c$c;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    :cond_6
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v3, "style"

    invoke-static {v0, v3}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_57

    invoke-static {v0, v3}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ly6/f;

    invoke-direct {v4}, Ly6/f;-><init>()V

    invoke-static {v0, v4}, Ly6/c;->j(Lorg/xmlpull/v1/XmlPullParser;Ly6/f;)Ly6/f;

    move-result-object v4

    if-eqz v3, :cond_48

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2f

    new-array v3, v6, [Ljava/lang/String;

    goto :goto_37

    :cond_2f
    sget v7, Ld7/j0;->a:I

    const-string v7, "\\s+"

    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    :goto_37
    array-length v5, v3

    :goto_38
    if-ge v6, v5, :cond_48

    aget-object v7, v3, v6

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ly6/f;

    invoke-virtual {v4, v7}, Ly6/f;->a(Ly6/f;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_38

    :cond_48
    iget-object v3, v4, Ly6/f;->l:Ljava/lang/String;

    if-eqz v3, :cond_4f

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f
    move-object/from16 v3, p2

    :cond_51
    move-object/from16 v5, p4

    :cond_53
    :goto_53
    move-object/from16 v9, p5

    goto/16 :goto_25e

    :cond_57
    const-string v3, "region"

    invoke-static {v0, v3}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    const-string v4, "id"

    if-eqz v3, :cond_22f

    invoke-static {v0, v4}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_6c

    :goto_67
    move-object/from16 v3, p2

    :goto_69
    const/4 v7, 0x0

    goto/16 :goto_224

    :cond_6c
    const-string v4, "origin"

    invoke-static {v0, v4}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "TtmlDecoder"

    if-eqz v4, :cond_21b

    sget-object v9, Ly6/c;->g:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    sget-object v11, Ly6/c;->h:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v13

    const/4 v14, 0x2

    const/4 v15, 0x1

    const-string v3, "Ignoring region with missing tts:extent: "

    const-string v5, "Ignoring region with malformed origin: "

    const/high16 v18, 0x42c80000    # 100.0f

    if-eqz v13, :cond_b3

    :try_start_90
    invoke-virtual {v10, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v12

    div-float v12, v12, v18

    invoke-virtual {v10, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5
    :try_end_a8
    .catch Ljava/lang/NumberFormatException; {:try_start_90 .. :try_end_a8} :catch_ab

    div-float v5, v5, v18

    goto :goto_e5

    :catch_ab
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    :cond_b3
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_20e

    if-nez v2, :cond_c3

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    :cond_c3
    :try_start_c3
    invoke-virtual {v12, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v12, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    int-to-float v10, v10

    iget v13, v2, Ly6/c$c;->a:I

    int-to-float v13, v13

    div-float/2addr v10, v13

    int-to-float v12, v12

    iget v5, v2, Ly6/c$c;->b:I
    :try_end_e1
    .catch Ljava/lang/NumberFormatException; {:try_start_c3 .. :try_end_e1} :catch_203

    int-to-float v5, v5

    div-float v5, v12, v5

    move v12, v10

    :goto_e5
    const-string v10, "extent"

    invoke-static {v0, v10}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1fa

    invoke-virtual {v9, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    const-string v13, "Ignoring region with malformed extent: "

    if-eqz v11, :cond_122

    :try_start_fd
    invoke-virtual {v9, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v18

    invoke-virtual {v9, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4
    :try_end_115
    .catch Ljava/lang/NumberFormatException; {:try_start_fd .. :try_end_115} :catch_119

    div-float v4, v4, v18

    :goto_117
    move v13, v3

    goto :goto_155

    :catch_119
    invoke-virtual {v13, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_67

    :cond_122
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-eqz v9, :cond_1ed

    if-nez v2, :cond_133

    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_67

    :cond_133
    :try_start_133
    invoke-virtual {v10, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v10, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    int-to-float v3, v3

    iget v10, v2, Ly6/c$c;->a:I

    int-to-float v10, v10

    div-float/2addr v3, v10

    int-to-float v9, v9

    iget v4, v2, Ly6/c$c;->b:I
    :try_end_151
    .catch Ljava/lang/NumberFormatException; {:try_start_133 .. :try_end_151} :catch_1e2

    int-to-float v4, v4

    div-float v4, v9, v4

    goto :goto_117

    :goto_155
    const-string v3, "displayAlign"

    invoke-static {v0, v3}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_187

    invoke-static {v3}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "center"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_17c

    const-string v7, "after"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_175

    goto :goto_187

    :cond_175
    add-float/2addr v5, v4

    move-object/from16 v3, p2

    move v10, v5

    move v9, v12

    const/4 v12, 0x2

    goto :goto_18c

    :cond_17c
    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v4, v3

    add-float/2addr v5, v3

    move-object/from16 v3, p2

    move v10, v5

    move v9, v12

    const/4 v12, 0x1

    goto :goto_18c

    :cond_187
    :goto_187
    move-object/from16 v3, p2

    move v10, v5

    move v9, v12

    const/4 v12, 0x0

    :goto_18c
    iget v5, v3, Ly6/c$a;->a:I

    int-to-float v5, v5

    const/high16 v7, 0x3f800000    # 1.0f

    div-float v16, v7, v5

    const-string v5, "writingMode"

    invoke-static {v0, v5}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1d5

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_268

    :goto_1a9
    const/4 v5, -0x1

    goto :goto_1cb

    :sswitch_1ab
    const-string v6, "tbrl"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b4

    goto :goto_1a9

    :cond_1b4
    const/4 v5, 0x2

    goto :goto_1cb

    :sswitch_1b6
    const-string v6, "tblr"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1bf

    goto :goto_1a9

    :cond_1bf
    const/4 v5, 0x1

    goto :goto_1cb

    :sswitch_1c1
    const-string v7, "tb"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1ca

    goto :goto_1a9

    :cond_1ca
    const/4 v5, 0x0

    :goto_1cb
    packed-switch v5, :pswitch_data_276

    goto :goto_1d5

    :pswitch_1cf
    const/16 v17, 0x1

    goto :goto_1d9

    :pswitch_1d2
    const/16 v17, 0x2

    goto :goto_1d9

    :cond_1d5
    :goto_1d5
    const/high16 v14, -0x80000000

    const/high16 v17, -0x80000000

    :goto_1d9
    new-instance v7, Ly6/e;

    const/4 v11, 0x0

    const/4 v15, 0x1

    move v14, v4

    invoke-direct/range {v7 .. v17}, Ly6/e;-><init>(Ljava/lang/String;FFIIFFIFI)V

    goto :goto_224

    :catch_1e2
    move-object/from16 v3, p2

    invoke-virtual {v13, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :cond_1ed
    move-object/from16 v3, p2

    const-string v5, "Ignoring region with unsupported extent: "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :cond_1fa
    move-object/from16 v3, p2

    const-string v4, "Ignoring region without an extent"

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :catch_203
    move-object/from16 v3, p2

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :cond_20e
    move-object/from16 v3, p2

    const-string v5, "Ignoring region with unsupported origin: "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :cond_21b
    move-object/from16 v3, p2

    const-string v4, "Ignoring region without an origin"

    invoke-static {v7, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_69

    :goto_224
    if-eqz v7, :cond_51

    iget-object v4, v7, Ly6/e;->a:Ljava/lang/String;

    move-object/from16 v5, p4

    invoke-virtual {v5, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_53

    :cond_22f
    move-object/from16 v3, p2

    move-object/from16 v5, p4

    const-string v6, "metadata"

    invoke-static {v0, v6}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_53

    :cond_23b
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v7, "image"

    invoke-static {v0, v7}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_256

    invoke-static {v0, v4}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_256

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v9, p5

    invoke-virtual {v9, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_258

    :cond_256
    move-object/from16 v9, p5

    :goto_258
    invoke-static {v0, v6}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_23b

    :goto_25e
    const-string v4, "head"

    invoke-static {v0, v4}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    return-void

    nop

    :sswitch_data_268
    .sparse-switch
        0xe6e -> :sswitch_1c1
        0x363874 -> :sswitch_1b6
        0x363928 -> :sswitch_1ab
    .end sparse-switch

    :pswitch_data_276
    .packed-switch 0x0
        :pswitch_1d2
        :pswitch_1d2
        :pswitch_1cf
    .end packed-switch
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;Ly6/d;Ljava/util/HashMap;Ly6/c$b;)Ly6/d;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move-object/from16 v1, p3

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3}, Ly6/c;->j(Lorg/xmlpull/v1/XmlPullParser;Ly6/f;)Ly6/f;

    move-result-object v7

    const-string v6, ""

    move-object v10, v3

    move-object v9, v6

    const/4 v6, 0x0

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :goto_23
    if-ge v6, v2, :cond_cc

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    invoke-interface {v0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v20

    sparse-switch v20, :sswitch_data_106

    :goto_3c
    const/4 v4, -0x1

    goto :goto_7f

    :sswitch_3e
    const-string v8, "backgroundImage"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_47

    goto :goto_3c

    :cond_47
    const/4 v4, 0x5

    goto :goto_7f

    :sswitch_49
    const-string v8, "style"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_52

    goto :goto_3c

    :cond_52
    const/4 v4, 0x4

    goto :goto_7f

    :sswitch_54
    const-string v8, "begin"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5d

    goto :goto_3c

    :cond_5d
    const/4 v4, 0x3

    goto :goto_7f

    :sswitch_5f
    const-string v8, "end"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_68

    goto :goto_3c

    :cond_68
    const/4 v4, 0x2

    goto :goto_7f

    :sswitch_6a
    const-string v8, "dur"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_73

    goto :goto_3c

    :cond_73
    const/4 v4, 0x1

    goto :goto_7f

    :sswitch_75
    const-string v8, "region"

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7e

    goto :goto_3c

    :cond_7e
    const/4 v4, 0x0

    :goto_7f
    packed-switch v4, :pswitch_data_120

    goto :goto_91

    :pswitch_83
    const-string v4, "#"

    invoke-virtual {v5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_91

    const/4 v4, 0x1

    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    move-object v10, v4

    :cond_91
    :goto_91
    move-object/from16 v4, p2

    goto :goto_c8

    :pswitch_94
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v8, 0x0

    if-eqz v5, :cond_a2

    new-array v4, v8, [Ljava/lang/String;

    goto :goto_ab

    :cond_a2
    sget v5, Ld7/j0;->a:I

    const-string v5, "\\s+"

    const/4 v8, -0x1

    invoke-virtual {v4, v5, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    :goto_ab
    array-length v5, v4

    if-lez v5, :cond_91

    move-object v3, v4

    goto :goto_91

    :pswitch_b0
    invoke-static {v5, v1}, Ly6/c;->k(Ljava/lang/String;Ly6/c$b;)J

    move-result-wide v12

    goto :goto_91

    :pswitch_b5
    invoke-static {v5, v1}, Ly6/c;->k(Ljava/lang/String;Ly6/c$b;)J

    move-result-wide v14

    goto :goto_91

    :pswitch_ba
    invoke-static {v5, v1}, Ly6/c;->k(Ljava/lang/String;Ly6/c$b;)J

    move-result-wide v16

    goto :goto_91

    :pswitch_bf
    move-object/from16 v4, p2

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c8

    move-object v9, v5

    :cond_c8
    :goto_c8
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_23

    :cond_cc
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v11, :cond_e3

    iget-wide v1, v11, Ly6/d;->d:J

    cmp-long v4, v1, v18

    if-eqz v4, :cond_e3

    cmp-long v4, v12, v18

    if-eqz v4, :cond_de

    add-long/2addr v12, v1

    :cond_de
    cmp-long v4, v14, v18

    if-eqz v4, :cond_e3

    add-long/2addr v14, v1

    :cond_e3
    cmp-long v1, v14, v18

    if-nez v1, :cond_ed

    cmp-long v1, v16, v18

    if-eqz v1, :cond_ef

    add-long v14, v12, v16

    :cond_ed
    move-wide v5, v14

    goto :goto_f8

    :cond_ef
    if-eqz v11, :cond_ed

    iget-wide v1, v11, Ly6/d;->e:J

    cmp-long v4, v1, v18

    if-eqz v4, :cond_ed

    move-wide v5, v1

    :goto_f8
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ly6/d;

    const/4 v2, 0x0

    move-object v8, v3

    move-wide v3, v12

    invoke-direct/range {v0 .. v11}, Ly6/d;-><init>(Ljava/lang/String;Ljava/lang/String;JJLy6/f;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ly6/d;)V

    return-object v0

    nop

    :sswitch_data_106
    .sparse-switch
        -0x37b7d90c -> :sswitch_75
        0x18601 -> :sswitch_6a
        0x188db -> :sswitch_5f
        0x59478a9 -> :sswitch_54
        0x68b1db1 -> :sswitch_49
        0x4d0b70cd -> :sswitch_3e
    .end sparse-switch

    :pswitch_data_120
    .packed-switch 0x0
        :pswitch_bf
        :pswitch_ba
        :pswitch_b5
        :pswitch_b0
        :pswitch_94
        :pswitch_83
    .end packed-switch
.end method

.method public static j(Lorg/xmlpull/v1/XmlPullParser;Ly6/f;)Ly6/f;
    .registers 20

    move-object/from16 v1, p0

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v2

    const/4 v3, 0x0

    move-object/from16 v0, p1

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v2, :cond_4bc

    invoke-interface {v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_4be

    :goto_1e
    const/4 v6, -0x1

    goto/16 :goto_d8

    :sswitch_21
    const-string v7, "multiRowAlign"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2a

    goto :goto_1e

    :cond_2a
    const/16 v6, 0xe

    goto/16 :goto_d8

    :sswitch_2e
    const-string v7, "backgroundColor"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_37

    goto :goto_1e

    :cond_37
    const/16 v6, 0xd

    goto/16 :goto_d8

    :sswitch_3b
    const-string v7, "rubyPosition"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_44

    goto :goto_1e

    :cond_44
    const/16 v6, 0xc

    goto/16 :goto_d8

    :sswitch_48
    const-string v7, "textEmphasis"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_51

    goto :goto_1e

    :cond_51
    const/16 v6, 0xb

    goto/16 :goto_d8

    :sswitch_55
    const-string v7, "fontSize"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5e

    goto :goto_1e

    :cond_5e
    const/16 v6, 0xa

    goto/16 :goto_d8

    :sswitch_62
    const-string v7, "textCombine"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6b

    goto :goto_1e

    :cond_6b
    const/16 v6, 0x9

    goto/16 :goto_d8

    :sswitch_6f
    const-string v7, "shear"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_78

    goto :goto_1e

    :cond_78
    const/16 v6, 0x8

    goto/16 :goto_d8

    :sswitch_7c
    const-string v7, "color"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_85

    goto :goto_1e

    :cond_85
    const/4 v6, 0x7

    goto :goto_d8

    :sswitch_87
    const-string v7, "ruby"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_90

    goto :goto_1e

    :cond_90
    const/4 v6, 0x6

    goto :goto_d8

    :sswitch_92
    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9b

    goto :goto_1e

    :cond_9b
    const/4 v6, 0x5

    goto :goto_d8

    :sswitch_9d
    const-string v7, "fontWeight"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a7

    goto/16 :goto_1e

    :cond_a7
    const/4 v6, 0x4

    goto :goto_d8

    :sswitch_a9
    const-string v7, "textDecoration"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b3

    goto/16 :goto_1e

    :cond_b3
    const/4 v6, 0x3

    goto :goto_d8

    :sswitch_b5
    const-string v7, "textAlign"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_bf

    goto/16 :goto_1e

    :cond_bf
    const/4 v6, 0x2

    goto :goto_d8

    :sswitch_c1
    const-string v7, "fontFamily"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_cb

    goto/16 :goto_1e

    :cond_cb
    const/4 v6, 0x1

    goto :goto_d8

    :sswitch_cd
    const-string v7, "fontStyle"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d7

    goto/16 :goto_1e

    :cond_d7
    const/4 v6, 0x0

    :goto_d8
    const-string v7, "none"

    const-string v14, "after"

    const-string v15, "before"

    const-string v8, "start"

    const-string v9, "right"

    const-string v11, "left"

    const-string v10, "end"

    const-string v12, "center"

    const/16 v17, 0x0

    const-string v13, "TtmlDecoder"

    packed-switch v6, :pswitch_data_4fc

    goto/16 :goto_4b8

    :pswitch_f1
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_51e

    :goto_103
    const/4 v9, -0x1

    goto :goto_131

    :sswitch_105
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10c

    goto :goto_103

    :cond_10c
    const/4 v9, 0x4

    goto :goto_131

    :sswitch_10e
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_115

    goto :goto_103

    :cond_115
    const/4 v9, 0x3

    goto :goto_131

    :sswitch_117
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11e

    goto :goto_103

    :cond_11e
    const/4 v9, 0x2

    goto :goto_131

    :sswitch_120
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_127

    goto :goto_103

    :cond_127
    const/4 v9, 0x1

    goto :goto_131

    :sswitch_129
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_130

    goto :goto_103

    :cond_130
    const/4 v9, 0x0

    :goto_131
    packed-switch v9, :pswitch_data_534

    :goto_134
    move-object/from16 v5, v17

    goto :goto_140

    :pswitch_137
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_134

    :pswitch_13a
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_134

    :pswitch_13d
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    goto :goto_134

    :goto_140
    iput-object v5, v0, Ly6/f;->p:Landroid/text/Layout$Alignment;

    goto/16 :goto_4b8

    :pswitch_144
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    :try_start_148
    invoke-static {v5, v3}, Ld7/d;->a(Ljava/lang/String;Z)I

    move-result v6

    iput v6, v0, Ly6/f;->d:I

    const/4 v6, 0x1

    iput-boolean v6, v0, Ly6/f;->e:Z
    :try_end_151
    .catch Ljava/lang/IllegalArgumentException; {:try_start_148 .. :try_end_151} :catch_153

    goto/16 :goto_4b8

    :catch_153
    const-string v6, "Failed parsing background value: "

    invoke-static {v6, v5, v13}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4b8

    :pswitch_15a
    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_178

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16f

    goto/16 :goto_4b8

    :cond_16f
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v5, 0x2

    iput v5, v0, Ly6/f;->n:I

    goto/16 :goto_4b8

    :cond_178
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v6, 0x1

    iput v6, v0, Ly6/f;->n:I

    goto/16 :goto_4b8

    :pswitch_181
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    sget-object v6, Ly6/b;->d:Ljava/util/regex/Pattern;

    if-nez v5, :cond_18d

    :goto_189
    move-object/from16 v5, v17

    goto/16 :goto_2b1

    :cond_18d
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_19c

    goto :goto_189

    :cond_19c
    sget-object v6, Ly6/b;->d:Ljava/util/regex/Pattern;

    invoke-static {v5, v6}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    if-eqz v6, :cond_1bd

    const/4 v8, 0x1

    if-eq v6, v8, :cond_1b4

    array-length v6, v5

    invoke-virtual {v5}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/Object;

    invoke-static {v6, v5}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object v5

    goto :goto_1bf

    :cond_1b4
    aget-object v5, v5, v3

    new-instance v6, Lq9/t0;

    invoke-direct {v6, v5}, Lq9/t0;-><init>(Ljava/lang/Object;)V

    move-object v5, v6

    goto :goto_1bf

    :cond_1bd
    sget-object v5, Lq9/n0;->i:Lq9/n0;

    :goto_1bf
    sget-object v6, Ly6/b;->h:Lq9/v;

    invoke-static {v6, v5}, Lq9/s0;->b(Ljava/util/Set;Lq9/v;)Lq9/r0;

    move-result-object v6

    const-string v8, "outside"

    invoke-static {v6, v8}, Lq9/w;->a(Ljava/util/AbstractCollection;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v9

    const v10, -0x5305c081

    if-eq v9, v10, :cond_1f1

    const v10, -0x41ecca5b

    if-eq v9, v10, :cond_1e9

    const v8, 0x58705dc

    if-eq v9, v8, :cond_1e1

    goto :goto_1f5

    :cond_1e1
    invoke-virtual {v6, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f5

    const/4 v6, 0x2

    goto :goto_1f6

    :cond_1e9
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1f5

    const/4 v6, -0x2

    goto :goto_1f6

    :cond_1f1
    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    :cond_1f5
    :goto_1f5
    const/4 v6, 0x1

    :goto_1f6
    sget-object v8, Ly6/b;->e:Lq9/v;

    invoke-static {v8, v5}, Lq9/s0;->b(Ljava/util/Set;Lq9/v;)Lq9/r0;

    move-result-object v8

    invoke-virtual {v8}, Lq9/r0;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_232

    new-instance v5, Lq9/q0;

    invoke-direct {v5, v8}, Lq9/q0;-><init>(Lq9/r0;)V

    invoke-virtual {v5}, Lq9/b;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v8

    const v9, 0x2dddaf

    if-eq v8, v9, :cond_224

    const v9, 0x33af38

    if-eq v8, v9, :cond_21c

    goto :goto_22a

    :cond_21c
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_22a

    const/4 v10, 0x0

    goto :goto_22b

    :cond_224
    const-string v7, "auto"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    :cond_22a
    :goto_22a
    const/4 v10, -0x1

    :goto_22b
    new-instance v5, Ly6/b;

    invoke-direct {v5, v10, v3, v6}, Ly6/b;-><init>(III)V

    goto/16 :goto_2b1

    :cond_232
    sget-object v7, Ly6/b;->g:Lq9/v;

    invoke-static {v7, v5}, Lq9/s0;->b(Ljava/util/Set;Lq9/v;)Lq9/r0;

    move-result-object v7

    sget-object v8, Ly6/b;->f:Lq9/v;

    invoke-static {v8, v5}, Lq9/s0;->b(Ljava/util/Set;Lq9/v;)Lq9/r0;

    move-result-object v5

    invoke-virtual {v7}, Lq9/r0;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_251

    invoke-virtual {v5}, Lq9/r0;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_251

    new-instance v5, Ly6/b;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v3, v6}, Ly6/b;-><init>(III)V

    goto :goto_2b1

    :cond_251
    const-string v8, "filled"

    invoke-static {v7, v8}, Lq9/w;->a(Ljava/util/AbstractCollection;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v9

    const v10, -0x4bf7529e

    if-eq v9, v10, :cond_272

    const v8, 0x34264a

    if-eq v9, v8, :cond_268

    goto :goto_276

    :cond_268
    const-string v8, "open"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_276

    const/4 v7, 0x2

    goto :goto_277

    :cond_272
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    :cond_276
    :goto_276
    const/4 v7, 0x1

    :goto_277
    const-string v8, "circle"

    invoke-static {v5, v8}, Lq9/w;->a(Ljava/util/AbstractCollection;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v9

    const v10, -0x51134330

    if-eq v9, v10, :cond_2a7

    const v8, -0x35fdaa48    # -2135406.0f

    if-eq v9, v8, :cond_29d

    const v8, 0x18549

    if-eq v9, v8, :cond_293

    goto :goto_2ab

    :cond_293
    const-string v8, "dot"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2ab

    const/4 v11, 0x2

    goto :goto_2ac

    :cond_29d
    const-string v8, "sesame"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2ab

    const/4 v11, 0x3

    goto :goto_2ac

    :cond_2a7
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    :cond_2ab
    :goto_2ab
    const/4 v11, 0x1

    :goto_2ac
    new-instance v5, Ly6/b;

    invoke-direct {v5, v11, v7, v6}, Ly6/b;-><init>(III)V

    :goto_2b1
    iput-object v5, v0, Ly6/f;->r:Ly6/b;

    goto/16 :goto_4b8

    :pswitch_2b5
    :try_start_2b5
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    invoke-static {v5, v0}, Ly6/c;->f(Ljava/lang/String;Ly6/f;)V
    :try_end_2bc
    .catch Lr6/f; {:try_start_2b5 .. :try_end_2bc} :catch_2be

    goto/16 :goto_4b8

    :catch_2be
    const-string v6, "Failed parsing fontSize value: "

    invoke-static {v6, v5, v13}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4b8

    :pswitch_2c5
    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "all"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2e4

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2dc

    goto/16 :goto_4b8

    :cond_2dc
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput v3, v0, Ly6/f;->q:I

    goto/16 :goto_4b8

    :cond_2e4
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v6, 0x1

    iput v6, v0, Ly6/f;->q:I

    goto/16 :goto_4b8

    :pswitch_2ed
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v6

    sget-object v0, Ly6/c;->f:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    const v8, 0x7f7fffff    # Float.MAX_VALUE

    if-nez v7, :cond_306

    const-string v0, "Invalid value for shear: "

    invoke-static {v0, v5, v13}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_331

    :cond_306
    const/4 v7, 0x1

    :try_start_307
    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v7, -0x3d380000    # -100.0f

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/high16 v7, 0x42c80000    # 100.0f

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8
    :try_end_31e
    .catch Ljava/lang/NumberFormatException; {:try_start_307 .. :try_end_31e} :catch_31f

    goto :goto_331

    :catch_31f
    move-exception v0

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Failed to parse shear: "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v13, v5}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    :goto_331
    iput v8, v6, Ly6/f;->s:F

    move-object v0, v6

    goto/16 :goto_4b8

    :pswitch_336
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    :try_start_33a
    invoke-static {v5, v3}, Ld7/d;->a(Ljava/lang/String;Z)I

    move-result v6

    iput v6, v0, Ly6/f;->b:I

    const/4 v6, 0x1

    iput-boolean v6, v0, Ly6/f;->c:Z
    :try_end_343
    .catch Ljava/lang/IllegalArgumentException; {:try_start_33a .. :try_end_343} :catch_345

    goto/16 :goto_4b8

    :catch_345
    const-string v6, "Failed parsing color value: "

    invoke-static {v6, v5, v13}, La0/f;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4b8

    :pswitch_34c
    const/4 v7, -0x1

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_542

    :goto_35b
    const/4 v8, -0x1

    goto :goto_39e

    :sswitch_35d
    const-string v6, "text"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_366

    goto :goto_35b

    :cond_366
    const/4 v8, 0x5

    goto :goto_39e

    :sswitch_368
    const-string v6, "base"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_371

    goto :goto_35b

    :cond_371
    const/4 v8, 0x4

    goto :goto_39e

    :sswitch_373
    const-string v6, "textContainer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_37c

    goto :goto_35b

    :cond_37c
    const/4 v8, 0x3

    goto :goto_39e

    :sswitch_37e
    const-string v6, "delimiter"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_387

    goto :goto_35b

    :cond_387
    const/4 v8, 0x2

    goto :goto_39e

    :sswitch_389
    const-string v6, "container"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_392

    goto :goto_35b

    :cond_392
    const/4 v8, 0x1

    goto :goto_39e

    :sswitch_394
    const-string v6, "baseContainer"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_39d

    goto :goto_35b

    :cond_39d
    const/4 v8, 0x0

    :goto_39e
    packed-switch v8, :pswitch_data_55c

    goto/16 :goto_4b8

    :pswitch_3a3
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v6, 0x3

    iput v6, v0, Ly6/f;->m:I

    goto/16 :goto_4b8

    :pswitch_3ac
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v13, 0x4

    iput v13, v0, Ly6/f;->m:I

    goto/16 :goto_4b8

    :pswitch_3b5
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v6, 0x1

    iput v6, v0, Ly6/f;->m:I

    goto/16 :goto_4b8

    :pswitch_3be
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v14, 0x2

    iput v14, v0, Ly6/f;->m:I

    goto/16 :goto_4b8

    :pswitch_3c7
    const-string v6, "style"

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4b8

    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput-object v5, v0, Ly6/f;->l:Ljava/lang/String;

    goto/16 :goto_4b8

    :pswitch_3db
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const-string v6, "bold"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    iput v5, v0, Ly6/f;->h:I

    goto/16 :goto_4b8

    :pswitch_3e9
    const/4 v6, 0x3

    const/4 v7, -0x1

    const/4 v14, 0x2

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_56c

    :goto_3fa
    const/4 v10, -0x1

    goto :goto_427

    :sswitch_3fc
    const-string v8, "linethrough"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_405

    goto :goto_3fa

    :cond_405
    const/4 v10, 0x3

    goto :goto_427

    :sswitch_407
    const-string v6, "nolinethrough"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_410

    goto :goto_3fa

    :cond_410
    const/4 v10, 0x2

    goto :goto_427

    :sswitch_412
    const-string v6, "underline"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_41b

    goto :goto_3fa

    :cond_41b
    const/4 v10, 0x1

    goto :goto_427

    :sswitch_41d
    const-string v6, "nounderline"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_426

    goto :goto_3fa

    :cond_426
    const/4 v10, 0x0

    :goto_427
    packed-switch v10, :pswitch_data_57e

    goto/16 :goto_4b8

    :pswitch_42c
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const/4 v15, 0x1

    iput v15, v0, Ly6/f;->f:I

    goto/16 :goto_4b8

    :pswitch_435
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput v3, v0, Ly6/f;->f:I

    goto/16 :goto_4b8

    :pswitch_43d
    const/4 v15, 0x1

    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput v15, v0, Ly6/f;->g:I

    goto/16 :goto_4b8

    :pswitch_446
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput v3, v0, Ly6/f;->g:I

    goto/16 :goto_4b8

    :pswitch_44e
    const/4 v6, 0x3

    const/4 v7, -0x1

    const/4 v13, 0x4

    const/4 v14, 0x2

    const/4 v15, 0x1

    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    invoke-static {v5}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_58a

    :goto_465
    const/4 v9, -0x1

    goto :goto_493

    :sswitch_467
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_46e

    goto :goto_465

    :cond_46e
    const/4 v9, 0x4

    goto :goto_493

    :sswitch_470
    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_477

    goto :goto_465

    :cond_477
    const/4 v9, 0x3

    goto :goto_493

    :sswitch_479
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_480

    goto :goto_465

    :cond_480
    const/4 v9, 0x2

    goto :goto_493

    :sswitch_482
    invoke-virtual {v5, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_489

    goto :goto_465

    :cond_489
    const/4 v9, 0x1

    goto :goto_493

    :sswitch_48b
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_492

    goto :goto_465

    :cond_492
    const/4 v9, 0x0

    :goto_493
    packed-switch v9, :pswitch_data_5a0

    :goto_496
    move-object/from16 v5, v17

    goto :goto_4a2

    :pswitch_499
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_496

    :pswitch_49c
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_496

    :pswitch_49f
    sget-object v17, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    goto :goto_496

    :goto_4a2
    iput-object v5, v0, Ly6/f;->o:Landroid/text/Layout$Alignment;

    goto :goto_4b8

    :pswitch_4a5
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    iput-object v5, v0, Ly6/f;->a:Ljava/lang/String;

    goto :goto_4b8

    :pswitch_4ac
    invoke-static {v0}, Ly6/c;->c(Ly6/f;)Ly6/f;

    move-result-object v0

    const-string v6, "italic"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    iput v5, v0, Ly6/f;->i:I

    :cond_4b8
    :goto_4b8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_a

    :cond_4bc
    return-object v0

    nop

    :sswitch_data_4be
    .sparse-switch
        -0x5c71855e -> :sswitch_cd
        -0x48ff636d -> :sswitch_c1
        -0x3f826a28 -> :sswitch_b5
        -0x3468fa43 -> :sswitch_a9
        -0x2bc67c59 -> :sswitch_9d
        0xd1b -> :sswitch_92
        0x3595da -> :sswitch_87
        0x5a72f63 -> :sswitch_7c
        0x6855ce1 -> :sswitch_6f
        0x6909352 -> :sswitch_62
        0x15caa0f0 -> :sswitch_55
        0x36e741c9 -> :sswitch_48
        0x42841923 -> :sswitch_3b
        0x4cb7f6d5 -> :sswitch_2e
        0x6899f5a4 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_4fc
    .packed-switch 0x0
        :pswitch_4ac
        :pswitch_4a5
        :pswitch_44e
        :pswitch_3e9
        :pswitch_3db
        :pswitch_3c7
        :pswitch_34c
        :pswitch_336
        :pswitch_2ed
        :pswitch_2c5
        :pswitch_2b5
        :pswitch_181
        :pswitch_15a
        :pswitch_144
        :pswitch_f1
    .end packed-switch

    :sswitch_data_51e
    .sparse-switch
        -0x514d33ab -> :sswitch_129
        0x188db -> :sswitch_120
        0x32a007 -> :sswitch_117
        0x677c21c -> :sswitch_10e
        0x68ac462 -> :sswitch_105
    .end sparse-switch

    :pswitch_data_534
    .packed-switch 0x0
        :pswitch_13d
        :pswitch_13a
        :pswitch_137
        :pswitch_13a
        :pswitch_137
    .end packed-switch

    :sswitch_data_542
    .sparse-switch
        -0x24de7f50 -> :sswitch_394
        -0x187eb37f -> :sswitch_389
        -0xeee99f9 -> :sswitch_37e
        -0x81c562c -> :sswitch_373
        0x2e06d1 -> :sswitch_368
        0x36452d -> :sswitch_35d
    .end sparse-switch

    :pswitch_data_55c
    .packed-switch 0x0
        :pswitch_3be
        :pswitch_3b5
        :pswitch_3ac
        :pswitch_3a3
        :pswitch_3be
        :pswitch_3a3
    .end packed-switch

    :sswitch_data_56c
    .sparse-switch
        -0x57195dd5 -> :sswitch_41d
        -0x3d363934 -> :sswitch_412
        0x36723ff0 -> :sswitch_407
        0x641ec051 -> :sswitch_3fc
    .end sparse-switch

    :pswitch_data_57e
    .packed-switch 0x0
        :pswitch_446
        :pswitch_43d
        :pswitch_435
        :pswitch_42c
    .end packed-switch

    :sswitch_data_58a
    .sparse-switch
        -0x514d33ab -> :sswitch_48b
        0x188db -> :sswitch_482
        0x32a007 -> :sswitch_479
        0x677c21c -> :sswitch_470
        0x68ac462 -> :sswitch_467
    .end sparse-switch

    :pswitch_data_5a0
    .packed-switch 0x0
        :pswitch_49f
        :pswitch_49c
        :pswitch_499
        :pswitch_49c
        :pswitch_499
    .end packed-switch
.end method

.method public static k(Ljava/lang/String;Ly6/c$b;)J
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    sget-object v0, Ly6/c;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const-wide v4, 0x412e848000000000L    # 1000000.0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v1, :cond_7f

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    const-wide/16 v9, 0xe10

    mul-long v7, v7, v9

    long-to-double v7, v7

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    const-wide/16 v11, 0x3c

    mul-long v9, v9, v11

    long-to-double v9, v9

    add-double/2addr v7, v9

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    long-to-double v9, v9

    add-double/2addr v7, v9

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const-wide/16 v1, 0x0

    if-eqz p0, :cond_50

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v9

    goto :goto_51

    :cond_50
    move-wide v9, v1

    :goto_51
    add-double/2addr v7, v9

    const/4 p0, 0x5

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_63

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    long-to-float p0, v9

    iget v3, p1, Ly6/c$b;->a:F

    div-float/2addr p0, v3

    float-to-double v9, p0

    goto :goto_64

    :cond_63
    move-wide v9, v1

    :goto_64
    add-double/2addr v7, v9

    const/4 p0, 0x6

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7a

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    iget p0, p1, Ly6/c$b;->b:I

    int-to-double v2, p0

    div-double/2addr v0, v2

    iget p0, p1, Ly6/c$b;->a:F

    float-to-double p0, p0

    div-double v1, v0, p0

    :cond_7a
    add-double/2addr v7, v1

    mul-double v7, v7, v4

    double-to-long p0, v7

    return-wide p0

    :cond_7f
    sget-object v0, Ly6/c;->d:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_fd

    invoke-virtual {v0, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_10a

    :goto_a5
    const/4 v2, -0x1

    goto :goto_db

    :sswitch_a7
    const-string v0, "ms"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_db

    goto :goto_a5

    :sswitch_b0
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b9

    goto :goto_a5

    :cond_b9
    const/4 v2, 0x3

    goto :goto_db

    :sswitch_bb
    const-string v0, "m"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c4

    goto :goto_a5

    :cond_c4
    const/4 v2, 0x2

    goto :goto_db

    :sswitch_c6
    const-string v0, "h"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_cf

    goto :goto_a5

    :cond_cf
    const/4 v2, 0x1

    goto :goto_db

    :sswitch_d1
    const-string v0, "f"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_da

    goto :goto_a5

    :cond_da
    const/4 v2, 0x0

    :cond_db
    :goto_db
    packed-switch v2, :pswitch_data_120

    goto :goto_f9

    :pswitch_df
    const-wide p0, 0x408f400000000000L    # 1000.0

    :goto_e4
    div-double/2addr v8, p0

    goto :goto_f9

    :pswitch_e6
    iget p0, p1, Ly6/c$b;->c:I

    int-to-double p0, p0

    goto :goto_e4

    :pswitch_ea
    const-wide/high16 p0, 0x404e000000000000L    # 60.0

    :goto_ec
    mul-double v8, v8, p0

    goto :goto_f9

    :pswitch_ef
    const-wide p0, 0x40ac200000000000L    # 3600.0

    goto :goto_ec

    :pswitch_f5
    iget p0, p1, Ly6/c$b;->a:F

    float-to-double p0, p0

    goto :goto_e4

    :goto_f9
    mul-double v8, v8, v4

    double-to-long p0, v8

    return-wide p0

    :cond_fd
    new-instance p1, Lr6/f;

    const-string v0, "Malformed time expression: "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p1

    nop

    :sswitch_data_10a
    .sparse-switch
        0x66 -> :sswitch_d1
        0x68 -> :sswitch_c6
        0x6d -> :sswitch_bb
        0x74 -> :sswitch_b0
        0xda6 -> :sswitch_a7
    .end sparse-switch

    :pswitch_data_120
    .packed-switch 0x0
        :pswitch_f5
        :pswitch_ef
        :pswitch_ea
        :pswitch_e6
        :pswitch_df
    .end packed-switch
.end method

.method public static l(Lorg/xmlpull/v1/XmlPullParser;)Ly6/c$c;
    .registers 6

    const-string v0, "extent"

    invoke-static {p0, v0}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    return-object v0

    :cond_a
    sget-object v1, Ly6/c;->h:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    const-string v3, "TtmlDecoder"

    if-nez v2, :cond_22

    const-string v1, "Ignoring non-pixel tts extent: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_22
    const/4 v2, 0x1

    :try_start_23
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v4, Ly6/c$c;

    invoke-direct {v4, v2, v1}, Ly6/c$c;-><init>(II)V
    :try_end_3f
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_3f} :catch_40

    return-object v4

    :catch_40
    const-string v1, "Ignoring malformed tts extent: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    move-object/from16 v1, p0

    :try_start_2
    iget-object v0, v1, Ly6/c;->b:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    const-string v0, ""

    new-instance v8, Ly6/e;

    const-string v9, ""

    const v17, -0x800001

    const/high16 v18, -0x80000000

    const v10, -0x800001

    const v11, -0x800001

    const/high16 v12, -0x80000000

    const/high16 v13, -0x80000000

    const v14, -0x800001

    const v15, -0x800001

    const/high16 v16, -0x80000000

    invoke-direct/range {v8 .. v18}, Ly6/e;-><init>(Ljava/lang/String;FFIIFFIFI)V

    invoke-virtual {v6, v0, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Ljava/io/ByteArrayInputStream;

    const/4 v4, 0x0

    move/from16 v5, p1

    move-object/from16 v8, p3

    invoke-direct {v0, v8, v4, v5}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    const/4 v5, 0x0

    invoke-interface {v2, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance v8, Ljava/util/ArrayDeque;

    invoke-direct {v8}, Ljava/util/ArrayDeque;-><init>()V

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    sget-object v9, Ly6/c;->j:Ly6/c$b;
    :try_end_53
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_53} :catch_85
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_53} :catch_82

    sget-object v10, Ly6/c;->k:Ly6/c$a;

    move-object v11, v5

    move-object v4, v9

    move-object v12, v10

    const/4 v9, 0x0

    :goto_59
    const/4 v13, 0x1

    if-eq v0, v13, :cond_12e

    :try_start_5c
    invoke-virtual {v8}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ly6/d;

    const/4 v15, 0x2

    if-nez v9, :cond_119

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v14
    :try_end_69
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5c .. :try_end_69} :catch_85
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_69} :catch_82

    const-string v1, "tt"

    if-ne v0, v15, :cond_db

    :try_start_6d
    invoke-virtual {v1, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    invoke-static {v2}, Ly6/c;->g(Lorg/xmlpull/v1/XmlPullParser;)Ly6/c$b;

    move-result-object v4

    invoke-static {v2, v10}, Ly6/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ly6/c$a;)Ly6/c$a;

    move-result-object v12

    invoke-static {v2}, Ly6/c;->l(Lorg/xmlpull/v1/XmlPullParser;)Ly6/c$c;

    move-result-object v5

    :cond_7f
    move-object v1, v4

    move-object v4, v12

    goto :goto_88

    :catch_82
    move-exception v0

    goto/16 :goto_139

    :catch_85
    move-exception v0

    goto/16 :goto_141

    :goto_88
    invoke-static {v14}, Ly6/c;->d(Ljava/lang/String;)Z

    move-result v0
    :try_end_8c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6d .. :try_end_8c} :catch_85
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_8c} :catch_82

    const-string v12, "TtmlDecoder"

    if-nez v0, :cond_ae

    :try_start_90
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Ignoring unsupported tag: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_a8
    add-int/lit8 v9, v9, 0x1

    :cond_aa
    :goto_aa
    move-object v12, v4

    move-object v4, v1

    goto/16 :goto_123

    :cond_ae
    const-string v0, "head"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ba

    invoke-static/range {v2 .. v7}, Ly6/c;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/util/HashMap;Ly6/c$a;Ly6/c$c;Ljava/util/HashMap;Ljava/util/HashMap;)V
    :try_end_b9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_90 .. :try_end_b9} :catch_85
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_b9} :catch_82

    goto :goto_aa

    :cond_ba
    :try_start_ba
    invoke-static {v2, v13, v6, v1}, Ly6/c;->i(Lorg/xmlpull/v1/XmlPullParser;Ly6/d;Ljava/util/HashMap;Ly6/c$b;)Ly6/d;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    if-eqz v13, :cond_aa

    iget-object v14, v13, Ly6/d;->m:Ljava/util/ArrayList;

    if-nez v14, :cond_ce

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    iput-object v14, v13, Ly6/d;->m:Ljava/util/ArrayList;

    :cond_ce
    iget-object v13, v13, Ly6/d;->m:Ljava/util/ArrayList;

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d3
    .catch Lr6/f; {:try_start_ba .. :try_end_d3} :catch_d4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_ba .. :try_end_d3} :catch_85
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_d3} :catch_82

    goto :goto_aa

    :catch_d4
    move-exception v0

    :try_start_d5
    const-string v13, "Suppressing parser error"

    invoke-static {v0, v12, v13}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a8

    :cond_db
    const/4 v14, 0x4

    if-ne v0, v14, :cond_fa

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ly6/d;->a(Ljava/lang/String;)Ly6/d;

    move-result-object v0

    iget-object v1, v13, Ly6/d;->m:Ljava/util/ArrayList;

    if-nez v1, :cond_f4

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v13, Ly6/d;->m:Ljava/util/ArrayList;

    :cond_f4
    iget-object v1, v13, Ly6/d;->m:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_123

    :cond_fa
    const/4 v13, 0x3

    if-ne v0, v13, :cond_123

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    new-instance v11, Ly6/g;

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ly6/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v11, v0, v3, v6, v7}, Ly6/g;-><init>(Ly6/d;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V

    :cond_115
    invoke-virtual {v8}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    goto :goto_123

    :cond_119
    if-ne v0, v15, :cond_11e

    add-int/lit8 v9, v9, 0x1

    goto :goto_123

    :cond_11e
    const/4 v13, 0x3

    if-ne v0, v13, :cond_123

    add-int/lit8 v9, v9, -0x1

    :cond_123
    :goto_123
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    move-object/from16 v1, p0

    goto/16 :goto_59

    :cond_12e
    if-eqz v11, :cond_131

    return-object v11

    :cond_131
    new-instance v0, Lr6/f;

    const-string v1, "No TTML subtitles found"

    invoke-direct {v0, v1}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_139
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d5 .. :try_end_139} :catch_85
    .catch Ljava/io/IOException; {:try_start_d5 .. :try_end_139} :catch_82

    :goto_139
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected error when reading input."

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_141
    new-instance v1, Lr6/f;

    const-string v2, "Unable to decode source"

    invoke-direct {v1, v2, v0}, Lf5/f;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

###### Class y6.c.a (y6.c$a)
.class public final Ly6/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ly6/c$a;->a:I

    return-void
.end method

###### Class y6.c.b (y6.c$b)
.class public final Ly6/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:F

.field public final b:I

.field public final c:I


# direct methods
.method public constructor <init>(IFI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ly6/c$b;->a:F

    iput p1, p0, Ly6/c$b;->b:I

    iput p3, p0, Ly6/c$b;->c:I

    return-void
.end method

###### Class y6.c.C0395c (y6.c$c)
.class public final Ly6/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ly6/c$c;->a:I

    iput p2, p0, Ly6/c$c;->b:I

    return-void
.end method
