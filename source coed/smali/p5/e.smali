###### Class p5.e (p5.e)
.class public final Lp5/e;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/lang/String;

.field public static final c:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "Camera:MicroVideo"

    const-string v1, "GCamera:MicroVideo"

    const-string v2, "Camera:MotionPhoto"

    const-string v3, "GCamera:MotionPhoto"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lp5/e;->a:[Ljava/lang/String;

    const-string v0, "Camera:MicroVideoPresentationTimestampUs"

    const-string v1, "GCamera:MicroVideoPresentationTimestampUs"

    const-string v2, "Camera:MotionPhotoPresentationTimestampUs"

    const-string v3, "GCamera:MotionPhotoPresentationTimestampUs"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lp5/e;->b:[Ljava/lang/String;

    const-string v0, "Camera:MicroVideoOffset"

    const-string v1, "GCamera:MicroVideoOffset"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lp5/e;->c:[Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lp5/b;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    new-instance v1, Ljava/io/StringReader;

    move-object/from16 v2, p0

    invoke-direct {v1, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v1, "x:xmpmeta"

    invoke-static {v0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_da

    sget-object v2, Lq9/r;->b:Lq9/r$b;

    sget-object v2, Lq9/l0;->e:Lq9/l0;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v6, v4

    :cond_28
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    const-string v8, "rdf:Description"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a6

    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_35
    const/4 v7, 0x4

    if-ge v6, v7, :cond_d3

    sget-object v8, Lp5/e;->a:[Ljava/lang/String;

    aget-object v8, v8, v6

    invoke-static {v0, v8}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_a3

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v8, 0x1

    if-ne v6, v8, :cond_d3

    const/4 v6, 0x0

    :goto_4a
    if-ge v6, v7, :cond_60

    sget-object v9, Lp5/e;->b:[Ljava/lang/String;

    aget-object v9, v9, v6

    invoke-static {v0, v9}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_62

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v9, -0x1

    cmp-long v11, v6, v9

    if-nez v11, :cond_65

    :cond_60
    move-wide v6, v4

    goto :goto_65

    :cond_62
    add-int/lit8 v6, v6, 0x1

    goto :goto_4a

    :cond_65
    :goto_65
    const/4 v9, 0x0

    :goto_66
    const/4 v10, 0x2

    if-ge v9, v10, :cond_9e

    sget-object v11, Lp5/e;->c:[Ljava/lang/String;

    aget-object v11, v11, v9

    invoke-static {v0, v11}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_9b

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    new-instance v16, Lp5/b$a;

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    const-string v17, "image/jpeg"

    invoke-direct/range {v16 .. v21}, Lp5/b$a;-><init>(Ljava/lang/String;JJ)V

    move-object/from16 v9, v16

    new-instance v12, Lp5/b$a;

    const-string v13, "video/mp4"

    const-wide/16 v16, 0x0

    invoke-direct/range {v12 .. v17}, Lp5/b$a;-><init>(Ljava/lang/String;JJ)V

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v9, v11, v2

    aput-object v12, v11, v8

    invoke-static {v11}, La1/h;->e([Ljava/lang/Object;)V

    invoke-static {v10, v11}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v2

    goto :goto_c7

    :cond_9b
    add-int/lit8 v9, v9, 0x1

    goto :goto_66

    :cond_9e
    sget-object v2, Lq9/r;->b:Lq9/r$b;

    sget-object v2, Lq9/l0;->e:Lq9/l0;

    goto :goto_c7

    :cond_a3
    add-int/lit8 v6, v6, 0x1

    goto :goto_35

    :cond_a6
    const-string v8, "Container:Directory"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_b7

    const-string v2, "Container"

    const-string v8, "Item"

    invoke-static {v0, v2, v8}, Lp5/e;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lq9/l0;

    move-result-object v2

    goto :goto_c7

    :cond_b7
    const-string v8, "GContainer:Directory"

    invoke-static {v0, v8}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c7

    const-string v2, "GContainer"

    const-string v8, "GContainerItem"

    invoke-static {v0, v2, v8}, Lp5/e;->b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lq9/l0;

    move-result-object v2

    :cond_c7
    :goto_c7
    invoke-static {v0, v1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_28

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d4

    :cond_d3
    return-object v3

    :cond_d4
    new-instance v0, Lp5/b;

    invoke-direct {v0, v6, v7, v2}, Lp5/b;-><init>(JLq9/l0;)V

    return-object v0

    :cond_da
    const-string v0, "Couldn\'t find xmp metadata"

    invoke-static {v3, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
.end method

.method public static b(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Lq9/l0;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    new-instance v0, Lq9/r$a;

    invoke-direct {v0}, Lq9/r$a;-><init>()V

    const-string v1, ":Item"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ":Directory"

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_13
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-static {p0, v1}, Ld7/c;->e(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_67

    const-string v2, ":Mime"

    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ":Semantic"

    invoke-virtual {p2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ":Length"

    invoke-virtual {p2, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ":Padding"

    invoke-virtual {p2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v2}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v3}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v4}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v5}, Ld7/c;->c(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v7, :cond_64

    if-nez v2, :cond_49

    goto :goto_64

    :cond_49
    new-instance v6, Lp5/b$a;

    const-wide/16 v8, 0x0

    if-eqz v3, :cond_54

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_55

    :cond_54
    move-wide v2, v8

    :goto_55
    if-eqz v4, :cond_5b

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    :cond_5b
    move-wide v10, v8

    move-wide v8, v2

    invoke-direct/range {v6 .. v11}, Lp5/b$a;-><init>(Ljava/lang/String;JJ)V

    invoke-virtual {v0, v6}, Lq9/r$a;->b(Ljava/lang/Object;)V

    goto :goto_67

    :cond_64
    :goto_64
    sget-object p0, Lq9/l0;->e:Lq9/l0;

    return-object p0

    :cond_67
    :goto_67
    invoke-static {p0, p1}, Ld7/c;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {v0}, Lq9/r$a;->c()Lq9/l0;

    move-result-object p0

    return-object p0
.end method
