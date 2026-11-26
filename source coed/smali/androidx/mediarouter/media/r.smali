###### Class androidx.mediarouter.media.r (androidx.mediarouter.media.r)
.class public final Landroidx/mediarouter/media/r;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final synthetic a:I

.field public final b:Z

.field public final c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Li7/c0;Z)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Landroidx/mediarouter/media/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    iput-boolean p2, p0, Landroidx/mediarouter/media/r;->b:Z

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Z)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Landroidx/mediarouter/media/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_a

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_a
    iput-object p1, p0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    iput-boolean p2, p0, Landroidx/mediarouter/media/r;->b:Z

    return-void
.end method

.method public static a(Landroid/os/Bundle;)Landroidx/mediarouter/media/r;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const-string v1, "routes"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_35

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_1d
    if-ge v5, v3, :cond_34

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Bundle;

    if-eqz v6, :cond_2d

    new-instance v7, Landroidx/mediarouter/media/n;

    invoke-direct {v7, v6}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    goto :goto_2e

    :cond_2d
    move-object v7, v0

    :goto_2e
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_34
    move-object v0, v4

    :cond_35
    const-string v1, "supportsDynamicGroupRoute"

    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    new-instance v1, Landroidx/mediarouter/media/r;

    invoke-direct {v1, v0, p0}, Landroidx/mediarouter/media/r;-><init>(Ljava/util/List;Z)V

    return-object v1
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v0, Li7/c0;

    check-cast p1, Lo7/h0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/e;

    iget-wide v1, v0, Li7/c0;->u:D

    iget-boolean v0, v0, Li7/c0;->v:Z

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object v3

    sget v4, Lcom/google/android/gms/internal/cast/c0;->a:I

    iget-boolean v4, p0, Landroidx/mediarouter/media/r;->b:Z

    invoke-virtual {v3, v4}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v3, v1, v2}, Landroid/os/Parcel;->writeDouble(D)V

    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 v0, 0x8

    invoke-virtual {p1, v3, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget v0, p0, Landroidx/mediarouter/media/r;->a:I

    packed-switch v0, :pswitch_data_4e

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaRouteProviderDescriptor{ routes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/mediarouter/media/r;->c:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", isValid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2b
    if-ge v4, v2, :cond_3f

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/n;

    if-eqz v5, :cond_40

    invoke-virtual {v5}, Landroidx/mediarouter/media/n;->i()Z

    move-result v5

    if-nez v5, :cond_3c

    goto :goto_40

    :cond_3c
    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    :cond_3f
    const/4 v3, 0x1

    :cond_40
    :goto_40
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method
