###### Class ke.c (ke.c)
.class public Lke/c;
.super Lyd/a;


# instance fields
.field public final j:Lke/c$a;

.field public final k:Lke/c$b;

.field public l:Lke/c$c;


# direct methods
.method public constructor <init>(Lk7/c;)V
    .registers 3

    invoke-direct {p0, p1}, Lyd/a;-><init>(Lk7/c;)V

    sget-object v0, Lke/c$c;->a:Lke/c$c;

    iput-object v0, p0, Lke/c;->l:Lke/c$c;

    new-instance v0, Lke/c$a;

    invoke-direct {v0, p0, p1}, Lke/c$a;-><init>(Lke/c;Lk7/c;)V

    iput-object v0, p0, Lke/c;->j:Lke/c$a;

    new-instance v0, Lke/c$b;

    invoke-direct {v0, p0, p1}, Lke/c$b;-><init>(Lke/c;Lk7/c;)V

    iput-object v0, p0, Lke/c;->k:Lke/c$b;

    return-void
.end method


# virtual methods
.method public final c(Lce/b;Lee/d;)Z
    .registers 3

    iget-object p1, p2, Lee/c;->a:Lce/a;

    invoke-virtual {p0, p1}, Lke/c;->h(Lce/a;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public d(Lce/a$a;)Lce/a$a;
    .registers 2

    return-object p1
.end method

.method public final e(Lce/a$a;)Lee/c;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lke/c;->l:Lke/c$c;

    const/4 v2, 0x0

    sget-object v3, Lke/c$c;->c:Lke/c$c;

    if-eq v1, v3, :cond_27

    :try_start_c
    iget-object v1, p0, Lke/c;->k:Lke/c$b;

    invoke-virtual {v1, p1}, Lyd/b;->e(Lce/a$a;)Lee/c;

    move-result-object v1
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_12} :catch_21

    :try_start_12
    iget-object v4, v1, Lee/c;->a:Lce/a;

    invoke-virtual {p0, v4}, Lke/c;->h(Lce/a;)Ljava/lang/String;

    move-result-object v2
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_18} :catch_1f

    if-nez v2, :cond_1b

    return-object v1

    :cond_1b
    :goto_1b
    move-object v8, v2

    move-object v2, v1

    move-object v1, v8

    goto :goto_28

    :catch_1f
    move-exception v4

    goto :goto_23

    :catch_21
    move-exception v4

    move-object v1, v2

    :goto_23
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_27
    move-object v1, v2

    :goto_28
    iget-object v4, p0, Lke/c;->l:Lke/c$c;

    sget-object v5, Lke/c$c;->b:Lke/c$c;

    if-ne v4, v5, :cond_2f

    return-object v2

    :cond_2f
    sget-object v4, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    sget-object v5, Lyd/a;->h:Ljava/util/logging/Logger;

    invoke-virtual {v5, v4}, Ljava/util/logging/Logger;->isLoggable(Ljava/util/logging/Level;)Z

    move-result v6

    if-eqz v6, :cond_70

    iget-object v6, p0, Lke/c;->l:Lke/c$c;

    if-eq v6, v3, :cond_70

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    const-string v6, "Resolution fall back to iterative mode because: "

    if-nez v3, :cond_53

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_64

    :cond_53
    if-nez v2, :cond_58

    const-string v1, "Resolution fall back to iterative mode because:  DnsClient did not return a response"

    goto :goto_64

    :cond_58
    if-eqz v1, :cond_68

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v7, ". Response:\n"

    invoke-static {v6, v1, v7, v3}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_64
    invoke-virtual {v5, v4, v1}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    goto :goto_70

    :cond_68
    new-instance p1, Ljava/lang/AssertionError;

    const-string v0, "This should never been reached"

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_70
    :goto_70
    :try_start_70
    iget-object v1, p0, Lke/c;->j:Lke/c$a;

    invoke-virtual {v1, p1}, Lke/b;->e(Lce/a$a;)Lee/c;

    move-result-object v2
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_70 .. :try_end_76} :catch_77

    goto :goto_7b

    :catch_77
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_7b
    if-nez v2, :cond_80

    invoke-static {v0}, Lne/d;->a(Ljava/util/ArrayList;)V

    :cond_80
    return-object v2
.end method

.method public h(Lce/a;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

###### Class ke.c.a (ke.c$a)
.class public final Lke/c$a;
.super Lke/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic l:Lke/c;


# direct methods
.method public constructor <init>(Lke/c;Lk7/c;)V
    .registers 3

    iput-object p1, p0, Lke/c$a;->l:Lke/c;

    invoke-direct {p0, p2}, Lyd/a;-><init>(Lk7/c;)V

    const/16 p1, 0x80

    iput p1, p0, Lke/b;->j:I

    return-void
.end method


# virtual methods
.method public final c(Lce/b;Lee/d;)Z
    .registers 4

    iget-object p1, p2, Lee/c;->a:Lce/a;

    iget-boolean p2, p1, Lce/a;->e:Z

    iget-object v0, p0, Lke/c$a;->l:Lke/c;

    invoke-virtual {v0, p1}, Lke/c;->h(Lce/a;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_10

    if-eqz p2, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public final d(Lce/a$a;)Lce/a$a;
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p1, Lce/a$a;->g:Z

    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    if-nez v0, :cond_e

    new-instance v0, Lie/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p1, Lce/a$a;->p:Lie/a$a;

    :cond_e
    iget-object v0, p1, Lce/a$a;->p:Lie/a$a;

    iget-object v1, p0, Lyd/a;->e:Lme/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v1, 0x4d0

    iput v1, v0, Lie/a$a;->a:I

    iget-object v0, p0, Lke/c$a;->l:Lke/c;

    invoke-virtual {v0, p1}, Lke/c;->d(Lce/a$a;)Lce/a$a;

    move-result-object p1

    return-object p1
.end method

###### Class ke.c.b (ke.c$b)
.class public final Lke/c$b;
.super Lyd/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic p:Lke/c;


# direct methods
.method public constructor <init>(Lke/c;Lk7/c;)V
    .registers 3

    iput-object p1, p0, Lke/c$b;->p:Lke/c;

    invoke-direct {p0, p2}, Lyd/b;-><init>(Lk7/c;)V

    return-void
.end method


# virtual methods
.method public final c(Lce/b;Lee/d;)Z
    .registers 4

    invoke-super {p0, p1, p2}, Lyd/a;->c(Lce/b;Lee/d;)Z

    move-result p1

    iget-object v0, p0, Lke/c$b;->p:Lke/c;

    iget-object p2, p2, Lee/c;->a:Lce/a;

    invoke-virtual {v0, p2}, Lke/c;->h(Lce/a;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_12

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final d(Lce/a$a;)Lce/a$a;
    .registers 3

    invoke-super {p0, p1}, Lyd/b;->d(Lce/a$a;)Lce/a$a;

    iget-object v0, p0, Lke/c$b;->p:Lke/c;

    invoke-virtual {v0, p1}, Lke/c;->d(Lce/a$a;)Lce/a$a;

    move-result-object p1

    return-object p1
.end method

###### Class ke.c.EnumC0264c (ke.c$c)
.class public final enum Lke/c$c;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lke/c$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lke/c$c;

.field public static final enum b:Lke/c$c;

.field public static final enum c:Lke/c$c;

.field public static final synthetic d:[Lke/c$c;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lke/c$c;

    const-string v1, "recursiveWithIterativeFallback"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lke/c$c;->a:Lke/c$c;

    new-instance v1, Lke/c$c;

    const-string v3, "recursiveOnly"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lke/c$c;->b:Lke/c$c;

    new-instance v3, Lke/c$c;

    const-string v5, "iterativeOnly"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lke/c$c;->c:Lke/c$c;

    const/4 v5, 0x3

    new-array v5, v5, [Lke/c$c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lke/c$c;->d:[Lke/c$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lke/c$c;
    .registers 2

    const-class v0, Lke/c$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lke/c$c;

    return-object p0
.end method

.method public static values()[Lke/c$c;
    .registers 1

    sget-object v0, Lke/c$c;->d:[Lke/c$c;

    invoke-virtual {v0}, [Lke/c$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lke/c$c;

    return-object v0
.end method
