###### Class t4.d (t4.d)
.class public final Lt4/d;
.super Ljava/lang/Object;

# interfaces
.implements La5/s$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "La5/s$a<",
        "Lt4/c;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Lorg/xmlpull/v1/XmlPullParserFactory;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    :try_start_3
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    iput-object v0, p0, Lt4/d;->a:Lorg/xmlpull/v1/XmlPullParserFactory;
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


# virtual methods
.method public final a(Ljava/lang/String;La5/f;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;,
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lt4/d;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance p2, Lt4/d$d;

    const-string v2, "SmoothStreamingMedia"

    invoke-direct {p2, v1, p1, v2}, Lt4/d$a;-><init>(Lt4/d$a;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, p2, Lt4/d$d;->i:Lt4/c$a;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p2, Lt4/d$d;->j:Ljava/util/LinkedList;

    invoke-virtual {p2, v0}, Lt4/d$a;->e(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt4/c;
    :try_end_20
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_20} :catch_21

    return-object p1

    :catch_21
    move-exception p1

    new-instance p2, Lc4/b0;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

###### Class t4.d.a (t4.d$a)
.class public abstract Lt4/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lt4/d$a;

.field public final d:Ljava/util/LinkedList;


# direct methods
.method public constructor <init>(Lt4/d$a;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/d$a;->c:Lt4/d$a;

    iput-object p2, p0, Lt4/d$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lt4/d$a;->b:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lt4/d$a;->d:Ljava/util/LinkedList;

    return-void
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_13

    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    new-instance p1, Lc4/b0;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_13
    const/4 p0, -0x1

    return p0
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_13

    :try_start_7
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return-wide p0

    :catch_c
    move-exception p0

    new-instance p1, Lc4/b0;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_13
    return-wide p2
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_13

    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    new-instance p1, Lc4/b0;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_13
    new-instance p0, Lt4/d$b;

    invoke-direct {p0, p1}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

.method public abstract b()Ljava/lang/Object;
.end method

.method public final c(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lt4/d$a;->d:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1f

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-object p1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    return-object p1

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1f
    iget-object v0, p0, Lt4/d$a;->c:Lt4/d$a;

    if-nez v0, :cond_25

    const/4 p1, 0x0

    return-object p1

    :cond_25
    invoke-virtual {v0, p1}, Lt4/d$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public d(Ljava/lang/String;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final e(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;,
            Lc4/b0;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v4, :cond_95

    const/4 v5, 0x2

    if-eq v2, v5, :cond_38

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1e

    const/4 v3, 0x4

    if-eq v2, v3, :cond_15

    goto/16 :goto_90

    :cond_15
    if-eqz v0, :cond_90

    if-nez v1, :cond_90

    invoke-virtual {p0, p1}, Lt4/d$a;->k(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_90

    :cond_1e
    if-eqz v0, :cond_90

    if-lez v1, :cond_26

    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_90

    :cond_26
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1}, Lt4/d$a;->f(Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-virtual {p0, v2}, Lt4/d$a;->d(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_90

    invoke-virtual {p0}, Lt4/d$a;->b()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_38
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lt4/d$a;->b:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    invoke-virtual {p0, p1}, Lt4/d$a;->j(Lorg/xmlpull/v1/XmlPullParser;)V

    const/4 v0, 0x1

    goto :goto_90

    :cond_49
    if-eqz v0, :cond_90

    if-lez v1, :cond_50

    add-int/lit8 v1, v1, 0x1

    goto :goto_90

    :cond_50
    invoke-virtual {p0, v2}, Lt4/d$a;->d(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5a

    invoke-virtual {p0, p1}, Lt4/d$a;->j(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_90

    :cond_5a
    const-string v5, "QualityLevel"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, p0, Lt4/d$a;->a:Ljava/lang/String;

    if-eqz v5, :cond_6a

    new-instance v3, Lt4/d$f;

    invoke-direct {v3, p0, v6}, Lt4/d$f;-><init>(Lt4/d$a;Ljava/lang/String;)V

    goto :goto_85

    :cond_6a
    const-string v5, "Protection"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_78

    new-instance v3, Lt4/d$c;

    invoke-direct {v3, p0, v6, v5}, Lt4/d$a;-><init>(Lt4/d$a;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_85

    :cond_78
    const-string v5, "StreamIndex"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_85

    new-instance v3, Lt4/d$e;

    invoke-direct {v3, p0, v6}, Lt4/d$e;-><init>(Lt4/d$a;Ljava/lang/String;)V

    :cond_85
    :goto_85
    if-nez v3, :cond_89

    const/4 v1, 0x1

    goto :goto_90

    :cond_89
    invoke-virtual {v3, p1}, Lt4/d$a;->e(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lt4/d$a;->a(Ljava/lang/Object;)V

    :cond_90
    :goto_90
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto/16 :goto_2

    :cond_95
    return-object v3
.end method

.method public f(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    return-void
.end method

.method public abstract j(Lorg/xmlpull/v1/XmlPullParser;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation
.end method

.method public k(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    return-void
.end method

###### Class t4.d.b (t4.d$b)
.class public final Lt4/d$b;
.super Lc4/b0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const-string v0, "Missing required field: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class t4.d.c (t4.d$c)
.class public final Lt4/d$c;
.super Lt4/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public e:Z

.field public f:Ljava/util/UUID;

.field public g:[B


# virtual methods
.method public final b()Ljava/lang/Object;
    .registers 8

    new-instance v0, Lt4/c$a;

    iget-object v1, p0, Lt4/d$c;->f:Ljava/util/UUID;

    iget-object v2, p0, Lt4/d$c;->g:[B

    array-length v3, v2

    add-int/lit8 v3, v3, 0x20

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    sget v3, Ll4/a;->V:I

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/4 v3, 0x0

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    array-length v3, v2

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lt4/c$a;-><init>(Ljava/util/UUID;[B)V

    return-object v0
.end method

.method public final d(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "ProtectionHeader"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    const-string v0, "ProtectionHeader"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    const/4 p1, 0x0

    iput-boolean p1, p0, Lt4/d$c;->e:Z

    :cond_f
    return-void
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 5

    const-string v0, "ProtectionHeader"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    const/4 v0, 0x1

    iput-boolean v0, p0, Lt4/d$c;->e:Z

    const/4 v1, 0x0

    const-string v2, "SystemID"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7b

    if-ne v1, v2, :cond_30

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7d

    if-ne v1, v2, :cond_30

    invoke-static {v0, v0, p1}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_30
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    iput-object p1, p0, Lt4/d$c;->f:Ljava/util/UUID;

    :cond_36
    return-void
.end method

.method public final k(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    iget-boolean v0, p0, Lt4/d$c;->e:Z

    if-eqz v0, :cond_f

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    iput-object p1, p0, Lt4/d$c;->g:[B

    :cond_f
    return-void
.end method

###### Class t4.d.C0360d (t4.d$d)
.class public final Lt4/d$d;
.super Lt4/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public e:J

.field public f:J

.field public g:J

.field public h:Z

.field public i:Lt4/c$a;

.field public j:Ljava/util/LinkedList;


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p1, Lt4/c$b;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lt4/d$d;->j:Ljava/util/LinkedList;

    check-cast p1, Lt4/c$b;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_c
    instance-of v0, p1, Lt4/c$a;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lt4/d$d;->i:Lt4/c$a;

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    invoke-static {v0}, La1/h;->f(Z)V

    check-cast p1, Lt4/c$a;

    iput-object p1, p0, Lt4/d$d;->i:Lt4/c$a;

    :cond_1e
    return-void
.end method

.method public final b()Ljava/lang/Object;
    .registers 13

    iget-object v0, p0, Lt4/d$d;->j:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    new-array v11, v1, [Lt4/c$b;

    invoke-virtual {v0, v11}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v2, Lt4/c;

    iget-wide v3, p0, Lt4/d$d;->e:J

    iget-wide v5, p0, Lt4/d$d;->f:J

    iget-wide v7, p0, Lt4/d$d;->g:J

    iget-boolean v9, p0, Lt4/d$d;->h:Z

    iget-object v10, p0, Lt4/d$d;->i:Lt4/c$a;

    invoke-direct/range {v2 .. v11}, Lt4/c;-><init>(JJJZLt4/c$a;[Lt4/c$b;)V

    return-object v2
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const-string v0, "MajorVersion"

    invoke-static {p1, v0}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v0, "MinorVersion"

    invoke-static {p1, v0}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-wide/32 v0, 0x989680

    const-string v2, "TimeScale"

    invoke-static {p1, v2, v0, v1}, Lt4/d$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lt4/d$d;->e:J

    const/4 v0, 0x0

    const-string v1, "Duration"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5a

    :try_start_1e
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_1e .. :try_end_22} :catch_53

    iput-wide v3, p0, Lt4/d$d;->f:J

    const-string v1, "DVRWindowLength"

    const-wide/16 v3, 0x0

    invoke-static {p1, v1, v3, v4}, Lt4/d$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lt4/d$d;->g:J

    const-string v1, "LookaheadCount"

    invoke-static {p1, v1}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v1, "IsLive"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_40

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    goto :goto_41

    :cond_40
    const/4 p1, 0x0

    :goto_41
    iput-boolean p1, p0, Lt4/d$d;->h:Z

    iget-wide v0, p0, Lt4/d$d;->e:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v0, p0, Lt4/d$a;->d:Ljava/util/LinkedList;

    invoke-static {v2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :catch_53
    move-exception p1

    new-instance v0, Lc4/b0;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_5a
    new-instance p1, Lt4/d$b;

    invoke-direct {p1, v1}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class t4.d.e (t4.d$e)
.class public final Lt4/d$e;
.super Lt4/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Ljava/util/LinkedList;

.field public g:I

.field public h:J

.field public i:Ljava/lang/String;

.field public j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public k:J


# direct methods
.method public constructor <init>(Lt4/d$a;Ljava/lang/String;)V
    .registers 4

    const-string v0, "StreamIndex"

    invoke-direct {p0, p1, p2, v0}, Lt4/d$a;-><init>(Lt4/d$a;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lt4/d$e;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lt4/d$e;->f:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p1, Lt4/c$c;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lt4/d$e;->f:Ljava/util/LinkedList;

    check-cast p1, Lt4/c$c;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_b
    return-void
.end method

.method public final b()Ljava/lang/Object;
    .registers 13

    iget-object v0, p0, Lt4/d$e;->f:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    new-array v8, v1, [Lt4/c$c;

    invoke-virtual {v0, v8}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v2, Lt4/c$b;

    iget-object v4, p0, Lt4/d$e;->i:Ljava/lang/String;

    iget v5, p0, Lt4/d$e;->g:I

    iget-wide v6, p0, Lt4/d$e;->h:J

    iget-object v9, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    iget-wide v10, p0, Lt4/d$e;->k:J

    iget-object v3, p0, Lt4/d$e;->e:Ljava/lang/String;

    invoke-direct/range {v2 .. v11}, Lt4/c$b;-><init>(Ljava/lang/String;Ljava/lang/String;IJ[Lt4/c$c;Ljava/util/ArrayList;J)V

    return-object v2
.end method

.method public final d(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "c"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const-string v0, "c"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    if-eqz v0, :cond_86

    iget-object v0, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v4, "t"

    invoke-static {p1, v4, v1, v2}, Lt4/d$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v6, v4, v1

    if-nez v6, :cond_43

    if-nez v0, :cond_24

    const-wide/16 v4, 0x0

    goto :goto_43

    :cond_24
    iget-wide v4, p0, Lt4/d$e;->k:J

    cmp-long v6, v4, v1

    if-eqz v6, :cond_3b

    iget-object v4, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    sub-int/2addr v0, v3

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-wide v6, p0, Lt4/d$e;->k:J

    add-long/2addr v4, v6

    goto :goto_43

    :cond_3b
    new-instance p1, Lc4/b0;

    const-string v0, "Unable to infer start time"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_43
    :goto_43
    iget-object v0, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "d"

    invoke-static {p1, v0, v1, v2}, Lt4/d$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, p0, Lt4/d$e;->k:J

    const-string v0, "r"

    const-wide/16 v6, 0x1

    invoke-static {p1, v0, v6, v7}, Lt4/d$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long p1, v8, v6

    if-lez p1, :cond_6f

    iget-wide v6, p0, Lt4/d$e;->k:J

    cmp-long p1, v6, v1

    if-eqz p1, :cond_67

    goto :goto_6f

    :cond_67
    new-instance p1, Lc4/b0;

    const-string v0, "Repeated chunk with unspecified duration"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6f
    :goto_6f
    int-to-long v0, v3

    cmp-long p1, v0, v8

    if-gez p1, :cond_85

    iget-object p1, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    iget-wide v6, p0, Lt4/d$e;->k:J

    mul-long v6, v6, v0

    add-long/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_6f

    :cond_85
    return-void

    :cond_86
    const/4 v0, 0x0

    const-string v4, "Type"

    invoke-interface {p1, v0, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_13b

    const-string v6, "audio"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_9a

    const/4 v3, 0x0

    goto :goto_ac

    :cond_9a
    const-string v6, "video"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a3

    goto :goto_ac

    :cond_a3
    const-string v3, "text"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_12d

    const/4 v3, 0x2

    :goto_ac
    iput v3, p0, Lt4/d$e;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    iget-object v4, p0, Lt4/d$a;->d:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget v3, p0, Lt4/d$e;->g:I

    const-string v5, "Subtype"

    if-ne v3, v7, :cond_ce

    invoke-interface {p1, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c8

    goto :goto_d1

    :cond_c8
    new-instance p1, Lt4/d$b;

    invoke-direct {p1, v5}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ce
    invoke-interface {p1, v0, v5}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :goto_d1
    const-string v3, "Name"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "QualityLevels"

    invoke-static {p1, v3}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v3, "Url"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_127

    iput-object v5, p0, Lt4/d$e;->i:Ljava/lang/String;

    const-string v3, "MaxWidth"

    invoke-static {p1, v3}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v3, "MaxHeight"

    invoke-static {p1, v3}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v3, "DisplayWidth"

    invoke-static {p1, v3}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v3, "DisplayHeight"

    invoke-static {p1, v3}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    const-string v3, "Language"

    invoke-interface {p1, v0, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const-string v0, "TimeScale"

    invoke-static {p1, v0}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    int-to-long v3, p1

    iput-wide v3, p0, Lt4/d$e;->h:J

    cmp-long p1, v3, v1

    if-nez p1, :cond_11f

    invoke-virtual {p0, v0}, Lt4/d$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lt4/d$e;->h:J

    :cond_11f
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lt4/d$e;->j:Ljava/util/ArrayList;

    return-void

    :cond_127
    new-instance p1, Lt4/d$b;

    invoke-direct {p1, v3}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12d
    new-instance p1, Lc4/b0;

    const-string v0, "Invalid key value["

    const-string v1, "]"

    invoke-static {v0, v5, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13b
    new-instance p1, Lt4/d$b;

    invoke-direct {p1, v4}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class t4.d.f (t4.d$f)
.class public final Lt4/d$f;
.super Lt4/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field public final e:Ljava/util/LinkedList;

.field public f:I

.field public g:I

.field public h:Ljava/lang/String;

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lt4/d$a;Ljava/lang/String;)V
    .registers 4

    const-string v0, "QualityLevel"

    invoke-direct {p0, p1, p2, v0}, Lt4/d$a;-><init>(Lt4/d$a;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lt4/d$f;->e:Ljava/util/LinkedList;

    return-void
.end method

.method public static l(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const-string v0, "H264"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b0

    const-string v0, "X264"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b0

    const-string v0, "AVC1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b0

    const-string v0, "DAVC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto/16 :goto_b0

    :cond_22
    const-string v0, "AAC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ad

    const-string v0, "AACL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ad

    const-string v0, "AACH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ad

    const-string v0, "AACP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_ad

    :cond_43
    const-string v0, "TTML"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string p0, "application/ttml+xml"

    return-object p0

    :cond_4e
    const-string v0, "ac-3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_aa

    const-string v0, "dac3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    goto :goto_aa

    :cond_5f
    const-string v0, "ec-3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a7

    const-string v0, "dec3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_70

    goto :goto_a7

    :cond_70
    const-string v0, "dtsc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7b

    const-string p0, "audio/vnd.dts"

    return-object p0

    :cond_7b
    const-string v0, "dtsh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a4

    const-string v0, "dtsl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8c

    goto :goto_a4

    :cond_8c
    const-string v0, "dtse"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_97

    const-string p0, "audio/vnd.dts.hd;profile=lbr"

    return-object p0

    :cond_97
    const-string v0, "opus"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a2

    const-string p0, "audio/opus"

    return-object p0

    :cond_a2
    const/4 p0, 0x0

    return-object p0

    :cond_a4
    :goto_a4
    const-string p0, "audio/vnd.dts.hd"

    return-object p0

    :cond_a7
    :goto_a7
    const-string p0, "audio/eac3"

    return-object p0

    :cond_aa
    :goto_aa
    const-string p0, "audio/ac3"

    return-object p0

    :cond_ad
    :goto_ad
    const-string p0, "audio/mp4a-latm"

    return-object p0

    :cond_b0
    :goto_b0
    const-string p0, "video/avc"

    return-object p0
.end method


# virtual methods
.method public final b()Ljava/lang/Object;
    .registers 13

    iget-object v0, p0, Lt4/d$f;->e:Ljava/util/LinkedList;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    new-array v1, v1, [[B

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    :goto_11
    move-object v6, v1

    goto :goto_15

    :cond_13
    const/4 v1, 0x0

    goto :goto_11

    :goto_15
    new-instance v2, Lt4/c$c;

    iget v3, p0, Lt4/d$f;->f:I

    iget v4, p0, Lt4/d$f;->g:I

    iget-object v5, p0, Lt4/d$f;->h:Ljava/lang/String;

    iget v7, p0, Lt4/d$f;->i:I

    iget v8, p0, Lt4/d$f;->j:I

    iget v9, p0, Lt4/d$f;->k:I

    iget v10, p0, Lt4/d$f;->l:I

    iget-object v11, p0, Lt4/d$f;->m:Ljava/lang/String;

    invoke-direct/range {v2 .. v11}, Lt4/c$c;-><init>(IILjava/lang/String;[[BIIIILjava/lang/String;)V

    return-object v2
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const-string v0, "Type"

    invoke-virtual {p0, v0}, Lt4/d$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const-string v1, "Index"

    invoke-static {p1, v1}, Lt4/d$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lt4/d$f;->f:I

    const-string v1, "Bitrate"

    invoke-static {p1, v1}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lt4/d$f;->g:I

    const-string v1, "Language"

    invoke-virtual {p0, v1}, Lt4/d$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lt4/d$f;->m:Ljava/lang/String;

    const-string v1, "FourCC"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v0, v4, :cond_50

    const-string v5, "MaxHeight"

    invoke-static {p1, v5}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lt4/d$f;->j:I

    const-string v5, "MaxWidth"

    invoke-static {p1, v5}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    iput v5, p0, Lt4/d$f;->i:I

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4a

    invoke-static {v5}, Lt4/d$f;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lt4/d$f;->h:Ljava/lang/String;

    goto :goto_67

    :cond_4a
    new-instance p1, Lt4/d$b;

    invoke-direct {p1, v1}, Lt4/d$b;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
    iput v3, p0, Lt4/d$f;->j:I

    iput v3, p0, Lt4/d$f;->i:I

    invoke-interface {p1, v2, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5f

    invoke-static {v1}, Lt4/d$f;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_65

    :cond_5f
    if-nez v0, :cond_64

    const-string v1, "audio/mp4a-latm"

    goto :goto_65

    :cond_64
    move-object v1, v2

    :goto_65
    iput-object v1, p0, Lt4/d$f;->h:Ljava/lang/String;

    :goto_67
    if-nez v0, :cond_7a

    const-string v0, "SamplingRate"

    invoke-static {p1, v0}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lt4/d$f;->k:I

    const-string v0, "Channels"

    invoke-static {p1, v0}, Lt4/d$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lt4/d$f;->l:I

    goto :goto_7e

    :cond_7a
    iput v3, p0, Lt4/d$f;->k:I

    iput v3, p0, Lt4/d$f;->l:I

    :goto_7e
    const-string v0, "CodecPrivateData"

    invoke-interface {p1, v2, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_11b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11b

    invoke-static {p1}, Lb5/r;->f(Ljava/lang/String;)[B

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x4

    const/4 v5, 0x0

    if-gt v0, v1, :cond_97

    goto/16 :goto_108

    :cond_97
    const/4 v0, 0x0

    :goto_98
    sget-object v6, Lb5/b;->a:[B

    if-ge v0, v1, :cond_a6

    aget-byte v7, p1, v0

    aget-byte v6, v6, v0

    if-eq v7, v6, :cond_a3

    goto :goto_108

    :cond_a3
    add-int/lit8 v0, v0, 0x1

    goto :goto_98

    :cond_a6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :cond_ac
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v2, v1

    array-length v7, p1

    sub-int/2addr v7, v1

    :goto_b6
    if-gt v2, v7, :cond_ce

    array-length v8, p1

    sub-int/2addr v8, v2

    if-gt v8, v1, :cond_bd

    goto :goto_c8

    :cond_bd
    const/4 v8, 0x0

    :goto_be
    if-ge v8, v1, :cond_cf

    add-int v9, v2, v8

    aget-byte v9, p1, v9

    aget-byte v10, v6, v8

    if-eq v9, v10, :cond_cb

    :goto_c8
    add-int/lit8 v2, v2, 0x1

    goto :goto_b6

    :cond_cb
    add-int/lit8 v8, v8, 0x1

    goto :goto_be

    :cond_ce
    const/4 v2, -0x1

    :cond_cf
    if-ne v2, v3, :cond_ac

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v2, v1, [[B

    const/4 v1, 0x0

    :goto_d8
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_108

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    sub-int/2addr v6, v4

    if-ge v1, v6, :cond_fc

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_fd

    :cond_fc
    array-length v6, p1

    :goto_fd
    sub-int/2addr v6, v3

    new-array v7, v6, [B

    invoke-static {p1, v3, v7, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-object v7, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_d8

    :cond_108
    :goto_108
    iget-object v0, p0, Lt4/d$f;->e:Ljava/util/LinkedList;

    if-nez v2, :cond_110

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_110
    :goto_110
    array-length p1, v2

    if-ge v5, p1, :cond_11b

    aget-object p1, v2, v5

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_110

    :cond_11b
    return-void
.end method
