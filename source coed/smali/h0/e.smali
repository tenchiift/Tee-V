###### Class h0.e (h0.e)
.class public final Lh0/e;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static final b:Ljava/lang/reflect/Field;

.field public static final c:Ljava/lang/reflect/Field;

.field public static final d:Ljava/lang/reflect/Method;

.field public static final e:Ljava/lang/reflect/Method;

.field public static final f:Ljava/lang/reflect/Method;

.field public static final g:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const-class v0, Landroid/app/Activity;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lh0/e;->g:Landroid/os/Handler;

    const/4 v1, 0x0

    :try_start_e
    const-string v2, "android.app.ActivityThread"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_15

    goto :goto_16

    :catchall_15
    move-object v2, v1

    :goto_16
    sput-object v2, Lh0/e;->a:Ljava/lang/Class;

    const/4 v2, 0x1

    :try_start_19
    const-string v3, "mMainThread"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_22
    .catchall {:try_start_19 .. :try_end_22} :catchall_23

    goto :goto_24

    :catchall_23
    move-object v3, v1

    :goto_24
    sput-object v3, Lh0/e;->b:Ljava/lang/reflect/Field;

    :try_start_26
    const-string v3, "mToken"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_2f
    .catchall {:try_start_26 .. :try_end_2f} :catchall_30

    goto :goto_32

    :catchall_30
    nop

    move-object v0, v1

    :goto_32
    sput-object v0, Lh0/e;->c:Ljava/lang/reflect/Field;

    sget-object v0, Lh0/e;->a:Ljava/lang/Class;

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v7, Landroid/os/IBinder;

    const-string v8, "performStopActivity"

    if-nez v0, :cond_43

    :goto_41
    move-object v0, v1

    goto :goto_57

    :cond_43
    :try_start_43
    new-array v9, v3, [Ljava/lang/Class;

    aput-object v7, v9, v5

    aput-object v6, v9, v2

    const-class v10, Ljava/lang/String;

    aput-object v10, v9, v4

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_54
    .catchall {:try_start_43 .. :try_end_54} :catchall_55

    goto :goto_57

    :catchall_55
    nop

    goto :goto_41

    :goto_57
    sput-object v0, Lh0/e;->d:Ljava/lang/reflect/Method;

    sget-object v0, Lh0/e;->a:Ljava/lang/Class;

    if-nez v0, :cond_5f

    :goto_5d
    move-object v0, v1

    goto :goto_6f

    :cond_5f
    :try_start_5f
    new-array v9, v4, [Ljava/lang/Class;

    aput-object v7, v9, v5

    aput-object v6, v9, v2

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_6c
    .catchall {:try_start_5f .. :try_end_6c} :catchall_6d

    goto :goto_6f

    :catchall_6d
    nop

    goto :goto_5d

    :goto_6f
    sput-object v0, Lh0/e;->e:Ljava/lang/reflect/Method;

    sget-object v0, Lh0/e;->a:Ljava/lang/Class;

    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1a

    if-eq v8, v9, :cond_7d

    const/16 v9, 0x1b

    if-ne v8, v9, :cond_ac

    :cond_7d
    if-nez v0, :cond_80

    goto :goto_ac

    :cond_80
    :try_start_80
    const-string v8, "requestRelaunchActivity"

    const/16 v9, 0x9

    new-array v9, v9, [Ljava/lang/Class;

    aput-object v7, v9, v5

    const-class v5, Ljava/util/List;

    aput-object v5, v9, v2

    aput-object v5, v9, v4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v9, v3

    const/4 v3, 0x4

    aput-object v6, v9, v3

    const-class v3, Landroid/content/res/Configuration;

    const/4 v4, 0x5

    aput-object v3, v9, v4

    const/4 v4, 0x6

    aput-object v3, v9, v4

    const/4 v3, 0x7

    aput-object v6, v9, v3

    const/16 v3, 0x8

    aput-object v6, v9, v3

    invoke-virtual {v0, v8, v9}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_ab
    .catchall {:try_start_80 .. :try_end_ab} :catchall_ac

    move-object v1, v0

    :catchall_ac
    :cond_ac
    :goto_ac
    sput-object v1, Lh0/e;->f:Ljava/lang/reflect/Method;

    return-void
.end method

###### Class h0.e.a (h0.e$a)
.class public final Lh0/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Landroid/app/Activity;

.field public final c:I

.field public d:Z

.field public e:Z

.field public f:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lh0/e$a;->d:Z

    iput-boolean v0, p0, Lh0/e$a;->e:Z

    iput-boolean v0, p0, Lh0/e$a;->f:Z

    iput-object p1, p0, Lh0/e$a;->b:Landroid/app/Activity;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iput p1, p0, Lh0/e$a;->c:I

    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    iget-object v0, p0, Lh0/e$a;->b:Landroid/app/Activity;

    if-ne v0, p1, :cond_a

    const/4 p1, 0x0

    iput-object p1, p0, Lh0/e$a;->b:Landroid/app/Activity;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh0/e$a;->e:Z

    :cond_a
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .registers 6

    iget-boolean v0, p0, Lh0/e$a;->e:Z

    if-eqz v0, :cond_3f

    iget-boolean v0, p0, Lh0/e$a;->f:Z

    if-nez v0, :cond_3f

    iget-boolean v0, p0, Lh0/e$a;->d:Z

    if-nez v0, :cond_3f

    iget-object v0, p0, Lh0/e$a;->a:Ljava/lang/Object;

    :try_start_e
    sget-object v1, Lh0/e;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3f

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_37

    iget v2, p0, Lh0/e$a;->c:I

    if-eq v0, v2, :cond_1f

    goto :goto_3f

    :cond_1f
    :try_start_1f
    sget-object v0, Lh0/e;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lh0/e;->g:Landroid/os/Handler;

    new-instance v2, Lh0/d;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p1, v1}, Lh0/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_37

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh0/e$a;->f:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lh0/e$a;->a:Ljava/lang/Object;

    return-void

    :catchall_37
    move-exception p1

    const-string v0, "ActivityRecreator"

    const-string v1, "Exception while fetching field values"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3f
    :goto_3f
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .registers 3

    iget-object v0, p0, Lh0/e$a;->b:Landroid/app/Activity;

    if-ne v0, p1, :cond_7

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh0/e$a;->d:Z

    :cond_7
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method
