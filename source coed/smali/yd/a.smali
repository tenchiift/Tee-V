###### Class yd.a (yd.a)
.class public abstract Lyd/a;
.super Ljava/lang/Object;


# static fields
.field public static final g:Lzd/b;

.field public static final h:Ljava/util/logging/Logger;

.field public static final i:I


# instance fields
.field public final a:Lyd/a$a;

.field public final b:Ljava/security/SecureRandom;

.field public final c:Ljava/util/Random;

.field public final d:Lk7/c;

.field public final e:Lme/a;

.field public final f:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzd/b;

    invoke-direct {v0}, Lzd/b;-><init>()V

    sput-object v0, Lyd/a;->g:Lzd/b;

    const-class v0, Lyd/a;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lyd/a;->h:Ljava/util/logging/Logger;

    const/4 v0, 0x3

    sput v0, Lyd/a;->i:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    sget-object v0, Lyd/a;->g:Lzd/b;

    invoke-direct {p0, v0}, Lyd/a;-><init>(Lk7/c;)V

    return-void
.end method

.method public constructor <init>(Lk7/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lyd/a$a;

    invoke-direct {v0, p0}, Lyd/a$a;-><init>(Lyd/a;)V

    iput-object v0, p0, Lyd/a;->a:Lyd/a$a;

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lyd/a;->c:Ljava/util/Random;

    new-instance v0, Lme/a;

    invoke-direct {v0}, Lme/a;-><init>()V

    iput-object v0, p0, Lyd/a;->e:Lme/a;

    sget v0, Lyd/a;->i:I

    iput v0, p0, Lyd/a;->f:I

    :try_start_1c
    const-string v0, "SHA1PRNG"

    invoke-static {v0}, Ljava/security/SecureRandom;->getInstance(Ljava/lang/String;)Ljava/security/SecureRandom;

    move-result-object v0
    :try_end_22
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1c .. :try_end_22} :catch_23

    goto :goto_28

    :catch_23
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    :goto_28
    iput-object v0, p0, Lyd/a;->b:Ljava/security/SecureRandom;

    iput-object p1, p0, Lyd/a;->d:Lk7/c;

    return-void
.end method


# virtual methods
.method public final a(Lde/a;Lle/u$b;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Lle/h;",
            ">(",
            "Lde/a;",
            "Lle/u$b;",
            ")",
            "Ljava/util/Set<",
            "TD;>;"
        }
    .end annotation

    sget-object v0, Lle/u$b;->e:Lle/u$b;

    invoke-virtual {p0, p1, v0}, Lyd/a;->b(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p1

    :cond_f
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lle/l;

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_44

    const/16 v3, 0x1c

    if-ne v2, v3, :cond_3e

    iget-object v1, v1, Lle/t;->c:Lde/a;

    sget-object v2, Lle/u$b;->h:Lle/u$b;

    invoke-virtual {p0, v1, v2}, Lyd/a;->b(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v1

    goto :goto_4c

    :cond_3e
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_44
    iget-object v1, v1, Lle/t;->c:Lde/a;

    sget-object v2, Lle/u$b;->d:Lle/u$b;

    invoke-virtual {p0, v1, v2}, Lyd/a;->b(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v1

    :goto_4c
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1e

    :cond_50
    return-object v0
.end method

.method public final b(Lde/a;Lle/u$b;)Ljava/util/Set;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<D:",
            "Lle/h;",
            ">(",
            "Lde/a;",
            "Lle/u$b;",
            ")",
            "Ljava/util/Set<",
            "TD;>;"
        }
    .end annotation

    iget-object v0, p0, Lyd/a;->d:Lk7/c;

    if-nez v0, :cond_7

    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p1

    :cond_7
    new-instance v1, Lce/b;

    invoke-direct {v1, p1, p2}, Lce/b;-><init>(Lde/a;Lle/u$b;)V

    sget-object p1, Lce/a;->w:Ljava/util/logging/Logger;

    new-instance p1, Lce/a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    sget-object p2, Lce/a$b;->b:Lce/a$b;

    iput-object p2, p1, Lce/a$a;->b:Lce/a$b;

    sget-object p2, Lce/a$c;->b:Lce/a$c;

    iput-object p2, p1, Lce/a$a;->c:Lce/a$c;

    const-wide/16 v2, -0x1

    iput-wide v2, p1, Lce/a$a;->k:J

    new-instance p2, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {p2, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p1, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lyd/a;->b:Ljava/security/SecureRandom;

    invoke-virtual {p2}, Ljava/util/Random;->nextInt()I

    move-result p2

    const v2, 0xffff

    and-int/2addr p2, v2

    iput p2, p1, Lce/a$a;->a:I

    invoke-virtual {p0, p1}, Lyd/a;->d(Lce/a$a;)Lce/a$a;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Lce/a;

    invoke-direct {p2, p1}, Lce/a;-><init>(Lce/a$a;)V

    invoke-virtual {v0, p2}, Lk7/c;->j(Lce/a;)Lee/a;

    move-result-object p1

    if-nez p1, :cond_4b

    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p1

    :cond_4b
    iget-object p1, p1, Lee/c;->a:Lce/a;

    invoke-virtual {p1, v1}, Lce/a;->c(Lce/b;)Ljava/util/HashSet;

    move-result-object p1

    return-object p1
.end method

.method public c(Lce/b;Lee/d;)Z
    .registers 4

    iget-object p2, p2, Lee/c;->a:Lce/a;

    iget-object p2, p2, Lce/a;->l:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lle/u;

    invoke-virtual {v0, p1}, Lle/u;->d(Lce/b;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_1c
    const/4 p1, 0x0

    return p1
.end method

.method public abstract d(Lce/a$a;)Lce/a$a;
.end method

.method public abstract e(Lce/a$a;)Lee/c;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public final f(Lce/a;Ljava/net/InetAddress;)Lee/c;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x35

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lyd/a;->d:Lk7/c;

    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {v1, p1}, Lk7/c;->j(Lce/a;)Lee/a;

    move-result-object v1

    :goto_10
    if-eqz v1, :cond_13

    return-object v1

    :cond_13
    invoke-virtual {p1}, Lce/a;->d()Lce/b;

    move-result-object v1

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    sget-object v3, Lyd/a;->h:Ljava/util/logging/Logger;

    const-string v4, "Asking {0} on {1} for {2} with:\n{3}"

    const/4 v5, 0x4

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p2, v6, v7

    const/4 v8, 0x1

    aput-object v0, v6, v8

    const/4 v9, 0x2

    aput-object v1, v6, v9

    const/4 v10, 0x3

    aput-object p1, v6, v10

    invoke-virtual {v3, v2, v4, v6}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_2f
    iget-object v4, p0, Lyd/a;->e:Lme/a;

    invoke-virtual {v4, p1, p2}, Lme/a;->s(Lce/a;Ljava/net/InetAddress;)Lee/d;

    move-result-object v4
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_35} :catch_99

    const-string v6, "Response from {0} on {1} for {2}:\n{3}"

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p2, v5, v7

    aput-object v0, v5, v8

    aput-object v1, v5, v9

    aput-object v4, v5, v10

    invoke-virtual {v3, v2, v6, v5}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lyd/a;->a:Lyd/a$a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lce/a;->d()Lce/b;

    move-result-object v0

    iget-object v1, p2, Lyd/a$a;->a:Lyd/a;

    iget-object v2, v1, Lyd/a;->d:Lk7/c;

    if-eqz v2, :cond_98

    invoke-virtual {v1, v0, v4}, Lyd/a;->c(Lce/b;Lee/d;)Z

    move-result v0

    if-eqz v0, :cond_98

    iget-object p2, p2, Lyd/a$a;->a:Lyd/a;

    iget-object p2, p2, Lyd/a;->d:Lk7/c;

    iget-object v0, p1, Lce/a;->u:Lce/a;

    if-nez v0, :cond_68

    new-instance v0, Lce/a;

    invoke-direct {v0, p1}, Lce/a;-><init>(Lce/a;)V

    iput-object v0, p1, Lce/a;->u:Lce/a;

    :cond_68
    iget-object p1, p1, Lce/a;->u:Lce/a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lce/a;->u:Lce/a;

    if-nez v0, :cond_78

    new-instance v0, Lce/a;

    invoke-direct {v0, p1}, Lce/a;-><init>(Lce/a;)V

    iput-object v0, p1, Lce/a;->u:Lce/a;

    :cond_78
    iget-object p1, p1, Lce/a;->u:Lce/a;

    check-cast p2, Lzd/b;

    monitor-enter p2

    :try_start_7d
    iget-object v0, v4, Lee/c;->a:Lce/a;

    iget-wide v1, v0, Lce/a;->q:J
    :try_end_81
    .catchall {:try_start_7d .. :try_end_81} :catchall_95

    const-wide/16 v5, 0x0

    cmp-long v3, v1, v5

    if-gtz v3, :cond_89

    monitor-exit p2

    return-object v4

    :cond_89
    :try_start_89
    iget-object v1, p2, Lzd/b;->d:Lzd/a;

    new-instance v2, Lee/b;

    invoke-direct {v2, v0}, Lee/c;-><init>(Lce/a;)V

    invoke-virtual {v1, p1, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_93
    .catchall {:try_start_89 .. :try_end_93} :catchall_95

    monitor-exit p2

    return-object v4

    :catchall_95
    move-exception p1

    :try_start_96
    monitor-exit p2
    :try_end_97
    .catchall {:try_start_96 .. :try_end_97} :catchall_95

    throw p1

    :cond_98
    return-object v4

    :catch_99
    move-exception p1

    sget-object v3, Lyd/a;->h:Ljava/util/logging/Logger;

    const-string v4, "IOException {0} on {1} while resolving {2}: {3}"

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p2, v5, v7

    aput-object v0, v5, v8

    aput-object v1, v5, v9

    aput-object p1, v5, v10

    invoke-virtual {v3, v2, v4, v5}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1
.end method

.method public g(Lce/b;)Lee/c;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lce/a;->w:Ljava/util/logging/Logger;

    new-instance v0, Lce/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lce/a$b;->b:Lce/a$b;

    iput-object v1, v0, Lce/a$a;->b:Lce/a$b;

    sget-object v1, Lce/a$c;->b:Lce/a$c;

    iput-object v1, v0, Lce/a$a;->c:Lce/a$c;

    const-wide/16 v1, -0x1

    iput-wide v1, v0, Lce/a$a;->k:J

    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lyd/a;->b:Ljava/security/SecureRandom;

    invoke-virtual {p1}, Ljava/util/Random;->nextInt()I

    move-result p1

    const v1, 0xffff

    and-int/2addr p1, v1

    iput p1, v0, Lce/a$a;->a:I

    invoke-virtual {p0, v0}, Lyd/a;->d(Lce/a$a;)Lce/a$a;

    move-result-object p1

    invoke-virtual {p0, p1}, Lyd/a;->e(Lce/a$a;)Lee/c;

    move-result-object p1

    return-object p1
.end method

###### Class yd.a.C0396a (yd.a$a)
.class public final Lyd/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lyd/a;


# direct methods
.method public constructor <init>(Lyd/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lyd/a$a;->a:Lyd/a;

    return-void
.end method
