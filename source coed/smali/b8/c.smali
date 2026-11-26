###### Class b8.c (b8.c)
.class public final Lb8/c;
.super Ljava/lang/Object;

# interfaces
.implements Lb8/a;
.implements Landroid/os/IInterface;


# instance fields
.field public final a:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb8/c;->a:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public final asBinder()Landroid/os/IBinder;
    .registers 2

    iget-object v0, p0, Lb8/c;->a:Landroid/os/IBinder;

    return-object v0
.end method
