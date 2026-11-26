###### Class ze.i (ze.i)
.class public final Lze/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lze/i;

.field public static volatile b:Z

.field public static c:Lze/k;

.field public static d:Landroid/content/Context;

.field public static e:Lqf/b;

.field public static f:Lqf/c;

.field public static final g:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public static final h:Lcc/n;

.field public static final i:Lcc/n;

.field public static volatile j:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lze/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lze/i;->a:Lze/i;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lze/i;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    sget-object v0, Lze/i$b;->a:Lze/i$b;

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lze/i;->h:Lcc/n;

    sget-object v0, Lze/i$a;->a:Lze/i$a;

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lze/i;->i:Lcc/n;

    sget-object v0, Ldc/v;->a:Ldc/v;

    sput-object v0, Lze/i;->j:Ljava/lang/Object;

    return-void
.end method

.method public static a()Ljava/lang/String;
    .registers 3

    sget-boolean v0, Lze/i;->b:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    sget-object v0, Ltf/c;->a:Ltf/c;

    return-object v1

    :cond_8
    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v0

    sget-object v2, Lze/b;->a:Ljb/a;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lze/a;

    if-eqz v2, :cond_19

    check-cast v0, Lze/a;

    goto :goto_1a

    :cond_19
    move-object v0, v1

    :goto_1a
    if-nez v0, :cond_24

    new-instance v0, Lze/a$a;

    invoke-direct {v0}, Lze/a$a;-><init>()V

    invoke-virtual {v0}, Lze/a$a;->a()Lze/a;

    :cond_24
    sget-object v0, Lze/i;->d:Landroid/content/Context;

    if-eqz v0, :cond_29

    goto :goto_2a

    :cond_29
    move-object v0, v1

    :goto_2a
    const-string v2, "tracer_app_token"

    invoke-static {v0, v2}, Laf/a;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3c

    const-string v2, "0000000000000000000000000000000000000000000"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3b

    return-object v1

    :cond_3b
    return-object v0

    :cond_3c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not find Tracer\'s appToken. Is Tracer plugin configured properly?"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b()Lef/a;
    .registers 1

    sget-object v0, Lze/i;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lef/a;

    return-object v0
.end method

.method public static c()Ljava/util/Map;
    .registers 2

    sget-object v0, Lze/i;->g:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lze/i;->j:Ljava/lang/Object;

    return-object v0

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Tracer is not initialized"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class ze.i.a (ze.i$a)
.class public final Lze/i$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Lef/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lze/i$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lze/i$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lze/i$a;->a:Lze/i$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lef/a;

    sget-object v1, Lze/i;->d:Landroid/content/Context;

    if-eqz v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    const-string v2, "tracer"

    goto :goto_33

    :cond_19
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "tracer-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x3a

    const/16 v5, 0x2d

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_33
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "drops.json"

    invoke-static {v3, v1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1}, Lef/a;-><init>(Ljava/io/File;)V

    return-object v0
.end method

###### Class ze.i.b (ze.i$b)
.class public final Lze/i$b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Lff/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lze/i$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lze/i$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lze/i$b;->a:Lze/i$b;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    sget-object v0, Lze/i;->d:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    sget-object v2, Lze/i;->a:Lze/i;

    invoke-static {}, Lze/i;->c()Ljava/util/Map;

    move-result-object v2

    sget-object v3, Lze/b;->a:Ljb/a;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lze/a;

    if-eqz v3, :cond_1a

    move-object v1, v2

    check-cast v1, Lze/a;

    :cond_1a
    if-nez v1, :cond_27

    new-instance v1, Lze/a$a;

    invoke-direct {v1}, Lze/a$a;-><init>()V

    new-instance v2, Lze/a;

    invoke-direct {v2, v1}, Lze/a;-><init>(Lze/a$a;)V

    move-object v1, v2

    :cond_27
    iget v1, v1, Lze/a;->b:I

    new-instance v2, Lff/k;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TracerSDK/1.1.2 App/"

    const-string v5, " "

    invoke-static {v4, v3, v5}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "http.agent"

    invoke-static {v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_40

    goto :goto_42

    :cond_40
    const-string v4, "Dalvik/Unknown (Linux; U; Android Unknown; Device Unknown Build/Unknown)"

    :goto_42
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v1, v3}, Lff/k;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    return-object v2
.end method
