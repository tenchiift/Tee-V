###### Class qa.h (qa.h)
.class public final Lqa/h;
.super Ljava/lang/Object;

# interfaces
.implements Lqa/d$a;


# static fields
.field public static e:Lqa/h;


# instance fields
.field public a:F

.field public final b:Ljd/a;

.field public c:Lpa/a;

.field public d:Lqa/c;


# direct methods
.method public constructor <init>(Lh3/k;Ljd/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lqa/h;->a:F

    iput-object p2, p0, Lqa/h;->b:Ljd/a;

    return-void
.end method

.method public static b()Lqa/h;
    .registers 3

    sget-object v0, Lqa/h;->e:Lqa/h;

    if-nez v0, :cond_15

    new-instance v0, Ljd/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lh3/k;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lqa/h;

    invoke-direct {v2, v1, v0}, Lqa/h;-><init>(Lh3/k;Ljd/a;)V

    sput-object v2, Lqa/h;->e:Lqa/h;

    :cond_15
    sget-object v0, Lqa/h;->e:Lqa/h;

    return-object v0
.end method


# virtual methods
.method public final a(Z)V
    .registers 3

    if-eqz p1, :cond_b

    sget-object p1, Lua/a;->h:Lua/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lua/a;->b()V

    return-void

    :cond_b
    sget-object p1, Lua/a;->h:Lua/a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lua/a;->j:Landroid/os/Handler;

    if-eqz p1, :cond_1c

    sget-object v0, Lua/a;->l:Lua/a$d;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    sput-object p1, Lua/a;->j:Landroid/os/Handler;

    :cond_1c
    return-void
.end method
