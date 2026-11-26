###### Class wd.f (wd.f)
.class public final Lwd/f;
.super Lvd/l;


# static fields
.field public static final e:Lvd/z;


# instance fields
.field public final b:Ljava/lang/ClassLoader;

.field public final c:Lvd/t;

.field public final d:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    const-string v0, "/"

    invoke-static {v0}, Lvd/z$a;->b(Ljava/lang/String;)Lvd/z;

    move-result-object v0

    sput-object v0, Lwd/f;->e:Lvd/z;

    return-void
.end method

.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .registers 3

    invoke-direct {p0}, Lvd/l;-><init>()V

    iput-object p1, p0, Lwd/f;->b:Ljava/lang/ClassLoader;

    sget-object p1, Lvd/l;->a:Lvd/t;

    iput-object p1, p0, Lwd/f;->c:Lvd/t;

    new-instance p1, Le/s;

    const/4 v0, 0x1

    invoke-direct {p1, p0, v0}, Le/s;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcc/n;

    invoke-direct {v0, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v0, p0, Lwd/f;->d:Lcc/n;

    return-void
.end method

.method public static l(Lvd/z;)Ljava/lang/String;
    .registers 3

    sget-object v0, Lwd/f;->e:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object p0

    invoke-virtual {p0, v0}, Lvd/z;->c(Lvd/z;)Lvd/z;

    move-result-object p0

    iget-object p0, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {p0}, Lvd/h;->E()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lvd/z;)Lvd/g0;
    .registers 4

    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is read-only"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Lvd/z;Lvd/z;)V
    .registers 4

    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is read-only"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Lvd/z;)V
    .registers 4

    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is read-only"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Lvd/z;)V
    .registers 4

    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is read-only"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final f(Lvd/z;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/z;",
            ")",
            "Ljava/util/List<",
            "Lvd/z;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lwd/f;->l(Lvd/z;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v2, p0, Lwd/f;->d:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_17
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_96

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcc/j;

    iget-object v6, v5, Lcc/j;->a:Ljava/lang/Object;

    check-cast v6, Lvd/l;

    iget-object v5, v5, Lcc/j;->b:Ljava/lang/Object;

    check-cast v5, Lvd/z;

    :try_start_2b
    invoke-virtual {v5, v0}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v7

    invoke-virtual {v6, v7}, Lvd/l;->f(Lvd/z;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3e
    :goto_3e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_55

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lvd/z;

    invoke-static {v9}, Lwd/f$a;->a(Lvd/z;)Z

    move-result v9

    if-eqz v9, :cond_3e

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_55
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_63
    if-ge v9, v8, :cond_91

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lvd/z;

    iget-object v11, v5, Lvd/z;->a:Lvd/h;

    invoke-virtual {v11}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Lwd/f;->e:Lvd/z;

    iget-object v10, v10, Lvd/z;->a:Lvd/h;

    invoke-virtual {v10}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v11}, Lxc/n;->R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x5c

    const/16 v13, 0x2f

    invoke-virtual {v10, v11, v13}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :catch_8f
    nop

    goto :goto_17

    :cond_91
    invoke-static {v6, v1}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_94} :catch_8f

    const/4 v4, 0x1

    goto :goto_17

    :cond_96
    if-eqz v4, :cond_9d

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_9d
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "file not found: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final h(Lvd/z;)Lvd/k;
    .registers 5

    invoke-static {p1}, Lwd/f$a;->a(Lvd/z;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_37

    :cond_7
    invoke-static {p1}, Lwd/f;->l(Lvd/z;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lwd/f;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lvd/l;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lvd/z;

    invoke-virtual {v1, p1}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v1

    invoke-virtual {v2, v1}, Lvd/l;->h(Lvd/z;)Lvd/k;

    move-result-object v1

    if-nez v1, :cond_36

    goto :goto_17

    :cond_36
    return-object v1

    :cond_37
    :goto_37
    const/4 p1, 0x0

    return-object p1
.end method

.method public final i(Lvd/z;)Lvd/j;
    .registers 7

    invoke-static {p1}, Lwd/f$a;->a(Lvd/z;)Z

    move-result v0

    const-string v1, "file not found: "

    if-eqz v0, :cond_49

    invoke-static {p1}, Lwd/f;->l(Lvd/z;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lwd/f;->d:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_37

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v4, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Lvd/l;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Lvd/z;

    :try_start_2c
    invoke-virtual {v3, v0}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v3

    invoke-virtual {v4, v3}, Lvd/l;->i(Lvd/z;)Lvd/j;

    move-result-object p1
    :try_end_34
    .catch Ljava/io/FileNotFoundException; {:try_start_2c .. :try_end_34} :catch_35

    return-object p1

    :catch_35
    nop

    goto :goto_18

    :cond_37
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_49
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final j(Lvd/z;)Lvd/g0;
    .registers 4

    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " is read-only"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(Lvd/z;)Lvd/i0;
    .registers 6

    invoke-static {p1}, Lwd/f$a;->a(Lvd/z;)Z

    move-result v0

    const-string v1, "file not found: "

    if-eqz v0, :cond_4d

    sget-object v0, Lwd/f;->e:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v0, p1, v2}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object v3

    invoke-virtual {v3, v0}, Lvd/z;->c(Lvd/z;)Lvd/z;

    move-result-object v0

    iget-object v0, v0, Lvd/z;->a:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lwd/f;->b:Ljava/lang/ClassLoader;

    invoke-virtual {v3, v0}, Ljava/lang/ClassLoader;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    instance-of v0, p1, Ljava/net/JarURLConnection;

    if-eqz v0, :cond_32

    move-object v0, p1

    check-cast v0, Ljava/net/JarURLConnection;

    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setUseCaches(Z)V

    :cond_32
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lvd/v;->b(Ljava/io/InputStream;)Lvd/r;

    move-result-object p1

    return-object p1

    :cond_3b
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    new-instance v0, Ljava/io/FileNotFoundException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class wd.f.a (wd.f$a)
.class public final Lwd/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(Lvd/z;)Z
    .registers 6

    sget-object v0, Lwd/f;->e:Lvd/z;

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    sget-object v1, Lwd/c;->a:Lvd/h;

    sget v2, Lvd/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lvd/h;->u()[B

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Lvd/h;->w([BI)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_17

    goto :goto_26

    :cond_17
    iget-object v1, p0, Lvd/z;->a:Lvd/h;

    sget-object v4, Lwd/c;->b:Lvd/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, Lvd/h;->u()[B

    move-result-object v4

    invoke-virtual {v1, v4, v2}, Lvd/h;->w([BI)I

    move-result v1

    :goto_26
    const/4 v2, 0x1

    const/4 v4, 0x2

    if-eq v1, v3, :cond_31

    add-int/2addr v1, v2

    const/4 p0, 0x0

    invoke-static {v0, v1, p0, v4}, Lvd/h;->A(Lvd/h;III)Lvd/h;

    move-result-object v0

    goto :goto_3f

    :cond_31
    invoke-virtual {p0}, Lvd/z;->e()Ljava/lang/Character;

    move-result-object p0

    if-eqz p0, :cond_3f

    invoke-virtual {v0}, Lvd/h;->p()I

    move-result p0

    if-ne p0, v4, :cond_3f

    sget-object v0, Lvd/h;->d:Lvd/h;

    :cond_3f
    :goto_3f
    invoke-virtual {v0}, Lvd/h;->E()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".class"

    invoke-static {p0, v0, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method
