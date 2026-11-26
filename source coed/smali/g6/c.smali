###### Class g6.c (g6.c)
.class public final Lg6/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ll5/l;

.field public b:Ll5/h;

.field public c:Ll5/e;


# direct methods
.method public constructor <init>(Ll5/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/c;->a:Ll5/l;

    return-void
.end method


# virtual methods
.method public final a(Lc7/i;Landroid/net/Uri;Ljava/util/Map;JJLg6/w;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v1, Ll5/e;

    move-object v2, p1

    move-wide v3, p4

    move-wide v5, p6

    invoke-direct/range {v1 .. v6}, Ll5/e;-><init>(Lc7/g;JJ)V

    iput-object v1, p0, Lg6/c;->c:Ll5/e;

    iget-object p1, p0, Lg6/c;->b:Ll5/h;

    if-eqz p1, :cond_f

    return-void

    :cond_f
    iget-object p1, p0, Lg6/c;->a:Ll5/l;

    invoke-interface {p1, p2, p3}, Ll5/l;->b(Landroid/net/Uri;Ljava/util/Map;)[Ll5/h;

    move-result-object p1

    array-length p4, p1

    const/4 p5, 0x1

    const/4 p6, 0x0

    if-ne p4, p5, :cond_20

    aget-object p1, p1, p6

    iput-object p1, p0, Lg6/c;->b:Ll5/h;

    goto/16 :goto_c3

    :cond_20
    array-length p4, p1

    const/4 p7, 0x0

    :goto_22
    if-ge p7, p4, :cond_6a

    aget-object v0, p1, p7

    :try_start_26
    invoke-interface {v0, v1}, Ll5/h;->f(Ll5/i;)Z

    move-result v2

    if-eqz v2, :cond_36

    iput-object v0, p0, Lg6/c;->b:Ll5/h;
    :try_end_2e
    .catch Ljava/io/EOFException; {:try_start_26 .. :try_end_2e} :catch_34
    .catchall {:try_start_26 .. :try_end_2e} :catchall_31

    iput p6, v1, Ll5/e;->f:I

    goto :goto_6a

    :catchall_31
    move-exception v0

    move-object p1, v0

    goto :goto_4a

    :catch_34
    nop

    goto :goto_5c

    :cond_36
    iget-object v0, p0, Lg6/c;->b:Ll5/h;

    if-nez v0, :cond_43

    iget-wide v5, v1, Ll5/e;->d:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_41

    goto :goto_43

    :cond_41
    const/4 v0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v0, 0x1

    :goto_44
    invoke-static {v0}, Ld7/a;->d(Z)V

    iput p6, v1, Ll5/e;->f:I

    goto :goto_67

    :goto_4a
    iget-object p2, p0, Lg6/c;->b:Ll5/h;

    if-nez p2, :cond_56

    iget-wide p2, v1, Ll5/e;->d:J

    cmp-long p4, p2, v3

    if-nez p4, :cond_55

    goto :goto_56

    :cond_55
    const/4 p5, 0x0

    :cond_56
    :goto_56
    invoke-static {p5}, Ld7/a;->d(Z)V

    iput p6, v1, Ll5/e;->f:I

    throw p1

    :goto_5c
    iget-object v0, p0, Lg6/c;->b:Ll5/h;

    if-nez v0, :cond_43

    iget-wide v5, v1, Ll5/e;->d:J

    cmp-long v0, v5, v3

    if-nez v0, :cond_41

    goto :goto_43

    :goto_67
    add-int/lit8 p7, p7, 0x1

    goto :goto_22

    :cond_6a
    :goto_6a
    iget-object p4, p0, Lg6/c;->b:Ll5/h;

    if-nez p4, :cond_c3

    const-string p4, "Content-Type"

    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    new-instance p4, Lg6/f0;

    new-instance p7, Ljava/lang/StringBuilder;

    const-string p8, "None of the available extractors ("

    invoke-direct {p7, p8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget p8, Ld7/j0;->a:I

    new-instance p8, Ljava/lang/StringBuilder;

    invoke-direct {p8}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    :goto_87
    array-length v1, p1

    if-ge v0, v1, :cond_a3

    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p1

    sub-int/2addr v1, p5

    if-ge v0, v1, :cond_a0

    const-string v1, ", "

    invoke-virtual {p8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a0
    add-int/lit8 v0, v0, 0x1

    goto :goto_87

    :cond_a3
    invoke-virtual {p8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ") could read the stream ["

    invoke-virtual {p7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "]."

    invoke-virtual {p7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p2, 0x0

    invoke-direct {p4, p1, p2, p6, p5}, Lc5/c1;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZI)V

    throw p4

    :cond_c3
    :goto_c3
    iget-object p1, p0, Lg6/c;->b:Ll5/h;

    invoke-interface {p1, p8}, Ll5/h;->e(Ll5/j;)V

    return-void
.end method
