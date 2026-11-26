###### Class com.google.android.gms.internal.cast.c8 (com.google.android.gms.internal.cast.c8)
.class public abstract Lcom/google/android/gms/internal/cast/c8;
.super Lcom/google/android/gms/internal/cast/o;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x3

    const-string v1, "There is no default route.  The media router has not yet been fully initialized."

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch p1, :pswitch_data_242

    return v4

    :pswitch_a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    move-object p2, p0

    check-cast p2, Lcom/google/android/gms/internal/cast/g;

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroidx/mediarouter/media/w;->h(I)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :pswitch_1d
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/cast/g;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d;->p:Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_3d

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object p2

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    const/4 v4, 0x1

    :cond_3d
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    sget p1, Lcom/google/android/gms/internal/cast/c0;->a:I

    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :pswitch_46
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/cast/g;

    iget-object p2, p1, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_53
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_63
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/mediarouter/media/w$a;

    iget-object v4, p1, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v4, v2}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    goto :goto_63

    :cond_75
    invoke-virtual {p2}, Ljava/util/HashMap;->clear()V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :pswitch_7c
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :pswitch_86
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/cast/g;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object p1

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v3

    :pswitch_9b
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Lcom/google/android/gms/internal/cast/g;

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p2, p2, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_b3
    if-ge v1, v0, :cond_c7

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v1, v1, 0x1

    check-cast v5, Landroidx/mediarouter/media/w$g;

    iget-object v6, v5, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b3

    iget-object v2, v5, Landroidx/mediarouter/media/w$g;->r:Landroid/os/Bundle;

    :cond_c7
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    sget p1, Lcom/google/android/gms/internal/cast/c0;->a:I

    if-nez v2, :cond_d2

    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :cond_d2
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v2, p3, v3}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    return v3

    :pswitch_d9
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/cast/g;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_ff

    invoke-static {}, Landroidx/mediarouter/media/w;->e()Landroidx/mediarouter/media/w$g;

    move-result-object p2

    iget-object p2, p2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    sget p2, Lcom/google/android/gms/internal/cast/c0;->a:I

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :cond_ff
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_105
    move-object p1, p0

    check-cast p1, Lcom/google/android/gms/internal/cast/g;

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p1, p1, Landroidx/mediarouter/media/w$d;->o:Landroidx/mediarouter/media/w$g;

    if-eqz p1, :cond_129

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-boolean p2, Landroidx/mediarouter/media/w;->c:Z

    if-eqz p2, :cond_120

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_120
    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p2, p1, v0}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :cond_129
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_12f
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Lcom/google/android/gms/internal/cast/g;

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p2, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object p2, p2, Landroidx/mediarouter/media/w$d;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_146
    if-ge v4, v1, :cond_167

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    check-cast v2, Landroidx/mediarouter/media/w$g;

    iget-object v5, v2, Landroidx/mediarouter/media/w$g;->c:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_146

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-boolean p1, Landroidx/mediarouter/media/w;->c:Z

    if-eqz p1, :cond_162

    invoke-virtual {v2}, Landroidx/mediarouter/media/w$g;->toString()Ljava/lang/String;

    :cond_162
    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    invoke-virtual {p1, v2, v0}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_167
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :pswitch_16b
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v0, p0

    check-cast v0, Lcom/google/android/gms/internal/cast/g;

    invoke-static {p1}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object p1

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Landroidx/mediarouter/media/w;->f(Landroidx/mediarouter/media/v;I)Z

    move-result p1

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v3

    :pswitch_18e
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    move-object p2, p0

    check-cast p2, Lcom/google/android/gms/internal/cast/g;

    invoke-static {p1}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1ab

    invoke-virtual {p2, p1}, Lcom/google/android/gms/internal/cast/g;->u1(Landroidx/mediarouter/media/v;)V

    goto :goto_1bc

    :cond_1ab
    new-instance v0, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/google/android/gms/internal/cast/e;

    invoke-direct {v1, p2, p1}, Lcom/google/android/gms/internal/cast/e;-><init>(Lcom/google/android/gms/internal/cast/g;Landroidx/mediarouter/media/v;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1bc
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :pswitch_1c0
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v0, p0

    check-cast v0, Lcom/google/android/gms/internal/cast/g;

    invoke-static {p1}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1e1

    invoke-virtual {v0, p1, p2}, Lcom/google/android/gms/internal/cast/g;->t1(Landroidx/mediarouter/media/v;I)V

    goto :goto_1f2

    :cond_1e1
    new-instance v1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/google/android/gms/internal/cast/f;

    invoke-direct {v2, v0, p1, p2}, Lcom/google/android/gms/internal/cast/f;-><init>(Lcom/google/android/gms/internal/cast/g;Landroidx/mediarouter/media/v;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_1f2
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    :pswitch_1f6
    sget-object p1, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-static {p2, p1}, Lcom/google/android/gms/internal/cast/c0;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/Bundle;

    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    if-nez p2, :cond_205

    goto :goto_218

    :cond_205
    const-string v0, "com.google.android.gms.cast.framework.internal.IMediaRouterCallback"

    invoke-interface {p2, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lcom/google/android/gms/internal/cast/v8;

    if-eqz v2, :cond_213

    move-object v2, v1

    check-cast v2, Lcom/google/android/gms/internal/cast/v8;

    goto :goto_218

    :cond_213
    new-instance v2, Lcom/google/android/gms/internal/cast/u8;

    invoke-direct {v2, p2, v0}, Lcom/google/android/gms/internal/cast/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    :goto_218
    move-object p2, p0

    check-cast p2, Lcom/google/android/gms/internal/cast/g;

    invoke-static {p1}, Landroidx/mediarouter/media/v;->b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;

    move-result-object p1

    iget-object p2, p2, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22f

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p2, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22f
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    new-instance p2, Lcom/google/android/gms/internal/cast/b;

    invoke-direct {p2, v2}, Lcom/google/android/gms/internal/cast/b;-><init>(Lcom/google/android/gms/internal/cast/v8;)V

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v3

    nop

    :pswitch_data_242
    .packed-switch 0x1
        :pswitch_1f6
        :pswitch_1c0
        :pswitch_18e
        :pswitch_16b
        :pswitch_12f
        :pswitch_105
        :pswitch_d9
        :pswitch_9b
        :pswitch_86
        :pswitch_7c
        :pswitch_46
        :pswitch_1d
        :pswitch_a
    .end packed-switch
.end method

###### Class com.google.android.gms.internal.cast.e (com.google.android.gms.internal.cast.e)
.class public final synthetic Lcom/google/android/gms/internal/cast/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/g;

.field public final synthetic b:Landroidx/mediarouter/media/v;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/g;Landroidx/mediarouter/media/v;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/e;->a:Lcom/google/android/gms/internal/cast/g;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/e;->b:Landroidx/mediarouter/media/v;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/e;->a:Lcom/google/android/gms/internal/cast/g;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/e;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/g;->u1(Landroidx/mediarouter/media/v;)V

    return-void
.end method

###### Class com.google.android.gms.internal.cast.f (com.google.android.gms.internal.cast.f)
.class public final synthetic Lcom/google/android/gms/internal/cast/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/g;

.field public final synthetic b:Landroidx/mediarouter/media/v;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/g;Landroidx/mediarouter/media/v;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/f;->a:Lcom/google/android/gms/internal/cast/g;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/f;->b:Landroidx/mediarouter/media/v;

    iput p3, p0, Lcom/google/android/gms/internal/cast/f;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/f;->a:Lcom/google/android/gms/internal/cast/g;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/f;->b:Landroidx/mediarouter/media/v;

    iget v2, p0, Lcom/google/android/gms/internal/cast/f;->c:I

    iget-object v3, v0, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    monitor-enter v3

    :try_start_9
    invoke-virtual {v0, v1, v2}, Lcom/google/android/gms/internal/cast/g;->t1(Landroidx/mediarouter/media/v;I)V

    monitor-exit v3

    return-void

    :catchall_e
    move-exception v0

    monitor-exit v3
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_e

    throw v0
.end method
