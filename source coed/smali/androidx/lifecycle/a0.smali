###### Class androidx.lifecycle.a0 (androidx.lifecycle.a0)
.class public final Landroidx/lifecycle/a0;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/r;


# static fields
.field public static final i:Landroidx/lifecycle/a0;


# instance fields
.field public a:I

.field public b:I

.field public c:Z

.field public d:Z

.field public e:Landroid/os/Handler;

.field public final f:Landroidx/lifecycle/t;

.field public final g:Lah/p5;

.field public final h:Landroidx/lifecycle/a0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/lifecycle/a0;

    invoke-direct {v0}, Landroidx/lifecycle/a0;-><init>()V

    sput-object v0, Landroidx/lifecycle/a0;->i:Landroidx/lifecycle/a0;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/a0;->c:Z

    iput-boolean v0, p0, Landroidx/lifecycle/a0;->d:Z

    new-instance v0, Landroidx/lifecycle/t;

    invoke-direct {v0, p0}, Landroidx/lifecycle/t;-><init>(Landroidx/lifecycle/r;)V

    iput-object v0, p0, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    new-instance v0, Lah/p5;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lah/p5;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Landroidx/lifecycle/a0;->g:Lah/p5;

    new-instance v0, Landroidx/lifecycle/a0$b;

    invoke-direct {v0, p0}, Landroidx/lifecycle/a0$b;-><init>(Landroidx/lifecycle/a0;)V

    iput-object v0, p0, Landroidx/lifecycle/a0;->h:Landroidx/lifecycle/a0$b;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget v0, p0, Landroidx/lifecycle/a0;->b:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroidx/lifecycle/a0;->b:I

    if-ne v0, v1, :cond_1e

    iget-boolean v0, p0, Landroidx/lifecycle/a0;->c:Z

    if-eqz v0, :cond_17

    iget-object v0, p0, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    sget-object v1, Landroidx/lifecycle/k$a;->ON_RESUME:Landroidx/lifecycle/k$a;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/t;->f(Landroidx/lifecycle/k$a;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/lifecycle/a0;->c:Z

    return-void

    :cond_17
    iget-object v0, p0, Landroidx/lifecycle/a0;->e:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/lifecycle/a0;->g:Lah/p5;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1e
    return-void
.end method

.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    iget-object v0, p0, Landroidx/lifecycle/a0;->f:Landroidx/lifecycle/t;

    return-object v0
.end method

###### Class androidx.lifecycle.a0.a (androidx.lifecycle.a0$a)
.class public final Landroidx/lifecycle/a0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(Landroid/app/Activity;Landroid/app/Application$ActivityLifecycleCallbacks;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/app/Activity;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

###### Class androidx.lifecycle.a0.b (androidx.lifecycle.a0$b)
.class public final Landroidx/lifecycle/a0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/lifecycle/a0;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/a0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/a0$b;->a:Landroidx/lifecycle/a0;

    return-void
.end method
