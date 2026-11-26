###### Class k7.g0 (k7.g0)
.class public final Lk7/g0;
.super Ljava/util/TimerTask;


# instance fields
.field public final synthetic a:Lk7/h0;


# direct methods
.method public constructor <init>(Lk7/h0;)V
    .registers 2

    iput-object p1, p0, Lk7/g0;->a:Lk7/h0;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lk7/g0;->a:Lk7/h0;

    iget-object v1, v0, Lk7/h0;->e:Lk7/d;

    iget-object v2, v0, Lk7/h0;->a:Ljava/util/HashSet;

    sget v3, Lk7/d;->k:I

    invoke-virtual {v1, v2}, Lk7/d;->z(Ljava/util/Set;)V

    iget-object v1, v1, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-wide v2, v0, Lk7/h0;->b:J

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
