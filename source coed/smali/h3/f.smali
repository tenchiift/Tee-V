###### Class h3.f (h3.f)
.class public final Lh3/f;
.super Landroidx/lifecycle/k;


# static fields
.field public static final b:Lh3/f;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lh3/f;

    invoke-direct {v0}, Landroidx/lifecycle/k;-><init>()V

    sput-object v0, Lh3/f;->b:Lh3/f;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/q;)V
    .registers 3

    instance-of v0, p1, Landroidx/lifecycle/d;

    if-eqz v0, :cond_d

    check-cast p1, Landroidx/lifecycle/d;

    invoke-interface {p1}, Landroidx/lifecycle/d;->onStart()V

    invoke-interface {p1}, Landroidx/lifecycle/d;->i()V

    return-void

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " must implement androidx.lifecycle.DefaultLifecycleObserver."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()Landroidx/lifecycle/k$b;
    .registers 2

    sget-object v0, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    return-object v0
.end method

.method public final c(Landroidx/lifecycle/q;)V
    .registers 2

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "coil.request.GlobalLifecycle"

    return-object v0
.end method

###### Class h3.f.a (h3.f$a)
.class public final Lh3/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/r;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final getLifecycle()Landroidx/lifecycle/k;
    .registers 2

    sget-object v0, Lh3/f;->b:Lh3/f;

    return-object v0
.end method
