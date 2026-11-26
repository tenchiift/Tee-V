###### Class r7.c (r7.c)
.class public abstract Lr7/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<O::",
        "Lr7/a$c;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lr7/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a<",
            "TO;>;"
        }
    .end annotation
.end field

.field public final d:Lr7/a$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TO;"
        }
    .end annotation
.end field

.field public final e:Lcom/google/android/gms/common/api/internal/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/internal/a<",
            "TO;>;"
        }
    .end annotation
.end field

.field public final f:Landroid/os/Looper;

.field public final g:I

.field public final h:Lah/s0;

.field public final i:Lcom/google/android/gms/common/api/internal/e;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Landroid/content/Context;Lr7/a;Lr7/a$c;Lr7/c$a;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lr7/a<",
            "TO;>;TO;",
            "Lr7/c$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Null context is not permitted."

    invoke-static {p1, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Api must not be null."

    invoke-static {p2, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead."

    invoke-static {p4, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lr7/c;->a:Landroid/content/Context;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2e

    :try_start_1f
    const-class v0, Landroid/content/Context;

    const-string v1, "getAttributionTag"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_2d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1f .. :try_end_2d} :catch_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_1f .. :try_end_2d} :catch_2e
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1f .. :try_end_2d} :catch_2e

    move-object v2, p1

    :catch_2e
    :cond_2e
    iput-object v2, p0, Lr7/c;->b:Ljava/lang/String;

    iput-object p2, p0, Lr7/c;->c:Lr7/a;

    iput-object p3, p0, Lr7/c;->d:Lr7/a$c;

    iget-object p1, p4, Lr7/c$a;->b:Landroid/os/Looper;

    iput-object p1, p0, Lr7/c;->f:Landroid/os/Looper;

    new-instance p1, Lcom/google/android/gms/common/api/internal/a;

    invoke-direct {p1, p2, p3, v2}, Lcom/google/android/gms/common/api/internal/a;-><init>(Lr7/a;Lr7/a$c;Ljava/lang/String;)V

    iput-object p1, p0, Lr7/c;->e:Lcom/google/android/gms/common/api/internal/a;

    new-instance p1, Lcom/google/android/gms/common/api/internal/e0;

    iget-object p1, p0, Lr7/c;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/google/android/gms/common/api/internal/e;->f(Landroid/content/Context;)Lcom/google/android/gms/common/api/internal/e;

    move-result-object p1

    iput-object p1, p0, Lr7/c;->i:Lcom/google/android/gms/common/api/internal/e;

    iget-object p2, p1, Lcom/google/android/gms/common/api/internal/e;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p2

    iput p2, p0, Lr7/c;->g:I

    iget-object p2, p4, Lr7/c$a;->a:Lah/s0;

    iput-object p2, p0, Lr7/c;->h:Lah/s0;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/4 p2, 0x7

    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method


# virtual methods
.method public final a()Lt7/b$a;
    .registers 7

    new-instance v0, Lt7/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lr7/c;->d:Lr7/a$c;

    instance-of v2, v1, Lr7/a$c$b;

    const/4 v3, 0x0

    if-eqz v2, :cond_22

    move-object v4, v1

    check-cast v4, Lr7/a$c$b;

    invoke-interface {v4}, Lr7/a$c$b;->a()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v4

    if-eqz v4, :cond_22

    iget-object v4, v4, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->d:Ljava/lang/String;

    if-nez v4, :cond_1a

    goto :goto_2d

    :cond_1a
    new-instance v3, Landroid/accounts/Account;

    const-string v5, "com.google"

    invoke-direct {v3, v4, v5}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    :cond_22
    instance-of v4, v1, Lr7/a$c$a;

    if-eqz v4, :cond_2d

    move-object v3, v1

    check-cast v3, Lr7/a$c$a;

    invoke-interface {v3}, Lr7/a$c$a;->b()Landroid/accounts/Account;

    move-result-object v3

    :cond_2d
    :goto_2d
    iput-object v3, v0, Lt7/b$a;->a:Landroid/accounts/Account;

    if-eqz v2, :cond_41

    check-cast v1, Lr7/a$c$b;

    invoke-interface {v1}, Lr7/a$c$b;->a()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v1

    if-nez v1, :cond_3c

    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    goto :goto_43

    :cond_3c
    invoke-virtual {v1}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->f()Ljava/util/HashSet;

    move-result-object v1

    goto :goto_43

    :cond_41
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    :goto_43
    iget-object v2, v0, Lt7/b$a;->b:Lv/b;

    if-nez v2, :cond_4f

    new-instance v2, Lv/b;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lv/b;-><init>(I)V

    iput-object v2, v0, Lt7/b$a;->b:Lv/b;

    :cond_4f
    iget-object v2, v0, Lt7/b$a;->b:Lv/b;

    invoke-virtual {v2, v1}, Lv/b;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Lr7/c;->a:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lt7/b$a;->d:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lt7/b$a;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final b(Lo7/g;)Lcom/google/android/gms/common/api/internal/h;
    .registers 5

    iget-object v0, p0, Lr7/c;->f:Landroid/os/Looper;

    const-string v1, "Listener must not be null"

    invoke-static {p1, v1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "Looper must not be null"

    invoke-static {v0, v1}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/google/android/gms/common/api/internal/h;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lg8/e;

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/google/android/gms/common/api/internal/h$a;

    const-string v2, "castDeviceControllerListenerKey"

    invoke-static {v2}, Lt7/g;->c(Ljava/lang/String;)V

    invoke-direct {v0, p1}, Lcom/google/android/gms/common/api/internal/h$a;-><init>(Ljava/lang/Object;)V

    iput-object v0, v1, Lcom/google/android/gms/common/api/internal/h;->a:Lcom/google/android/gms/common/api/internal/h$a;

    return-object v1
.end method

.method public final c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;
    .registers 7

    new-instance v0, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iget-object v1, p0, Lr7/c;->i:Lcom/google/android/gms/common/api/internal/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, p2, Lcom/google/android/gms/common/api/internal/m;->c:I

    invoke-virtual {v1, v0, v2, p0}, Lcom/google/android/gms/common/api/internal/e;->e(Lcom/google/android/gms/tasks/TaskCompletionSource;ILr7/c;)V

    new-instance v2, Lcom/google/android/gms/common/api/internal/v0;

    iget-object v3, p0, Lr7/c;->h:Lah/s0;

    invoke-direct {v2, p1, p2, v0, v3}, Lcom/google/android/gms/common/api/internal/v0;-><init>(ILcom/google/android/gms/common/api/internal/r0;Lcom/google/android/gms/tasks/TaskCompletionSource;Lah/s0;)V

    iget-object p1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance p2, Lcom/google/android/gms/common/api/internal/j0;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-direct {p2, v2, v1, p0}, Lcom/google/android/gms/common/api/internal/j0;-><init>(Lcom/google/android/gms/common/api/internal/g0;ILr7/c;)V

    const/4 v1, 0x4

    invoke-virtual {p1, v1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    invoke-virtual {v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->getTask()Lcom/google/android/gms/tasks/Task;

    move-result-object p1

    return-object p1
.end method

###### Class r7.c.a (r7.c$a)
.class public final Lr7/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final c:Lr7/c$a;


# instance fields
.field public final a:Lah/s0;

.field public final b:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lah/s0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lr7/c$a;

    invoke-direct {v2, v0, v1}, Lr7/c$a;-><init>(Lah/s0;Landroid/os/Looper;)V

    sput-object v2, Lr7/c$a;->c:Lr7/c$a;

    return-void
.end method

.method public constructor <init>(Lah/s0;Landroid/os/Looper;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr7/c$a;->a:Lah/s0;

    iput-object p2, p0, Lr7/c$a;->b:Landroid/os/Looper;

    return-void
.end method
