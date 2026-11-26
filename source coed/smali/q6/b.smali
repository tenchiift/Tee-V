###### Class q6.b (q6.b)
.class public Lq6/b;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/z$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/z$a<",
        "Lq6/a;",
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

    iput-object v0, p0, Lq6/b;->a:Lorg/xmlpull/v1/XmlPullParserFactory;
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
.method public bridge synthetic a(Landroid/net/Uri;Lc7/k;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lq6/b;->b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/net/Uri;Ljava/io/InputStream;)Lq6/a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lq6/b;->a:Lorg/xmlpull/v1/XmlPullParserFactory;

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    invoke-interface {v1, p2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-instance p2, Lq6/b$e;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lq6/b$e;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lq6/b$a;->e(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq6/a;
    :try_end_19
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_19} :catch_1a

    return-object p1

    :catch_1a
    move-exception p1

    invoke-static {p1, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1
.end method

###### Class q6.b.a (q6.b$a)
.class public abstract Lq6/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lq6/b$a;

.field public final d:Ljava/util/LinkedList;


# direct methods
.method public constructor <init>(Lq6/b$a;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq6/b$a;->c:Lq6/b$a;

    iput-object p2, p0, Lq6/b$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lq6/b$a;->b:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lq6/b$a;->d:Ljava/util/LinkedList;

    return-void
.end method

.method public static g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_12

    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    invoke-static {p0, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_12
    const/4 p0, -0x1

    return p0
.end method

.method public static h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_12

    :try_start_7
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return-wide p0

    :catch_c
    move-exception p0

    invoke-static {p0, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_12
    return-wide p2
.end method

.method public static i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_12

    :try_start_7
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/NumberFormatException; {:try_start_7 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    invoke-static {p0, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_12
    new-instance p0, Lq6/b$b;

    invoke-direct {p0, p1}, Lq6/b$b;-><init>(Ljava/lang/String;)V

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
    iget-object v1, p0, Lq6/b$a;->d:Ljava/util/LinkedList;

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
    iget-object v0, p0, Lq6/b$a;->c:Lq6/b$a;

    if-nez v0, :cond_25

    const/4 p1, 0x0

    return-object p1

    :cond_25
    invoke-virtual {v0, p1}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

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
            Ljava/io/IOException;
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

    invoke-virtual {p0, p1}, Lq6/b$a;->k(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_90

    :cond_1e
    if-eqz v0, :cond_90

    if-lez v1, :cond_26

    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_90

    :cond_26
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p1}, Lq6/b$a;->f(Lorg/xmlpull/v1/XmlPullParser;)V

    invoke-virtual {p0, v2}, Lq6/b$a;->d(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_90

    invoke-virtual {p0}, Lq6/b$a;->b()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_38
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lq6/b$a;->b:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    invoke-virtual {p0, p1}, Lq6/b$a;->j(Lorg/xmlpull/v1/XmlPullParser;)V

    const/4 v0, 0x1

    goto :goto_90

    :cond_49
    if-eqz v0, :cond_90

    if-lez v1, :cond_50

    add-int/lit8 v1, v1, 0x1

    goto :goto_90

    :cond_50
    invoke-virtual {p0, v2}, Lq6/b$a;->d(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5a

    invoke-virtual {p0, p1}, Lq6/b$a;->j(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_90

    :cond_5a
    const-string v5, "QualityLevel"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    iget-object v7, p0, Lq6/b$a;->a:Ljava/lang/String;

    if-eqz v6, :cond_6a

    new-instance v3, Lq6/b$d;

    invoke-direct {v3, p0, v7, v5}, Lq6/b$a;-><init>(Lq6/b$a;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_85

    :cond_6a
    const-string v5, "Protection"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_78

    new-instance v3, Lq6/b$c;

    invoke-direct {v3, p0, v7, v5}, Lq6/b$a;-><init>(Lq6/b$a;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_85

    :cond_78
    const-string v5, "StreamIndex"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_85

    new-instance v3, Lq6/b$f;

    invoke-direct {v3, p0, v7}, Lq6/b$f;-><init>(Lq6/b$a;Ljava/lang/String;)V

    :cond_85
    :goto_85
    if-nez v3, :cond_89

    const/4 v1, 0x1

    goto :goto_90

    :cond_89
    invoke-virtual {v3, p1}, Lq6/b$a;->e(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lq6/b$a;->a(Ljava/lang/Object;)V

    :cond_90
    :goto_90
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto/16 :goto_2

    :cond_95
    return-object v3
.end method

.method public f(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 2

    return-void
.end method

.method public abstract j(Lorg/xmlpull/v1/XmlPullParser;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation
.end method

.method public k(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 2

    return-void
.end method

.method public final l(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lq6/b$a;->d:Ljava/util/LinkedList;

    invoke-static {p2, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class q6.b.C0311b (q6.b$b)
.class public final Lq6/b$b;
.super Lc5/c1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 5

    const-string v0, "Missing required field: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    return-void
.end method

###### Class q6.b.c (q6.b$c)
.class public final Lq6/b$c;
.super Lq6/b$a;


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
    .registers 14

    new-instance v0, Lq6/a$a;

    iget-object v1, p0, Lq6/b$c;->f:Ljava/util/UUID;

    iget-object v2, p0, Lq6/b$c;->g:[B

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Ls5/g;->a(Ljava/util/UUID;[Ljava/util/UUID;[B)[B

    move-result-object v2

    iget-object v3, p0, Lq6/b$c;->g:[B

    new-instance v4, Ls5/k;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v12, 0x0

    const/4 v6, 0x0

    :goto_16
    array-length v7, v3

    if-ge v6, v7, :cond_22

    aget-byte v7, v3, v6

    int-to-char v7, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x2

    goto :goto_16

    :cond_22
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "<KID>"

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x5

    add-int/2addr v5, v6

    const-string v7, "</KID>"

    invoke-virtual {v3, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v3, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v12}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v8

    aget-byte v3, v8, v12

    const/4 v5, 0x3

    aget-byte v7, v8, v5

    aput-byte v7, v8, v12

    aput-byte v3, v8, v5

    const/4 v3, 0x1

    aget-byte v5, v8, v3

    const/4 v7, 0x2

    aget-byte v9, v8, v7

    aput-byte v9, v8, v3

    aput-byte v5, v8, v7

    const/4 v5, 0x4

    aget-byte v7, v8, v5

    aget-byte v9, v8, v6

    aput-byte v9, v8, v5

    aput-byte v7, v8, v6

    const/4 v5, 0x6

    aget-byte v6, v8, v5

    const/4 v7, 0x7

    aget-byte v9, v8, v7

    aput-byte v9, v8, v5

    aput-byte v6, v8, v7

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Ls5/k;-><init>(ZLjava/lang/String;I[BII[B)V

    new-array v3, v3, [Ls5/k;

    aput-object v4, v3, v12

    invoke-direct {v0, v1, v2, v3}, Lq6/a$a;-><init>(Ljava/util/UUID;[B[Ls5/k;)V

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

    iput-boolean p1, p0, Lq6/b$c;->e:Z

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

    iput-boolean v0, p0, Lq6/b$c;->e:Z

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

    iput-object p1, p0, Lq6/b$c;->f:Ljava/util/UUID;

    :cond_36
    return-void
.end method

.method public final k(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 3

    iget-boolean v0, p0, Lq6/b$c;->e:Z

    if-eqz v0, :cond_f

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    iput-object p1, p0, Lq6/b$c;->g:[B

    :cond_f
    return-void
.end method

###### Class q6.b.d (q6.b$d)
.class public final Lq6/b$d;
.super Lq6/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public e:Lcom/google/android/exoplayer2/Format;


# direct methods
.method public static m(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 13

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_bb

    sget v1, Ld7/j0;->a:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    new-array v2, v1, [B

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_17
    const/4 v5, 0x4

    if-ge v4, v1, :cond_39

    mul-int/lit8 v6, v4, 0x2

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v7

    shl-int/lit8 v5, v7, 0x4

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6, v8}, Ljava/lang/Character;->digit(CI)I

    move-result v6

    add-int/2addr v6, v5

    int-to-byte v5, v6

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_39
    if-gt v1, v5, :cond_3c

    goto :goto_47

    :cond_3c
    const/4 p0, 0x0

    :goto_3d
    sget-object v4, Ld7/c;->a:[B

    if-ge p0, v5, :cond_4d

    aget-byte v6, v2, p0

    aget-byte v4, v4, p0

    if-eq v6, v4, :cond_4a

    :goto_47
    const/4 p0, 0x0

    goto/16 :goto_b2

    :cond_4a
    add-int/lit8 p0, p0, 0x1

    goto :goto_3d

    :cond_4d
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    :cond_53
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v6, v5

    add-int/lit8 v7, v1, -0x4

    :goto_5d
    const/4 v8, -0x1

    if-gt v6, v7, :cond_76

    sub-int v9, v1, v6

    if-gt v9, v5, :cond_65

    goto :goto_70

    :cond_65
    const/4 v9, 0x0

    :goto_66
    if-ge v9, v5, :cond_77

    add-int v10, v6, v9

    aget-byte v10, v2, v10

    aget-byte v11, v4, v9

    if-eq v10, v11, :cond_73

    :goto_70
    add-int/lit8 v6, v6, 0x1

    goto :goto_5d

    :cond_73
    add-int/lit8 v9, v9, 0x1

    goto :goto_66

    :cond_76
    const/4 v6, -0x1

    :cond_77
    if-ne v6, v8, :cond_53

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [[B

    const/4 v5, 0x0

    :goto_80
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_b1

    invoke-virtual {p0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ge v5, v7, :cond_a5

    add-int/lit8 v7, v5, 0x1

    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_a6

    :cond_a5
    move v7, v1

    :goto_a6
    sub-int/2addr v7, v6

    new-array v8, v7, [B

    invoke-static {v2, v6, v8, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-object v8, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_80

    :cond_b1
    move-object p0, v4

    :goto_b2
    if-nez p0, :cond_b8

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_b8
    invoke-static {v0, p0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    :cond_bb
    return-object v0
.end method


# virtual methods
.method public final b()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lq6/b$d;->e:Lcom/google/android/exoplayer2/Format;

    return-object v0
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const/4 v1, 0x0

    const-string v2, "FourCC"

    invoke-interface {p1, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_191

    const-string v2, "H264"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const-string v4, "audio/mp4a-latm"

    if-nez v2, :cond_ca

    const-string v2, "X264"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_ca

    const-string v2, "AVC1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_ca

    const-string v2, "DAVC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    goto/16 :goto_ca

    :cond_32
    const-string v2, "AAC"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c8

    const-string v2, "AACL"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c8

    const-string v2, "AACH"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c8

    const-string v2, "AACP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_54

    goto/16 :goto_c8

    :cond_54
    const-string v2, "TTML"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c5

    const-string v2, "DFXP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_66

    goto/16 :goto_c5

    :cond_66
    const-string v2, "ac-3"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c2

    const-string v2, "dac3"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_77

    goto :goto_c2

    :cond_77
    const-string v2, "ec-3"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_bf

    const-string v2, "dec3"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_88

    goto :goto_bf

    :cond_88
    const-string v2, "dtsc"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_93

    const-string v2, "audio/vnd.dts"

    goto :goto_cc

    :cond_93
    const-string v2, "dtsh"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_bc

    const-string v2, "dtsl"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a4

    goto :goto_bc

    :cond_a4
    const-string v2, "dtse"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_af

    const-string v2, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_cc

    :cond_af
    const-string v2, "opus"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ba

    const-string v2, "audio/opus"

    goto :goto_cc

    :cond_ba
    move-object v2, v1

    goto :goto_cc

    :cond_bc
    :goto_bc
    const-string v2, "audio/vnd.dts.hd"

    goto :goto_cc

    :cond_bf
    :goto_bf
    const-string v2, "audio/eac3"

    goto :goto_cc

    :cond_c2
    :goto_c2
    const-string v2, "audio/ac3"

    goto :goto_cc

    :cond_c5
    :goto_c5
    const-string v2, "application/ttml+xml"

    goto :goto_cc

    :cond_c8
    :goto_c8
    move-object v2, v4

    goto :goto_cc

    :cond_ca
    :goto_ca
    const-string v2, "video/avc"

    :goto_cc
    const-string v3, "Type"

    invoke-virtual {p0, v3}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v5, 0x2

    const-string v6, "CodecPrivateData"

    if-ne v3, v5, :cond_fc

    invoke-interface {p1, v1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lq6/b$d;->m(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    const-string v4, "video/mp4"

    iput-object v4, v0, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    const-string v4, "MaxWidth"

    invoke-static {p1, v4}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lcom/google/android/exoplayer2/Format$b;->p:I

    const-string v4, "MaxHeight"

    invoke-static {p1, v4}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput-object v3, v0, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    goto :goto_163

    :cond_fc
    const/4 v5, 0x1

    if-ne v3, v5, :cond_135

    if-nez v2, :cond_102

    move-object v2, v4

    :cond_102
    const-string v3, "Channels"

    invoke-static {p1, v3}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v3

    const-string v5, "SamplingRate"

    invoke-static {p1, v5}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v1, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lq6/b$d;->m(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_12a

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12a

    invoke-static {v5, v3}, Le5/a;->a(II)[B

    move-result-object v4

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    :cond_12a
    const-string v4, "audio/mp4"

    iput-object v4, v0, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    iput v3, v0, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v5, v0, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v6, v0, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    goto :goto_163

    :cond_135
    const/4 v4, 0x3

    const-string v5, "application/mp4"

    if-ne v3, v4, :cond_161

    const-string v3, "Subtype"

    invoke-virtual {p0, v3}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_15b

    const-string v4, "CAPT"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_158

    const-string v4, "DESC"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_155

    goto :goto_15b

    :cond_155
    const/16 v3, 0x400

    goto :goto_15c

    :cond_158
    const/16 v3, 0x40

    goto :goto_15c

    :cond_15b
    :goto_15b
    const/4 v3, 0x0

    :goto_15c
    iput-object v5, v0, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    iput v3, v0, Lcom/google/android/exoplayer2/Format$b;->e:I

    goto :goto_163

    :cond_161
    iput-object v5, v0, Lcom/google/android/exoplayer2/Format$b;->j:Ljava/lang/String;

    :goto_163
    const-string v3, "Index"

    invoke-interface {p1, v1, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v1, "Name"

    invoke-virtual {p0, v1}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->b:Ljava/lang/String;

    iput-object v2, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    const-string v1, "Bitrate"

    invoke-static {p1, v1}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->f:I

    const-string p1, "Language"

    invoke-virtual {p0, p1}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, v0, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object p1, p0, Lq6/b$d;->e:Lcom/google/android/exoplayer2/Format;

    return-void

    :cond_191
    new-instance p1, Lq6/b$b;

    invoke-direct {p1, v2}, Lq6/b$b;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class q6.b.e (q6.b$e)
.class public final Lq6/b$e;
.super Lq6/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final e:Ljava/util/LinkedList;

.field public f:I

.field public g:I

.field public h:J

.field public i:J

.field public j:J

.field public k:I

.field public l:Z

.field public m:Lq6/a$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    const-string v0, "SmoothStreamingMedia"

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lq6/b$a;-><init>(Lq6/b$a;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    iput p1, p0, Lq6/b$e;->k:I

    iput-object v1, p0, Lq6/b$e;->m:Lq6/a$a;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lq6/b$e;->e:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p1, Lq6/a$b;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lq6/b$e;->e:Ljava/util/LinkedList;

    check-cast p1, Lq6/a$b;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_c
    instance-of v0, p1, Lq6/a$a;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lq6/b$e;->m:Lq6/a$a;

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    invoke-static {v0}, Ld7/a;->d(Z)V

    check-cast p1, Lq6/a$a;

    iput-object p1, p0, Lq6/b$e;->m:Lq6/a$a;

    :cond_1e
    return-void
.end method

.method public final b()Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    iget-object v1, v0, Lq6/b$e;->e:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v2

    new-array v13, v2, [Lq6/a$b;

    invoke-virtual {v1, v13}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v1, v0, Lq6/b$e;->m:Lq6/a$a;

    if-eqz v1, :cond_4f

    new-instance v3, Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-instance v4, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    iget-object v5, v1, Lq6/a$a;->a:Ljava/util/UUID;

    iget-object v1, v1, Lq6/a$a;->b:[B

    const/4 v6, 0x0

    const-string v7, "video/mp4"

    invoke-direct {v4, v5, v6, v7, v1}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    const/4 v1, 0x1

    new-array v5, v1, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    invoke-direct {v3, v5}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>([Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    const/4 v4, 0x0

    :goto_29
    if-ge v4, v2, :cond_4f

    aget-object v5, v13, v4

    iget v7, v5, Lq6/a$b;->a:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_34

    if-ne v7, v1, :cond_4c

    :cond_34
    iget-object v5, v5, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    const/4 v7, 0x0

    :goto_37
    array-length v8, v5

    if-ge v7, v8, :cond_4c

    aget-object v8, v5, v7

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v8

    iput-object v3, v8, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-instance v9, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v9, v8}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aput-object v9, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_37

    :cond_4c
    add-int/lit8 v4, v4, 0x1

    goto :goto_29

    :cond_4f
    new-instance v3, Lq6/a;

    iget v4, v0, Lq6/b$e;->f:I

    iget v5, v0, Lq6/b$e;->g:I

    iget-wide v10, v0, Lq6/b$e;->h:J

    iget-wide v6, v0, Lq6/b$e;->i:J

    iget-wide v1, v0, Lq6/b$e;->j:J

    iget v12, v0, Lq6/b$e;->k:I

    iget-boolean v14, v0, Lq6/b$e;->l:Z

    move v15, v12

    iget-object v12, v0, Lq6/b$e;->m:Lq6/a$a;

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    const-wide/16 v18, 0x0

    cmp-long v8, v6, v18

    if-nez v8, :cond_70

    move-wide/from16 v20, v16

    goto :goto_79

    :cond_70
    const-wide/32 v8, 0xf4240

    invoke-static/range {v6 .. v11}, Ld7/j0;->K(JJJ)J

    move-result-wide v6

    move-wide/from16 v20, v6

    :goto_79
    cmp-long v6, v1, v18

    if-nez v6, :cond_84

    :goto_7d
    move v11, v14

    move v10, v15

    move-wide/from16 v8, v16

    move-wide/from16 v6, v20

    goto :goto_8d

    :cond_84
    const-wide/32 v8, 0xf4240

    move-wide v6, v1

    invoke-static/range {v6 .. v11}, Ld7/j0;->K(JJJ)J

    move-result-wide v16

    goto :goto_7d

    :goto_8d
    invoke-direct/range {v3 .. v13}, Lq6/a;-><init>(IIJJIZLq6/a$a;[Lq6/a$b;)V

    return-object v3
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const-string v0, "MajorVersion"

    invoke-static {p1, v0}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$e;->f:I

    const-string v0, "MinorVersion"

    invoke-static {p1, v0}, Lq6/b$a;->i(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$e;->g:I

    const-wide/32 v0, 0x989680

    const-string v2, "TimeScale"

    invoke-static {p1, v2, v0, v1}, Lq6/b$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lq6/b$e;->h:J

    const/4 v0, 0x0

    const-string v1, "Duration"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5c

    :try_start_24
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_28
    .catch Ljava/lang/NumberFormatException; {:try_start_24 .. :try_end_28} :catch_56

    iput-wide v3, p0, Lq6/b$e;->i:J

    const-string v1, "DVRWindowLength"

    const-wide/16 v3, 0x0

    invoke-static {p1, v1, v3, v4}, Lq6/b$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lq6/b$e;->j:J

    const-string v1, "LookaheadCount"

    invoke-static {p1, v1}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lq6/b$e;->k:I

    const-string v1, "IsLive"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_49

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    goto :goto_4a

    :cond_49
    const/4 p1, 0x0

    :goto_4a
    iput-boolean p1, p0, Lq6/b$e;->l:Z

    iget-wide v0, p0, Lq6/b$e;->h:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lq6/b$a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :catch_56
    move-exception p1

    invoke-static {p1, v0}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_5c
    new-instance p1, Lq6/b$b;

    invoke-direct {p1, v1}, Lq6/b$b;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class q6.b.f (q6.b$f)
.class public final Lq6/b$f;
.super Lq6/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Ljava/util/LinkedList;

.field public g:I

.field public h:Ljava/lang/String;

.field public i:J

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:Ljava/lang/String;

.field public q:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public r:J


# direct methods
.method public constructor <init>(Lq6/b$a;Ljava/lang/String;)V
    .registers 4

    const-string v0, "StreamIndex"

    invoke-direct {p0, p1, p2, v0}, Lq6/b$a;-><init>(Lq6/b$a;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lq6/b$f;->e:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lq6/b$f;->f:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 3

    instance-of v0, p1, Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lq6/b$f;->f:Ljava/util/LinkedList;

    check-cast p1, Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_b
    return-void
.end method

.method public final b()Ljava/lang/Object;
    .registers 31

    move-object/from16 v0, p0

    iget-object v1, v0, Lq6/b$f;->f:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    new-instance v3, Lq6/a$b;

    iget-object v5, v0, Lq6/b$f;->k:Ljava/lang/String;

    iget v6, v0, Lq6/b$f;->g:I

    iget-object v7, v0, Lq6/b$f;->h:Ljava/lang/String;

    iget-wide v8, v0, Lq6/b$f;->i:J

    iget-object v1, v0, Lq6/b$f;->j:Ljava/lang/String;

    iget v4, v0, Lq6/b$f;->l:I

    iget v14, v0, Lq6/b$f;->m:I

    iget v15, v0, Lq6/b$f;->n:I

    move/from16 v16, v14

    iget v14, v0, Lq6/b$f;->o:I

    move/from16 v17, v15

    iget-object v15, v0, Lq6/b$f;->p:Ljava/lang/String;

    iget-object v10, v0, Lq6/b$f;->q:Ljava/util/ArrayList;

    iget-wide v11, v0, Lq6/b$f;->r:J

    sget v13, Ld7/j0;->a:I

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v13

    move-wide/from16 v18, v11

    new-array v11, v13, [J

    move-object/from16 v21, v1

    move-object/from16 v20, v2

    const-wide/32 v1, 0xf4240

    const-wide/16 v22, 0x0

    cmp-long v24, v8, v1

    if-ltz v24, :cond_61

    rem-long v25, v8, v1

    cmp-long v27, v25, v22

    if-nez v27, :cond_61

    div-long v1, v8, v1

    const/4 v12, 0x0

    :goto_4b
    if-ge v12, v13, :cond_5e

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Long;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v22

    div-long v22, v22, v1

    aput-wide v22, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_4b

    :cond_5e
    move-object v1, v10

    move-object v2, v11

    goto :goto_9f

    :cond_61
    if-gez v24, :cond_7e

    rem-long v24, v1, v8

    cmp-long v26, v24, v22

    if-nez v26, :cond_7e

    div-long/2addr v1, v8

    const/4 v12, 0x0

    :goto_6b
    if-ge v12, v13, :cond_5e

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Long;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v22

    mul-long v22, v22, v1

    aput-wide v22, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_6b

    :cond_7e
    long-to-double v1, v1

    move/from16 v22, v13

    long-to-double v12, v8

    div-double/2addr v1, v12

    move/from16 v13, v22

    const/4 v12, 0x0

    :goto_86
    if-ge v12, v13, :cond_5e

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Ljava/lang/Long;

    move-wide/from16 v23, v1

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-double v1, v1

    mul-double v1, v1, v23

    double-to-long v1, v1

    aput-wide v1, v11, v12

    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v1, v23

    goto :goto_86

    :goto_9f
    const-wide/32 v10, 0xf4240

    move-wide v12, v8

    move-wide/from16 v8, v18

    invoke-static/range {v8 .. v13}, Ld7/j0;->K(JJJ)J

    move-result-wide v8

    move v11, v4

    iget-object v4, v0, Lq6/b$f;->e:Ljava/lang/String;

    move-wide/from16 v28, v12

    move/from16 v12, v16

    move-object/from16 v16, v20

    move-wide/from16 v19, v8

    move-wide/from16 v8, v28

    move-object/from16 v18, v2

    move/from16 v13, v17

    move-object/from16 v10, v21

    move-object/from16 v17, v1

    invoke-direct/range {v3 .. v20}, Lq6/a$b;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;JLjava/lang/String;IIIILjava/lang/String;[Lcom/google/android/exoplayer2/Format;Ljava/util/List;[JJ)V

    return-object v3
.end method

.method public final d(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "c"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final j(Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const-string v0, "c"

    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lq6/b$f;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v5, "t"

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static {p1, v5, v6, v7}, Lq6/b$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v8

    cmp-long v5, v8, v6

    if-nez v5, :cond_48

    if-nez v0, :cond_2a

    const-wide/16 v8, 0x0

    goto :goto_48

    :cond_2a
    iget-wide v8, p0, Lq6/b$f;->r:J

    cmp-long v5, v8, v1

    if-eqz v5, :cond_41

    iget-object v1, p0, Lq6/b$f;->q:Ljava/util/ArrayList;

    sub-int/2addr v0, v3

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-wide v8, p0, Lq6/b$f;->r:J

    add-long/2addr v8, v0

    goto :goto_48

    :cond_41
    const-string p1, "Unable to infer start time"

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_48
    :goto_48
    iget-object v0, p0, Lq6/b$f;->q:Ljava/util/ArrayList;

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v0, "d"

    invoke-static {p1, v0, v6, v7}, Lq6/b$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lq6/b$f;->r:J

    const-string v0, "r"

    const-wide/16 v1, 0x1

    invoke-static {p1, v0, v1, v2}, Lq6/b$a;->h(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long p1, v10, v1

    if-lez p1, :cond_73

    iget-wide v0, p0, Lq6/b$f;->r:J

    cmp-long p1, v0, v6

    if-eqz p1, :cond_6c

    goto :goto_73

    :cond_6c
    const-string p1, "Repeated chunk with unspecified duration"

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_73
    :goto_73
    int-to-long v0, v3

    cmp-long p1, v0, v10

    if-gez p1, :cond_89

    iget-object p1, p0, Lq6/b$f;->q:Ljava/util/ArrayList;

    iget-wide v4, p0, Lq6/b$f;->r:J

    mul-long v4, v4, v0

    add-long/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_73

    :cond_89
    return-void

    :cond_8a
    const-string v0, "Type"

    invoke-interface {p1, v4, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_157

    const-string v6, "audio"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x3

    if-eqz v6, :cond_9c

    goto :goto_af

    :cond_9c
    const-string v3, "video"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a6

    const/4 v3, 0x2

    goto :goto_af

    :cond_a6
    const-string v3, "text"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13f

    const/4 v3, 0x3

    :goto_af
    iput v3, p0, Lq6/b$f;->g:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v3, v0}, Lq6/b$a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lq6/b$f;->g:I

    const-string v3, "Subtype"

    if-ne v0, v7, :cond_cd

    invoke-interface {p1, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c7

    iput-object v0, p0, Lq6/b$f;->h:Ljava/lang/String;

    goto :goto_d3

    :cond_c7
    new-instance p1, Lq6/b$b;

    invoke-direct {p1, v3}, Lq6/b$b;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_cd
    invoke-interface {p1, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lq6/b$f;->h:Ljava/lang/String;

    :goto_d3
    iget-object v0, p0, Lq6/b$f;->h:Ljava/lang/String;

    invoke-virtual {p0, v0, v3}, Lq6/b$a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Name"

    invoke-interface {p1, v4, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lq6/b$f;->j:Ljava/lang/String;

    invoke-virtual {p0, v3, v0}, Lq6/b$a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Url"

    invoke-interface {p1, v4, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_139

    iput-object v3, p0, Lq6/b$f;->k:Ljava/lang/String;

    const-string v0, "MaxWidth"

    invoke-static {p1, v0}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$f;->l:I

    const-string v0, "MaxHeight"

    invoke-static {p1, v0}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$f;->m:I

    const-string v0, "DisplayWidth"

    invoke-static {p1, v0}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$f;->n:I

    const-string v0, "DisplayHeight"

    invoke-static {p1, v0}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lq6/b$f;->o:I

    const-string v0, "Language"

    invoke-interface {p1, v4, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lq6/b$f;->p:Ljava/lang/String;

    invoke-virtual {p0, v3, v0}, Lq6/b$a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "TimeScale"

    invoke-static {p1, v0}, Lq6/b$a;->g(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    move-result p1

    int-to-long v3, p1

    iput-wide v3, p0, Lq6/b$f;->i:J

    cmp-long p1, v3, v1

    if-nez p1, :cond_131

    invoke-virtual {p0, v0}, Lq6/b$a;->c(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iput-wide v0, p0, Lq6/b$f;->i:J

    :cond_131
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lq6/b$f;->q:Ljava/util/ArrayList;

    return-void

    :cond_139
    new-instance p1, Lq6/b$b;

    invoke-direct {p1, v0}, Lq6/b$b;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invalid key value["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lc5/c1;->b(Ljava/lang/Exception;Ljava/lang/String;)Lc5/c1;

    move-result-object p1

    throw p1

    :cond_157
    new-instance p1, Lq6/b$b;

    invoke-direct {p1, v0}, Lq6/b$b;-><init>(Ljava/lang/String;)V

    throw p1
.end method
