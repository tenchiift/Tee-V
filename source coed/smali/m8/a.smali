###### Class m8.a (m8.a)
.class public final Lm8/a;
.super Lt7/c;

# interfaces
.implements Ll8/f;


# instance fields
.field public final A:Z

.field public final B:Lt7/b;

.field public final C:Landroid/os/Bundle;

.field public final D:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Landroid/os/Bundle;Lr7/d$a;Lr7/d$b;)V
    .registers 14

    const/16 v3, 0x2c

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lt7/c;-><init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V

    const/4 p1, 0x1

    iput-boolean p1, v0, Lm8/a;->A:Z

    iput-object v4, v0, Lm8/a;->B:Lt7/b;

    iput-object p4, v0, Lm8/a;->C:Landroid/os/Bundle;

    iget-object p1, v4, Lt7/b;->g:Ljava/lang/Integer;

    iput-object p1, v0, Lm8/a;->D:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final f()Z
    .registers 2

    iget-boolean v0, p0, Lm8/a;->A:Z

    return v0
.end method

.method public final g()V
    .registers 2

    new-instance v0, Lt7/a$d;

    invoke-direct {v0, p0}, Lt7/a$d;-><init>(Lm8/a;)V

    invoke-virtual {p0, v0}, Lt7/a;->b(Lt7/a$c;)V

    return-void
.end method

.method public final h(Lcom/google/android/gms/common/api/internal/q0;)V
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lm8/a;->B:Lt7/b;

    iget-object v2, v2, Lt7/b;->a:Landroid/accounts/Account;
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_6} :catch_75

    const-string v3, "<<default account>>"

    if-eqz v2, :cond_b

    goto :goto_12

    :cond_b
    :try_start_b
    new-instance v2, Landroid/accounts/Account;

    const-string v4, "com.google"

    invoke-direct {v2, v3, v4}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_12
    iget-object v4, v2, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    iget-object v3, p0, Lt7/a;->c:Landroid/content/Context;

    sget-object v4, Lh7/a;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-static {v3}, Lt7/g;->f(Ljava/lang/Object;)V

    sget-object v4, Lh7/a;->c:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_26} :catch_75

    :try_start_26
    sget-object v5, Lh7/a;->d:Lh7/a;

    if-nez v5, :cond_38

    new-instance v5, Lh7/a;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v5, v3}, Lh7/a;-><init>(Landroid/content/Context;)V

    sput-object v5, Lh7/a;->d:Lh7/a;

    goto :goto_38

    :catchall_36
    move-exception v2

    goto :goto_71

    :cond_38
    :goto_38
    sget-object v3, Lh7/a;->d:Lh7/a;
    :try_end_3a
    .catchall {:try_start_26 .. :try_end_3a} :catchall_36

    :try_start_3a
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const-string v4, "defaultGoogleSignInAccount"

    invoke-virtual {v3, v4}, Lh7/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4a

    goto :goto_77

    :cond_4a
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const/16 v7, 0x14

    add-int/2addr v7, v5

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v5, "googleSignInAccount:"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lh7/a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_6a
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_6a} :catch_75

    if-eqz v3, :cond_77

    :try_start_6c
    invoke-static {v3}, Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;->g(Ljava/lang/String;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v3
    :try_end_70
    .catch Lorg/json/JSONException; {:try_start_6c .. :try_end_70} :catch_77
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_70} :catch_75

    goto :goto_78

    :goto_71
    :try_start_71
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v2

    :catch_75
    move-exception v2

    goto :goto_c4

    :catch_77
    :cond_77
    :goto_77
    move-object v3, v1

    :goto_78
    new-instance v4, Lcom/google/android/gms/common/internal/zat;

    iget-object v5, p0, Lm8/a;->D:Ljava/lang/Integer;

    invoke-static {v5}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x2

    invoke-direct {v4, v6, v2, v5, v3}, Lcom/google/android/gms/common/internal/zat;-><init>(ILandroid/accounts/Account;ILcom/google/android/gms/auth/api/signin/GoogleSignInAccount;)V

    invoke-virtual {p0}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lm8/e;

    new-instance v3, Lcom/google/android/gms/signin/internal/zai;

    invoke-direct {v3, v0, v4}, Lcom/google/android/gms/signin/internal/zai;-><init>(ILcom/google/android/gms/common/internal/zat;)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    iget-object v5, v2, Lf8/a;->b:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    sget v5, Lf8/c;->a:I

    invoke-virtual {v4, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/google/android/gms/signin/internal/zai;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v4, p1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3
    :try_end_ab
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_ab} :catch_75

    :try_start_ab
    iget-object v2, v2, Lf8/a;->a:Landroid/os/IBinder;

    const/16 v6, 0xc

    invoke-interface {v2, v6, v4, v3, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V
    :try_end_b5
    .catchall {:try_start_ab .. :try_end_b5} :catchall_bc

    :try_start_b5
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    goto :goto_e1

    :catchall_bc
    move-exception v2

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw v2
    :try_end_c4
    .catch Landroid/os/RemoteException; {:try_start_b5 .. :try_end_c4} :catch_75

    :goto_c4
    const-string v3, "Remote service probably died when signIn is called"

    const-string v4, "SignInClientImpl"

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_cb
    new-instance v3, Lcom/google/android/gms/signin/internal/zak;

    new-instance v5, Lcom/google/android/gms/common/ConnectionResult;

    const/16 v6, 0x8

    invoke-direct {v5, v6, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-direct {v3, v0, v5, v1}, Lcom/google/android/gms/signin/internal/zak;-><init>(ILcom/google/android/gms/common/ConnectionResult;Lcom/google/android/gms/common/internal/zav;)V

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/q0;->b:Landroid/os/Handler;

    new-instance v1, Lcom/google/android/gms/common/api/internal/p0;

    invoke-direct {v1, p1, v3}, Lcom/google/android/gms/common/api/internal/p0;-><init>(Lcom/google/android/gms/common/api/internal/q0;Lcom/google/android/gms/signin/internal/zak;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_e1
    .catch Landroid/os/RemoteException; {:try_start_cb .. :try_end_e1} :catch_e2

    :goto_e1
    return-void

    :catch_e2
    const-string p1, "ISignInCallbacks#onSignInComplete should be executed from the same process, unexpected RemoteException."

    invoke-static {v4, p1, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0xbdfcb8

    return v0
.end method

.method public final q(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.signin.internal.ISignInService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lm8/e;

    if-eqz v2, :cond_11

    check-cast v1, Lm8/e;

    return-object v1

    :cond_11
    new-instance v1, Lm8/e;

    invoke-direct {v1, p1, v0}, Lf8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1
.end method

.method public final u()Landroid/os/Bundle;
    .registers 4

    iget-object v0, p0, Lm8/a;->B:Lt7/b;

    iget-object v1, v0, Lt7/b;->d:Ljava/lang/String;

    iget-object v2, p0, Lt7/a;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, Lm8/a;->C:Landroid/os/Bundle;

    if-nez v1, :cond_19

    const-string v1, "com.google.android.gms.signin.internal.realClientPackageName"

    iget-object v0, v0, Lt7/b;->d:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    return-object v2
.end method

.method public final w()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.signin.internal.ISignInService"

    return-object v0
.end method

.method public final x()Ljava/lang/String;
    .registers 2

    const-string v0, "com.google.android.gms.signin.service.START"

    return-object v0
.end method
