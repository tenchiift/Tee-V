###### Class ff.c (ff.c)
.class public final Lff/c;
.super Ljava/lang/Object;

# interfaces
.implements Lff/i;
.implements Lcom/google/android/gms/common/api/internal/l;


# instance fields
.field public final a:Ljava/io/Serializable;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lff/c;->a:Ljava/io/Serializable;

    return-void
.end method

.method public synthetic constructor <init>(Lo7/z;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lff/c;->a:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lff/c;->a:Ljava/io/Serializable;

    check-cast v0, [Ljava/lang/String;

    check-cast p1, Lo7/a0;

    check-cast p2, Lcom/google/android/gms/tasks/TaskCompletionSource;

    new-instance v1, Lo7/x;

    invoke-direct {v1, p2}, Lo7/x;-><init>(Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    invoke-virtual {p1}, Lt7/a;->v()Landroid/os/IInterface;

    move-result-object p1

    check-cast p1, Lo7/h;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/a;->U0()Landroid/os/Parcel;

    move-result-object p2

    invoke-static {p2, v1}, Lcom/google/android/gms/internal/cast/c0;->c(Landroid/os/Parcel;Landroid/os/IInterface;)V

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    const/4 v0, 0x6

    invoke-virtual {p1, p2, v0}, Lcom/google/android/gms/internal/cast/a;->u1(Landroid/os/Parcel;I)V

    return-void
.end method

.method public getContentLength()J
    .registers 3

    iget-object v0, p0, Lff/c;->a:Ljava/io/Serializable;

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public getContentType()Ljava/lang/String;
    .registers 2

    const-string v0, "application/octet-stream"

    return-object v0
.end method

.method public writeTo(Ljava/io/OutputStream;)V
    .registers 4

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lff/c;->a:Ljava/io/Serializable;

    check-cast v1, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_9
    invoke-static {v0, p1}, Landroidx/lifecycle/s;->g(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_10

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :catchall_10
    move-exception p1

    :try_start_11
    throw p1
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_12

    :catchall_12
    move-exception v1

    invoke-static {v0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
.end method
