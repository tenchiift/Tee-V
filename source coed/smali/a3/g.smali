###### Class a3.g (a3.g)
.class public final La3/g;
.super Ljava/lang/Object;

# interfaces
.implements La3/a;


# instance fields
.field public final a:Lvd/l;

.field public final b:La3/d;


# direct methods
.method public constructor <init>(JLvd/l;Lvd/z;Lzc/y;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, La3/g;->a:Lvd/l;

    new-instance v0, La3/d;

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, La3/d;-><init>(JLvd/l;Lvd/z;Lzc/y;)V

    iput-object v0, p0, La3/g;->b:La3/d;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)La3/g$a;
    .registers 10

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    array-length v1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    array-length v1, p1

    const/4 v3, 0x0

    :goto_1c
    if-ge v2, v1, :cond_37

    aget-byte v4, p1, v2

    add-int/lit8 v5, v3, 0x1

    shr-int/lit8 v6, v4, 0x4

    and-int/lit8 v6, v6, 0xf

    sget-object v7, Lwd/b;->a:[C

    aget-char v6, v7, v6

    aput-char v6, v0, v3

    add-int/lit8 v3, v3, 0x2

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v7, v4

    aput-char v4, v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_37
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    iget-object v0, p0, La3/g;->b:La3/d;

    invoke-virtual {v0, p1}, La3/d;->b(Ljava/lang/String;)La3/d$a;

    move-result-object p1

    if-eqz p1, :cond_4a

    new-instance v0, La3/g$a;

    invoke-direct {v0, p1}, La3/g$a;-><init>(La3/d$a;)V

    return-object v0

    :cond_4a
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(Ljava/lang/String;)La3/g$b;
    .registers 10

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    array-length v1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v0, p1

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    array-length v1, p1

    const/4 v3, 0x0

    :goto_1c
    if-ge v2, v1, :cond_37

    aget-byte v4, p1, v2

    add-int/lit8 v5, v3, 0x1

    shr-int/lit8 v6, v4, 0x4

    and-int/lit8 v6, v6, 0xf

    sget-object v7, Lwd/b;->a:[C

    aget-char v6, v7, v6

    aput-char v6, v0, v3

    add-int/lit8 v3, v3, 0x2

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v7, v4

    aput-char v4, v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_37
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([C)V

    iget-object v0, p0, La3/g;->b:La3/d;

    invoke-virtual {v0, p1}, La3/d;->d(Ljava/lang/String;)La3/d$c;

    move-result-object p1

    if-eqz p1, :cond_4a

    new-instance v0, La3/g$b;

    invoke-direct {v0, p1}, La3/g$b;-><init>(La3/d$c;)V

    return-object v0

    :cond_4a
    const/4 p1, 0x0

    return-object p1
.end method

.method public final clear()V
    .registers 7

    iget-object v0, p0, La3/g;->b:La3/d;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0}, La3/d;->h()V

    iget-object v1, v0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [La3/d$b;

    invoke-interface {v1, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [La3/d$b;

    array-length v3, v1

    const/4 v4, 0x0

    :goto_17
    if-ge v4, v3, :cond_23

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, La3/d;->p(La3/d$b;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :catchall_21
    move-exception v1

    goto :goto_27

    :cond_23
    iput-boolean v2, v0, La3/d;->n:Z
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_21

    monitor-exit v0

    return-void

    :goto_27
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_21

    throw v1
.end method

.method public final getFileSystem()Lvd/l;
    .registers 2

    iget-object v0, p0, La3/g;->a:Lvd/l;

    return-object v0
.end method

###### Class a3.g.a (a3.g$a)
.class public final La3/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:La3/d$a;


# direct methods
.method public constructor <init>(La3/d$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3/g$a;->a:La3/d$a;

    return-void
.end method


# virtual methods
.method public final a()La3/g$b;
    .registers 4

    iget-object v0, p0, La3/g$a;->a:La3/d$a;

    iget-object v1, v0, La3/d$a;->d:La3/d;

    monitor-enter v1

    const/4 v2, 0x1

    :try_start_6
    invoke-virtual {v0, v2}, La3/d$a;->a(Z)V

    iget-object v0, v0, La3/d$a;->a:La3/d$b;

    iget-object v0, v0, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, La3/d;->d(Ljava/lang/String;)La3/d$c;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_1c

    monitor-exit v1

    if-eqz v0, :cond_1a

    new-instance v1, La3/g$b;

    invoke-direct {v1, v0}, La3/g$b;-><init>(La3/d$c;)V

    return-object v1

    :cond_1a
    const/4 v0, 0x0

    return-object v0

    :catchall_1c
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final b()Lvd/z;
    .registers 3

    iget-object v0, p0, La3/g$a;->a:La3/d$a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La3/d$a;->b(I)Lvd/z;

    move-result-object v0

    return-object v0
.end method

###### Class a3.g.b (a3.g$b)
.class public final La3/g$b;
.super Ljava/lang/Object;

# interfaces
.implements La3/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:La3/d$c;


# direct methods
.method public constructor <init>(La3/d$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3/g$b;->a:La3/d$c;

    return-void
.end method


# virtual methods
.method public final H()La3/g$a;
    .registers 3

    iget-object v0, p0, La3/g$b;->a:La3/d$c;

    iget-object v1, v0, La3/d$c;->c:La3/d;

    monitor-enter v1

    :try_start_5
    invoke-virtual {v0}, La3/d$c;->close()V

    iget-object v0, v0, La3/d$c;->a:La3/d$b;

    iget-object v0, v0, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, La3/d;->b(Ljava/lang/String;)La3/d$a;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_1b

    monitor-exit v1

    if-eqz v0, :cond_19

    new-instance v1, La3/g$a;

    invoke-direct {v1, v0}, La3/g$a;-><init>(La3/d$a;)V

    return-object v1

    :cond_19
    const/4 v0, 0x0

    return-object v0

    :catchall_1b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final close()V
    .registers 2

    iget-object v0, p0, La3/g$b;->a:La3/d$c;

    invoke-virtual {v0}, La3/d$c;->close()V

    return-void
.end method

.method public final getData()Lvd/z;
    .registers 3

    iget-object v0, p0, La3/g$b;->a:La3/d$c;

    iget-boolean v1, v0, La3/d$c;->b:Z

    if-nez v1, :cond_12

    iget-object v0, v0, La3/d$c;->a:La3/d$b;

    iget-object v0, v0, La3/d$b;->c:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvd/z;

    return-object v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "snapshot is closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final n()Lvd/z;
    .registers 3

    iget-object v0, p0, La3/g$b;->a:La3/d$c;

    iget-boolean v1, v0, La3/d$c;->b:Z

    if-nez v1, :cond_12

    iget-object v0, v0, La3/d$c;->a:La3/d$b;

    iget-object v0, v0, La3/d$b;->c:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvd/z;

    return-object v0

    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "snapshot is closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
