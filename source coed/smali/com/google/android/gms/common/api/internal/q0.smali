###### Class com.google.android.gms.common.api.internal.q0 (com.google.android.gms.common.api.internal.q0)
.class public final Lcom/google/android/gms/common/api/internal/q0;
.super Lm8/c;

# interfaces
.implements Lr7/d$a;
.implements Lr7/d$b;


# static fields
.field public static final h:Ll8/b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/os/Handler;

.field public final c:Ll8/b;

.field public final d:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lt7/b;

.field public f:Ll8/f;

.field public g:Lcom/google/android/gms/common/api/internal/d0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ll8/e;->a:Ll8/b;

    sput-object v0, Lcom/google/android/gms/common/api/internal/q0;->h:Ll8/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lf8/f;Lt7/b;)V
    .registers 5

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.google.android.gms.signin.internal.ISignInCallbacks"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/q0;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/q0;->b:Landroid/os/Handler;

    iput-object p3, p0, Lcom/google/android/gms/common/api/internal/q0;->e:Lt7/b;

    iget-object p1, p3, Lt7/b;->b:Ljava/util/Set;

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/q0;->d:Ljava/util/Set;

    sget-object p1, Lcom/google/android/gms/common/api/internal/q0;->h:Ll8/b;

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/q0;->c:Ll8/b;

    return-void
.end method


# virtual methods
.method public final U0(I)V
    .registers 2

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    invoke-interface {p1}, Lr7/a$e;->l()V

    return-void
.end method

.method public final e1(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/api/internal/d0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void
.end method

.method public final onConnected()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    invoke-interface {v0, p0}, Ll8/f;->h(Lcom/google/android/gms/common/api/internal/q0;)V

    return-void
.end method
