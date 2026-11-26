###### Class com.google.android.gms.common.api.internal.p0 (com.google.android.gms.common.api.internal.p0)
.class public final Lcom/google/android/gms/common/api/internal/p0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/signin/internal/zak;

.field public final synthetic b:Lcom/google/android/gms/common/api/internal/q0;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/q0;Lcom/google/android/gms/signin/internal/zak;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/p0;->b:Lcom/google/android/gms/common/api/internal/q0;

    iput-object p2, p0, Lcom/google/android/gms/common/api/internal/p0;->a:Lcom/google/android/gms/signin/internal/zak;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/p0;->a:Lcom/google/android/gms/signin/internal/zak;

    iget-object v1, v0, Lcom/google/android/gms/signin/internal/zak;->b:Lcom/google/android/gms/common/ConnectionResult;

    iget v2, v1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/p0;->b:Lcom/google/android/gms/common/api/internal/q0;

    if-nez v2, :cond_80

    iget-object v0, v0, Lcom/google/android/gms/signin/internal/zak;->c:Lcom/google/android/gms/common/internal/zav;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/google/android/gms/common/internal/zav;->c:Lcom/google/android/gms/common/ConnectionResult;

    iget v2, v1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    if-nez v2, :cond_61

    iget-object v1, v3, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    iget-object v0, v0, Lcom/google/android/gms/common/internal/zav;->b:Landroid/os/IBinder;

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    goto :goto_33

    :cond_1d
    sget v2, Lcom/google/android/gms/common/internal/b$a;->a:I

    const-string v2, "com.google.android.gms.common.internal.IAccountAccessor"

    invoke-interface {v0, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v4

    instance-of v5, v4, Lcom/google/android/gms/common/internal/b;

    if-eqz v5, :cond_2d

    move-object v0, v4

    check-cast v0, Lcom/google/android/gms/common/internal/b;

    goto :goto_33

    :cond_2d
    new-instance v4, Lcom/google/android/gms/common/internal/c;

    invoke-direct {v4, v0, v2}, Lg8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    move-object v0, v4

    :goto_33
    iget-object v2, v3, Lcom/google/android/gms/common/api/internal/q0;->d:Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_4b

    if-nez v2, :cond_3d

    goto :goto_4b

    :cond_3d
    iput-object v0, v1, Lcom/google/android/gms/common/api/internal/d0;->c:Lcom/google/android/gms/common/internal/b;

    iput-object v2, v1, Lcom/google/android/gms/common/api/internal/d0;->d:Ljava/util/Set;

    iget-boolean v4, v1, Lcom/google/android/gms/common/api/internal/d0;->e:Z

    if-eqz v4, :cond_85

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/d0;->a:Lr7/a$e;

    invoke-interface {v1, v0, v2}, Lr7/a$e;->j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V

    goto :goto_85

    :cond_4b
    :goto_4b
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    const-string v2, "GoogleApiManager"

    const-string v4, "Received null response from onSignInSuccess"

    invoke-static {v2, v4, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v2, 0x4

    invoke-direct {v0, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {v1, v0}, Lcom/google/android/gms/common/api/internal/d0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    goto :goto_85

    :cond_61
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/Exception;

    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    const-string v4, "Sign-in succeeded with resolve account failure: "

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "SignInCoordinator"

    invoke-static {v4, v0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v3, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/d0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v0, v3, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    invoke-interface {v0}, Lr7/a$e;->l()V

    return-void

    :cond_80
    iget-object v0, v3, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/d0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    :cond_85
    :goto_85
    iget-object v0, v3, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    invoke-interface {v0}, Lr7/a$e;->l()V

    return-void
.end method
