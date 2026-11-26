###### Class q0.a (q0.a)
.class public final Lq0/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ll0/f$a;

.field public final b:Lq0/l;


# direct methods
.method public constructor <init>(Ll0/f$a;Lq0/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/a;->a:Ll0/f$a;

    iput-object p2, p0, Lq0/a;->b:Lq0/l;

    return-void
.end method


# virtual methods
.method public final a(Lq0/h$a;)V
    .registers 6

    iget v0, p1, Lq0/h$a;->b:I

    iget-object v1, p0, Lq0/a;->b:Lq0/l;

    iget-object v2, p0, Lq0/a;->a:Ll0/f$a;

    if-nez v0, :cond_14

    iget-object p1, p1, Lq0/h$a;->a:Landroid/graphics/Typeface;

    new-instance v0, Lha/d0;

    const/4 v3, 0x1

    invoke-direct {v0, v3, v2, p1}, Lha/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lq0/l;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_14
    new-instance p1, Lcom/google/android/gms/common/api/internal/x;

    const/4 v3, 0x1

    invoke-direct {p1, v0, v3, v2}, Lcom/google/android/gms/common/api/internal/x;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v1, p1}, Lq0/l;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
