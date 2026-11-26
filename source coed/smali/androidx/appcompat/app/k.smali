###### Class androidx.appcompat.app.k (androidx.appcompat.app.k)
.class public abstract Landroidx/appcompat/app/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroidx/appcompat/app/k$c;

.field public static final b:I

.field public static c:Lp0/f;

.field public static d:Lp0/f;

.field public static e:Ljava/lang/Boolean;

.field public static f:Z

.field public static final g:Lv/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/b<",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/appcompat/app/k;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final h:Ljava/lang/Object;

.field public static final i:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroidx/appcompat/app/k$c;

    new-instance v1, Landroidx/appcompat/app/k$d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-direct {v0, v1}, Landroidx/appcompat/app/k$c;-><init>(Landroidx/appcompat/app/k$d;)V

    sput-object v0, Landroidx/appcompat/app/k;->a:Landroidx/appcompat/app/k$c;

    const/16 v0, -0x64

    sput v0, Landroidx/appcompat/app/k;->b:I

    const/4 v0, 0x0

    sput-object v0, Landroidx/appcompat/app/k;->c:Lp0/f;

    sput-object v0, Landroidx/appcompat/app/k;->d:Lp0/f;

    sput-object v0, Landroidx/appcompat/app/k;->e:Ljava/lang/Boolean;

    const/4 v0, 0x0

    sput-boolean v0, Landroidx/appcompat/app/k;->f:Z

    new-instance v1, Lv/b;

    invoke-direct {v1, v0}, Lv/b;-><init>(I)V

    sput-object v1, Landroidx/appcompat/app/k;->g:Lv/b;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/appcompat/app/k;->h:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/appcompat/app/k;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 5

    sget-object v0, Landroidx/appcompat/app/k;->e:Ljava/lang/Boolean;

    if-nez v0, :cond_39

    :try_start_4
    sget v0, Landroidx/appcompat/app/AppLocalesMetadataHolderService;->a:I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_13

    invoke-static {}, Landroidx/appcompat/app/AppLocalesMetadataHolderService$a;->a()I

    move-result v0

    or-int/lit16 v0, v0, 0x80

    goto :goto_15

    :cond_13
    const/16 v0, 0x280

    :goto_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Landroidx/appcompat/app/AppLocalesMetadataHolderService;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_39

    const-string v0, "autoStoreLocales"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Landroidx/appcompat/app/k;->e:Ljava/lang/Boolean;
    :try_end_34
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_34} :catch_35

    goto :goto_39

    :catch_35
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object p0, Landroidx/appcompat/app/k;->e:Ljava/lang/Boolean;

    :cond_39
    :goto_39
    sget-object p0, Landroidx/appcompat/app/k;->e:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static l(Landroidx/appcompat/app/k;)V
    .registers 4

    sget-object v0, Landroidx/appcompat/app/k;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    sget-object v1, Landroidx/appcompat/app/k;->g:Lv/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lv/b$a;

    invoke-direct {v2, v1}, Lv/b$a;-><init>(Lv/b;)V

    :cond_d
    :goto_d
    invoke-virtual {v2}, Lv/c;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {v2}, Lv/c;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/app/k;

    if-eq v1, p0, :cond_23

    if-nez v1, :cond_d

    :cond_23
    invoke-virtual {v2}, Lv/c;->remove()V

    goto :goto_d

    :catchall_27
    move-exception p0

    goto :goto_2b

    :cond_29
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_27

    throw p0
.end method


# virtual methods
.method public abstract c(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
.end method

.method public abstract d(I)Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation
.end method

.method public e()Landroid/content/Context;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract f()V
.end method

.method public abstract g()V
.end method

.method public abstract i()V
.end method

.method public abstract j()V
.end method

.method public abstract k()V
.end method

.method public abstract m(I)Z
.end method

.method public abstract n(I)V
.end method

.method public abstract o(Landroid/view/View;)V
.end method

.method public abstract p(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
.end method

.method public abstract q(Ljava/lang/CharSequence;)V
.end method

###### Class androidx.appcompat.app.k.a (androidx.appcompat.app.k$a)
.class public final Landroidx/appcompat/app/k$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Landroid/os/LocaleList;
    .registers 1

    invoke-static {p0}, Landroid/os/LocaleList;->forLanguageTags(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p0

    return-object p0
.end method

###### Class androidx.appcompat.app.k.b (androidx.appcompat.app.k$b)
.class public final Landroidx/appcompat/app/k$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static a(Ljava/lang/Object;)Landroid/os/LocaleList;
    .registers 1

    check-cast p0, Landroid/app/LocaleManager;

    invoke-virtual {p0}, Landroid/app/LocaleManager;->getApplicationLocales()Landroid/os/LocaleList;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/Object;Landroid/os/LocaleList;)V
    .registers 2

    check-cast p0, Landroid/app/LocaleManager;

    invoke-virtual {p0, p1}, Landroid/app/LocaleManager;->setApplicationLocales(Landroid/os/LocaleList;)V

    return-void
.end method

###### Class androidx.appcompat.app.k.c (androidx.appcompat.app.k$c)
.class public final Landroidx/appcompat/app/k$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/util/ArrayDeque;

.field public final c:Landroidx/appcompat/app/k$d;

.field public d:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/k$d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/k$c;->a:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/app/k$c;->b:Ljava/util/ArrayDeque;

    iput-object p1, p0, Landroidx/appcompat/app/k$c;->c:Landroidx/appcompat/app/k$d;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/k$c;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/app/k$c;->b:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    iput-object v1, p0, Landroidx/appcompat/app/k$c;->d:Ljava/lang/Runnable;

    if-eqz v1, :cond_17

    iget-object v2, p0, Landroidx/appcompat/app/k$c;->c:Landroidx/appcompat/app/k$d;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/k$d;->execute(Ljava/lang/Runnable;)V

    goto :goto_17

    :catchall_15
    move-exception v1

    goto :goto_19

    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_15

    throw v1
.end method

.method public final execute(Ljava/lang/Runnable;)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/app/k$c;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/appcompat/app/k$c;->b:Ljava/util/ArrayDeque;

    new-instance v2, Landroidx/appcompat/app/l;

    const/4 v3, 0x0

    invoke-direct {v2, v3, p0, p1}, Landroidx/appcompat/app/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Landroidx/appcompat/app/k$c;->d:Ljava/lang/Runnable;

    if-nez p1, :cond_18

    invoke-virtual {p0}, Landroidx/appcompat/app/k$c;->a()V

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_1a

    :cond_18
    :goto_18
    monitor-exit v0

    return-void

    :goto_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_16

    throw p1
.end method

###### Class androidx.appcompat.app.k.d (androidx.appcompat.app.k$d)
.class public final Landroidx/appcompat/app/k$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
