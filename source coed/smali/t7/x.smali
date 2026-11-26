###### Class t7.x (t7.x)
.class public final Lt7/x;
.super Lz7/c;


# static fields
.field public static final b:Lt7/x;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lt7/x;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lt7/x;->b:Lt7/x;

    return-void
.end method

.method public static c(Landroid/content/Context;II)Landroid/view/View;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lz7/c$a;
        }
    .end annotation

    sget-object v0, Lt7/x;->b:Lt7/x;

    :try_start_2
    new-instance v1, Lcom/google/android/gms/common/internal/zax;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, p2, v3}, Lcom/google/android/gms/common/internal/zax;-><init>(III[Lcom/google/android/gms/common/api/Scope;)V

    new-instance v2, Lz7/b;

    invoke-direct {v2, p0}, Lz7/b;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Lz7/c;->b(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lt7/s;

    invoke-virtual {p0, v2, v1}, Lt7/s;->U0(Lz7/b;Lcom/google/android/gms/common/internal/zax;)Lz7/a;

    move-result-object p0

    invoke-static {p0}, Lz7/b;->t1(Lz7/a;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    move-exception p0

    new-instance v0, Lz7/c$a;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Could not get button with size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " and color "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public final a(Landroid/os/IBinder;)Lt7/s;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    const-string v0, "com.google.android.gms.common.internal.ISignInButtonCreator"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1

    instance-of v2, v1, Lt7/s;

    if-eqz v2, :cond_11

    check-cast v1, Lt7/s;

    return-object v1

    :cond_11
    new-instance v1, Lt7/s;

    invoke-direct {v1, p1, v0}, Lf8/a;-><init>(Landroid/os/IBinder;Ljava/lang/String;)V

    return-object v1
.end method
