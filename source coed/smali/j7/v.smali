###### Class j7.v (j7.v)
.class public abstract Lj7/v;
.super Lcom/google/android/gms/internal/cast/o;


# virtual methods
.method public final U0(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_1bc

    return v1

    :pswitch_6
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    const p1, 0xbdfcb8

    invoke-virtual {p3, p1}, Landroid/os/Parcel;->writeInt(I)V

    return v0

    :pswitch_10
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_3a

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->f(Lj7/f;I)V

    :cond_3a
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_3e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_68

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_68

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->i(Lj7/f;I)V

    :cond_68
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_6c
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    sget v2, Lcom/google/android/gms/internal/cast/c0;->a:I

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-eqz p2, :cond_7d

    const/4 v1, 0x1

    :cond_7d
    move-object p2, p0

    check-cast p2, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, p2, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    iget-object p2, p2, Lj7/z;->a:Lj7/h;

    if-eqz p2, :cond_9b

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {p2, p1, v1}, Lj7/h;->j(Lj7/f;Z)V

    :cond_9b
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_9f
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c9

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_c9

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->o(Lj7/f;Ljava/lang/String;)V

    :cond_c9
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_cd
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f7

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_f7

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->g(Lj7/f;I)V

    :cond_f7
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_fb
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v1, p2, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_121

    iget-object p2, p2, Lj7/z;->a:Lj7/h;

    if-eqz p2, :cond_121

    invoke-virtual {v1, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {p2, p1}, Lj7/h;->k(Lj7/f;)V

    :cond_121
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_125
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14f

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_14f

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->m(Lj7/f;I)V

    :cond_14f
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_153
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    move-object v1, p0

    check-cast v1, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v2, v1, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17d

    iget-object v1, v1, Lj7/z;->a:Lj7/h;

    if-eqz v1, :cond_17d

    invoke-virtual {v2, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {v1, p1, p2}, Lj7/h;->h(Lj7/f;Ljava/lang/String;)V

    :cond_17d
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_181
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Lz7/a$a;->e1(Landroid/os/IBinder;)Lz7/a;

    move-result-object p1

    move-object p2, p0

    check-cast p2, Lj7/z;

    invoke-static {p1}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    iget-object v1, p2, Lj7/z;->b:Ljava/lang/Class;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a7

    iget-object p2, p2, Lj7/z;->a:Lj7/h;

    if-eqz p2, :cond_1a7

    invoke-virtual {v1, p1}, Ljava/lang/Class;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj7/f;

    invoke-interface {p2, p1}, Lj7/h;->c(Lj7/f;)V

    :cond_1a7
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    return v0

    :pswitch_1ab
    move-object p1, p0

    check-cast p1, Lj7/z;

    new-instance p2, Lz7/b;

    iget-object p1, p1, Lj7/z;->a:Lj7/h;

    invoke-direct {p2, p1}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    invoke-static {p3, p2}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    return v0

    :pswitch_data_1bc
    .packed-switch 0x1
        :pswitch_1ab
        :pswitch_181
        :pswitch_153
        :pswitch_125
        :pswitch_fb
        :pswitch_cd
        :pswitch_9f
        :pswitch_6c
        :pswitch_3e
        :pswitch_10
        :pswitch_6
    .end packed-switch
.end method
