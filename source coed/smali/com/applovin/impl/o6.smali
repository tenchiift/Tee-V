###### Class com.applovin.impl.o6 (com.applovin.impl.o6)
.class public abstract Lcom/applovin/impl/o6;
.super Lcom/applovin/impl/k5;

# interfaces
.implements Lcom/applovin/impl/r0$e;


# instance fields
.field private final g:Lcom/applovin/impl/sdk/network/a;

.field private final h:Lcom/applovin/impl/r0$e;

.field private i:Lcom/applovin/impl/f6$b;

.field private j:Lcom/applovin/impl/z4;

.field private k:Lcom/applovin/impl/z4;

.field private l:Ljava/lang/String;

.field protected m:Lcom/applovin/impl/r0$b;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/applovin/impl/o6;-><init>(Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/sdk/l;Z)V
    .registers 5

    const-string v0, "TaskRepeatRequest"

    invoke-direct {p0, v0, p2, p3}, Lcom/applovin/impl/k5;-><init>(Ljava/lang/String;Lcom/applovin/impl/sdk/l;Z)V

    sget-object p3, Lcom/applovin/impl/f6$b;->e:Lcom/applovin/impl/f6$b;

    iput-object p3, p0, Lcom/applovin/impl/o6;->i:Lcom/applovin/impl/f6$b;

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/applovin/impl/k5;->a(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    new-instance p1, Lcom/applovin/impl/r0$b;

    invoke-direct {p1}, Lcom/applovin/impl/r0$b;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/o6;->m:Lcom/applovin/impl/r0$b;

    new-instance p1, Lcom/applovin/impl/o6$a;

    invoke-direct {p1, p0, p2}, Lcom/applovin/impl/o6$a;-><init>(Lcom/applovin/impl/o6;Lcom/applovin/impl/sdk/l;)V

    iput-object p1, p0, Lcom/applovin/impl/o6;->h:Lcom/applovin/impl/r0$e;

    return-void

    :cond_23
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "No request specified"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic a(Lcom/applovin/impl/o6;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o6;->l:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic a(Lcom/applovin/impl/o6;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/o6;->l:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic a(Lcom/applovin/impl/o6;Lcom/applovin/impl/z4;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/z4;)V

    return-void
.end method

.method private a(Lcom/applovin/impl/z4;)V
    .registers 4

    if-eqz p1, :cond_11

    invoke-virtual {p0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->q0()Lcom/applovin/impl/a5;

    move-result-object v0

    invoke-virtual {p1}, Lcom/applovin/impl/z4;->a()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/applovin/impl/a5;->a(Lcom/applovin/impl/z4;Ljava/lang/Object;)V

    :cond_11
    return-void
.end method

.method public static synthetic b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    return-object p0
.end method

.method public static synthetic c(Lcom/applovin/impl/o6;)Lcom/applovin/impl/z4;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o6;->j:Lcom/applovin/impl/z4;

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/o6;)Lcom/applovin/impl/f6$b;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o6;->i:Lcom/applovin/impl/f6$b;

    return-object p0
.end method

.method public static synthetic e(Lcom/applovin/impl/o6;)Lcom/applovin/impl/z4;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/o6;->k:Lcom/applovin/impl/z4;

    return-object p0
.end method

.method private e()V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/k5;->a:Lcom/applovin/impl/sdk/l;

    sget-object v1, Lcom/applovin/impl/z4;->z3:Lcom/applovin/impl/z4;

    invoke-virtual {v0, v1}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_5e

    :cond_11
    invoke-virtual {p0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->x()Lcom/applovin/impl/r0;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/applovin/impl/sdk/utils/StringUtils;->getHostAndPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/r0;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    iget-object v1, p0, Lcom/applovin/impl/k5;->b:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Swapping primary endpoint with backup endpoint "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/network/a;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4a
    iget-object v0, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/applovin/impl/sdk/network/a;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1, v0}, Lcom/applovin/impl/sdk/network/a;->a(Ljava/lang/String;)V

    :cond_5e
    :goto_5e
    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/f6$b;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/o6;->i:Lcom/applovin/impl/f6$b;

    return-void
.end method

.method public abstract a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V
.end method

.method public abstract a(Ljava/lang/String;Ljava/lang/Object;I)V
.end method

.method public b(Lcom/applovin/impl/z4;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/o6;->k:Lcom/applovin/impl/z4;

    return-void
.end method

.method public c(Lcom/applovin/impl/z4;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/o6;->j:Lcom/applovin/impl/z4;

    return-void
.end method

.method public run()V
    .registers 5

    invoke-virtual {p0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->x()Lcom/applovin/impl/r0;

    move-result-object v0

    invoke-virtual {p0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->G0()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_31

    invoke-virtual {p0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->D0()Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_31

    :cond_1e
    const-string v0, "AppLovinSdk"

    const-string v1, "AppLovin SDK is disabled"

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/p;->h(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x16

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/applovin/impl/o6;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_31
    :goto_31
    invoke-direct {p0}, Lcom/applovin/impl/o6;->e()V

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_75

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x4

    if-lt v1, v3, :cond_75

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6b

    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/network/a;->b()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_64

    const-string v1, "POST"

    goto :goto_66

    :cond_64
    const-string v1, "GET"

    :goto_66
    iget-object v2, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v2, v1}, Lcom/applovin/impl/sdk/network/a;->c(Ljava/lang/String;)V

    :cond_6b
    iget-object v1, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    iget-object v2, p0, Lcom/applovin/impl/o6;->m:Lcom/applovin/impl/r0$b;

    iget-object v3, p0, Lcom/applovin/impl/o6;->h:Lcom/applovin/impl/r0$e;

    invoke-virtual {v0, v1, v2, v3}, Lcom/applovin/impl/r0;->a(Lcom/applovin/impl/sdk/network/a;Lcom/applovin/impl/r0$b;Lcom/applovin/impl/r0$e;)V

    return-void

    :cond_75
    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v0

    if-eqz v0, :cond_84

    iget-object v0, p0, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    iget-object v1, p0, Lcom/applovin/impl/k5;->b:Ljava/lang/String;

    const-string v3, "Task has an invalid or null request endpoint."

    invoke-virtual {v0, v1, v3}, Lcom/applovin/impl/sdk/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_84
    iget-object v0, p0, Lcom/applovin/impl/o6;->g:Lcom/applovin/impl/sdk/network/a;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0x384

    invoke-virtual {p0, v0, v1, v2, v2}, Lcom/applovin/impl/o6;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.applovin.impl.o6.a (com.applovin.impl.o6$a)
.class Lcom/applovin/impl/o6$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/r0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/sdk/l;

.field final synthetic b:Lcom/applovin/impl/o6;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/o6;Lcom/applovin/impl/sdk/l;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    iput-object p2, p0, Lcom/applovin/impl/o6$a;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V
    .registers 10

    const/16 p1, 0xc8

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p2, p1, :cond_d

    const/16 p1, 0x1f4

    if-lt p2, p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 p1, 0x1

    :goto_e
    const/16 v2, 0x1ad

    if-ne p2, v2, :cond_14

    const/4 v2, 0x1

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    const/16 v3, -0x3f1

    if-eq p2, v3, :cond_1a

    goto :goto_26

    :cond_1a
    iget-object v3, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v3}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/network/a;->q()Z

    move-result v3

    if-eqz v3, :cond_28

    :goto_26
    const/4 v3, 0x1

    goto :goto_29

    :cond_28
    const/4 v3, 0x0

    :goto_29
    const/16 v4, -0x384

    if-eq p2, v4, :cond_33

    const/16 v4, -0x3e8

    if-eq p2, v4, :cond_33

    const/4 v4, 0x1

    goto :goto_34

    :cond_33
    const/4 v4, 0x0

    :goto_34
    if-eqz v3, :cond_18c

    if-eqz v4, :cond_18c

    if-nez p1, :cond_48

    if-nez v2, :cond_48

    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->p()Z

    move-result p1

    if-eqz p1, :cond_18c

    :cond_48
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->a()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/network/a;->j()I

    move-result v2

    if-lez v2, :cond_159

    iget-object p3, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    iget-object p3, p3, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p3

    if-eqz p3, :cond_a8

    iget-object p3, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    iget-object p4, p3, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    iget-object p3, p3, Lcom/applovin/impl/k5;->b:Ljava/lang/String;

    const-string v2, "Unable to send request due to server failure (code "

    const-string v3, "). "

    invoke-static {p2, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/network/a;->j()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " attempts left, retrying in "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v3, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v3}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/network/a;->k()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " seconds..."

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p3, p2}, Lcom/applovin/impl/sdk/p;->k(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a8
    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/network/a;->j()I

    move-result p2

    sub-int/2addr p2, v1

    iget-object p3, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p3}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/applovin/impl/sdk/network/a;->a(I)V

    if-nez p2, :cond_104

    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p2}, Lcom/applovin/impl/o6;->c(Lcom/applovin/impl/o6;)Lcom/applovin/impl/z4;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/o6;Lcom/applovin/impl/z4;)V

    invoke-static {p1}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_104

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, 0x4

    if-lt p2, p3, :cond_104

    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    iget-object p2, p2, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_ed

    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    iget-object p3, p2, Lcom/applovin/impl/k5;->c:Lcom/applovin/impl/sdk/p;

    iget-object p2, p2, Lcom/applovin/impl/k5;->b:Ljava/lang/String;

    const-string p4, "Switching to backup endpoint "

    invoke-virtual {p4, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p2, p4}, Lcom/applovin/impl/sdk/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ed
    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p3

    invoke-virtual {p3}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/o6;Ljava/lang/String;)Ljava/lang/String;

    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/applovin/impl/sdk/network/a;->b(Ljava/lang/String;)V

    const/4 v0, 0x1

    :cond_104
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->a:Lcom/applovin/impl/sdk/l;

    sget-object p2, Lcom/applovin/impl/z4;->l3:Lcom/applovin/impl/z4;

    invoke-virtual {p1, p2}, Lcom/applovin/impl/sdk/l;->a(Lcom/applovin/impl/z4;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_119

    if-eqz v0, :cond_119

    const-wide/16 p1, 0x0

    goto :goto_149

    :cond_119
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->n()Z

    move-result p1

    if-eqz p1, :cond_13e

    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object p2, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p2}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/network/a;->c()I

    move-result p2

    int-to-double p2, p2

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p2

    double-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide p1

    goto :goto_149

    :cond_13e
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/network/a;->k()I

    move-result p1

    int-to-long p1, p1

    :goto_149
    iget-object p3, p0, Lcom/applovin/impl/o6$a;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p3}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object p3

    iget-object p4, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p4}, Lcom/applovin/impl/o6;->d(Lcom/applovin/impl/o6;)Lcom/applovin/impl/f6$b;

    move-result-object v0

    invoke-virtual {p3, p4, v0, p1, p2}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;Lcom/applovin/impl/f6$b;J)V

    return-void

    :cond_159
    if-eqz p1, :cond_175

    iget-object v0, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v0}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_175

    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->e(Lcom/applovin/impl/o6;)Lcom/applovin/impl/z4;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/o6;Lcom/applovin/impl/z4;)V

    goto :goto_17e

    :cond_175
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->c(Lcom/applovin/impl/o6;)Lcom/applovin/impl/z4;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/o6;Lcom/applovin/impl/z4;)V

    :goto_17e
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2, p3, p4}, Lcom/applovin/impl/o6;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_18c
    iget-object p1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {p1}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/network/a;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2, p3, p4}, Lcom/applovin/impl/o6;->a(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/Object;I)V
    .registers 6

    iget-object v0, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-virtual {v0}, Lcom/applovin/impl/k5;->b()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->x()Lcom/applovin/impl/r0;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v1}, Lcom/applovin/impl/o6;->a(Lcom/applovin/impl/o6;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/r0;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-static {v0}, Lcom/applovin/impl/o6;->b(Lcom/applovin/impl/o6;)Lcom/applovin/impl/sdk/network/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/applovin/impl/sdk/network/a;->a(I)V

    iget-object v0, p0, Lcom/applovin/impl/o6$a;->b:Lcom/applovin/impl/o6;

    invoke-virtual {v0, p1, p2, p3}, Lcom/applovin/impl/o6;->a(Ljava/lang/String;Ljava/lang/Object;I)V

    return-void
.end method
