###### Class z7.a (z7.a)
.class public interface abstract Lz7/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/IInterface;

###### Class z7.a.AbstractBinderC0405a (z7.a$a)
.class public abstract Lz7/a$a;
.super Lg8/b;

# interfaces
.implements Lz7/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public static e1(Landroid/os/IBinder;)Lz7/a;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    const-string v0, "com.google.android.gms.dynamic.IObjectWrapper"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lz7/a;

    if-eqz v2, :cond_11

    check-cast v1, Lz7/a;

    return-object v1

    :cond_11
    new-instance v1, Lz7/d;

    invoke-direct {v1, p0, v0}, Lg8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1
.end method
