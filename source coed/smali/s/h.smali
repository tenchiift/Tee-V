###### Class s.h (s.h)
.class public abstract Ls/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field private mApplicationContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getApplicationContext()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Ls/h;->mApplicationContext:Landroid/content/Context;

    return-object v0
.end method

.method public abstract onCustomTabsServiceConnected(Landroid/content/ComponentName;Ls/d;)V
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6

    iget-object v0, p0, Ls/h;->mApplicationContext:Landroid/content/Context;

    if-eqz v0, :cond_2b

    new-instance v0, Ls/h$a;

    sget v1, Lb/d$a;->a:I

    if-nez p2, :cond_c

    const/4 p2, 0x0

    goto :goto_24

    :cond_c
    sget-object v1, Lb/d;->v:Ljava/lang/String;

    invoke-interface {p2, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    if-eqz v1, :cond_1c

    instance-of v2, v1, Lb/d;

    if-eqz v2, :cond_1c

    move-object p2, v1

    check-cast p2, Lb/d;

    goto :goto_24

    :cond_1c
    new-instance v1, Lb/d$a$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p2, v1, Lb/d$a$a;->a:Landroid/os/IBinder;

    move-object p2, v1

    :goto_24
    invoke-direct {v0, p2, p1}, Ls/d;-><init>(Lb/d;Landroid/content/ComponentName;)V

    invoke-virtual {p0, p1, v0}, Ls/h;->onCustomTabsServiceConnected(Landroid/content/ComponentName;Ls/d;)V

    return-void

    :cond_2b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Custom Tabs Service connected before an applicationcontext has been provided."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setApplicationContext(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Ls/h;->mApplicationContext:Landroid/content/Context;

    return-void
.end method

###### Class s.h.a (s.h$a)
.class public final Ls/h$a;
.super Ls/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation
