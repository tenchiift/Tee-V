###### Class b8.b (b8.b)
.class public abstract Lb8/b;
.super Lh8/a;

# interfaces
.implements Lb8/a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const-string v0, "com.google.android.gms.flags.IFlagProvider"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lb8/a;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.google.android.gms.flags.IFlagProvider"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v1, v0, Lb8/a;

    if-eqz v1, :cond_11

    check-cast v0, Lb8/a;

    return-object v0

    :cond_11
    new-instance v0, Lb8/c;

    invoke-direct {v0, p0}, Lb8/c;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
