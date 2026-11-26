###### Class com.google.android.gms.internal.cast.m (com.google.android.gms.internal.cast.m)
.class public final Lcom/google/android/gms/internal/cast/m;
.super Ljava/lang/Object;

# interfaces
.implements Ll7/a;
.implements Lf4/c;
.implements Lcom/google/android/gms/tasks/OnCompleteListener;
.implements Lo7/o;
.implements Lu3/b;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(J)V
    .registers 3

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast p1, Lo7/n;

    iget-object p1, p1, Lo7/n;->z:Lcom/google/android/gms/tasks/TaskCompletionSource;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V

    return-void
.end method

.method public b(JJ)I
    .registers 5

    iget-object p3, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast p3, Li4/a;

    iget-object p3, p3, Li4/a;->f:[J

    const/4 p4, 0x1

    invoke-static {p3, p1, p2, p4}, Lb5/r;->c([JJZ)I

    move-result p1

    return p1
.end method

.method public c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public d()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public e(Ljava/lang/Object;JI)V
    .registers 5

    if-eqz p4, :cond_12

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast p1, Lo7/n;

    iget-object p1, p1, Lo7/n;->z:Lcom/google/android/gms/tasks/TaskCompletionSource;

    new-instance p2, Ljava/io/IOException;

    const-string p3, "storing session is timeout"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    :cond_12
    return-void
.end method

.method public f(Landroid/graphics/Bitmap;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/n;

    if-eqz p1, :cond_19

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/n;->e:Landroid/view/View;

    if-eqz v1, :cond_e

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/n;->b:Landroid/widget/ImageView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/n;->b:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_19
    return-void
.end method

.method public g(IJ)J
    .registers 4

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast p2, Li4/a;

    iget-object p2, p2, Li4/a;->e:[J

    aget-wide p1, p2, p1

    return-wide p1
.end method

.method public get()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast v0, Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sget-object v1, Ly3/l;->c:Ljava/util/List;

    new-instance v1, Ly3/l;

    const/4 v2, 0x4

    const-string v3, "com.google.android.datatransport.events"

    invoke-direct {v1, v0, v2, v3}, Ly3/l;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    return-object v1
.end method

.method public h(I)Lg4/g;
    .registers 10

    new-instance v0, Lg4/g;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast v1, Li4/a;

    iget-object v2, v1, Li4/a;->d:[J

    aget-wide v3, v2, p1

    iget-object v1, v1, Li4/a;->c:[I

    aget p1, v1, p1

    int-to-long v1, p1

    move-wide v6, v3

    move-wide v4, v1

    move-wide v2, v6

    const/4 v1, 0x0

    invoke-direct/range {v0 .. v5}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    return-object v0
.end method

.method public l(J)I
    .registers 3

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast p1, Li4/a;

    iget p1, p1, Li4/a;->b:I

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public m(I)J
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast v0, Li4/a;

    iget-object v0, v0, Li4/a;->f:[J

    aget-wide v1, v0, p1

    return-wide v1
.end method

.method public onComplete(Lcom/google/android/gms/tasks/Task;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/m;->a:Ljava/lang/Object;

    check-cast v0, Lj7/d0;

    iget-object v0, v0, Lj7/d0;->a:Lj7/c;

    const-string v1, "launchApplication"

    invoke-static {v0, v1, p1}, Lj7/c;->l(Lj7/c;Ljava/lang/String;Lcom/google/android/gms/tasks/Task;)V

    return-void
.end method
