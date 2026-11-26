###### Class l7.d (l7.d)
.class public final Ll7/d;
.super Landroid/os/AsyncTask;


# static fields
.field public static final c:Lo7/b;


# instance fields
.field public final a:Ll7/g;

.field public final b:Ll7/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "FetchBitmapTask"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Ll7/d;->c:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILl7/b;)V
    .registers 6

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    iput-object p4, p0, Ll7/d;->b:Ll7/b;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance p4, Ll7/c;

    invoke-direct {p4, p0}, Ll7/c;-><init>(Ll7/d;)V

    sget-object v0, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    :try_start_10
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/a4;->a(Landroid/content/Context;)Lcom/google/android/gms/internal/cast/e7;

    move-result-object p1

    new-instance v0, Lz7/b;

    invoke-direct {v0, p0}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-interface {p1, v0, p4, p2, p3}, Lcom/google/android/gms/internal/cast/e7;->L(Lz7/b;Ll7/c;II)Ll7/g;

    move-result-object p1
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_21} :catch_22
    .catch Lj7/x; {:try_start_10 .. :try_end_21} :catch_22

    goto :goto_3b

    :catch_22
    sget-object p1, Lcom/google/android/gms/internal/cast/a4;->a:Lo7/b;

    const-class p2, Lcom/google/android/gms/internal/cast/e7;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const-string p4, "newFetchBitmapTaskImpl"

    const/4 v0, 0x0

    aput-object p4, p3, v0

    const/4 p4, 0x1

    aput-object p2, p3, p4

    const-string p2, "Unable to call %s on %s."

    invoke-virtual {p1, p2, p3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    :goto_3b
    iput-object p1, p0, Ll7/d;->a:Ll7/g;

    return-void
.end method

.method public static synthetic a(Ll7/d;[Ljava/lang/Object;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, [Landroid/net/Uri;

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2d

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-nez p1, :cond_d

    goto :goto_2d

    :cond_d
    iget-object v3, p0, Ll7/d;->a:Ll7/g;

    if-nez v3, :cond_12

    goto :goto_2d

    :cond_12
    :try_start_12
    invoke-interface {v3, p1}, Ll7/g;->d(Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_16} :catch_17

    return-object p1

    :catch_17
    const-class p1, Ll7/g;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "doFetch"

    aput-object v4, v3, v0

    aput-object p1, v3, v2

    const-string p1, "Unable to call %s on %s."

    sget-object v0, Ll7/d;->c:Lo7/b;

    invoke-virtual {v0, p1, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2d
    :goto_2d
    return-object v1
.end method

.method public final onPostExecute(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Landroid/graphics/Bitmap;

    iget-object v0, p0, Ll7/d;->b:Ll7/b;

    if-eqz v0, :cond_10

    iget-object v1, v0, Ll7/b;->e:Ll7/a;

    if-eqz v1, :cond_d

    invoke-interface {v1, p1}, Ll7/a;->f(Landroid/graphics/Bitmap;)V

    :cond_d
    const/4 p1, 0x0

    iput-object p1, v0, Ll7/b;->d:Ll7/d;

    :cond_10
    return-void
.end method
