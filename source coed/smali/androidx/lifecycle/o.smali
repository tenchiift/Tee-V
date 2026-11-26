###### Class androidx.lifecycle.o (androidx.lifecycle.o)
.class public final Landroidx/lifecycle/o;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Landroidx/lifecycle/o;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

###### Class androidx.lifecycle.o.a (androidx.lifecycle.o$a)
.class public final Landroidx/lifecycle/o$a;
.super Landroidx/lifecycle/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/lifecycle/f;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    sget p2, Landroidx/lifecycle/d0;->b:I

    invoke-static {p1}, Landroidx/lifecycle/d0$a;->b(Landroid/app/Activity;)V

    return-void
.end method
