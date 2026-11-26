###### Class o7.t (o7.t)
.class public final synthetic Lo7/t;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;
.implements Lu3/b;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lo7/t;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lo7/t;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lo7/z;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lo7/t;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)Lorg/json/JSONObject;
    .registers 6

    const/4 p1, 0x0

    invoke-static {p1, p1, p1, p1}, Lta/a;->a(IIII)Lorg/json/JSONObject;

    move-result-object v0

    sget-object v1, Lb5/i;->b:Landroid/app/UiModeManager;

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v1

    if-eq v1, v2, :cond_17

    const/4 v3, 0x4

    if-eq v1, v3, :cond_14

    goto :goto_17

    :cond_14
    sget-object v1, Lta/c;->a:Loa/h;

    goto :goto_19

    :cond_17
    :goto_17
    sget-object v1, Loa/h;->b:Loa/h;

    :goto_19
    sget-object v3, Lta/a$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v3, v1

    if-eq v1, v2, :cond_24

    goto :goto_25

    :cond_24
    const/4 p1, 0x1

    :goto_25
    :try_start_25
    const-string v1, "noOutputDevice"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_2a
    .catch Lorg/json/JSONException; {:try_start_25 .. :try_end_2a} :catch_2b

    return-object v0

    :catch_2b
    move-exception p1

    const-string v1, "Error with setting output device status"

    const-string v2, "OMIDLIB"

    invoke-static {v2, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lo7/t;->a:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/String;

    check-cast p1, Lo7/a0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    new-instance v1, Lo7/w;

    invoke-direct {v1, p2}, Lo7/w;-><init>(Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/h;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object p2

    invoke-static {p2, v1}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    const/4 v0, 0x5

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    return-void
.end method

.method public b(Ljava/util/List;)Ljava/lang/String;
    .registers 5

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljava/lang/CharSequence;

    if-eqz v2, :cond_1d

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_21

    :cond_1d
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v1, p0, Lo7/t;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljava/lang/CharSequence;

    if-eqz v2, :cond_3f

    check-cast v1, Ljava/lang/CharSequence;

    goto :goto_43

    :cond_3f
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_46} :catch_4c

    goto :goto_24

    :cond_47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catch_4c
    move-exception p1

    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public c()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lo7/t;->a:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public get()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lo7/t;->a:Ljava/lang/Object;

    check-cast v0, Lu3/c;

    iget-object v0, v0, Lu3/c;->a:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    new-instance v1, La4/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, La4/b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lt3/h;

    invoke-direct {v3, v0, v1, v2}, Lt3/h;-><init>(Landroid/content/Context;La4/a;La4/a;)V

    return-object v3
.end method
