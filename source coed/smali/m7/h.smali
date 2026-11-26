###### Class m7.h (m7.h)
.class public final Lm7/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lm7/b;


# direct methods
.method public constructor <init>(Lm7/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm7/h;->a:Lm7/b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 10

    iget-object p1, p0, Lm7/h;->a:Lm7/b;

    invoke-virtual {p1}, Lm7/b;->p()Lk7/d;

    move-result-object v0

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v1

    const-wide/16 v2, 0x7530

    if-eqz v1, :cond_2f

    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v4

    iget-object p1, p1, Lm7/b;->e:Lbg/g;

    sub-long/2addr v4, v2

    invoke-virtual {p1}, Lbg/g;->e()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p1}, Lbg/g;->g()J

    move-result-wide v6

    add-long/2addr v6, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lk7/d;->r(J)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    return-void

    :cond_2f
    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-virtual {v0, v4, v5}, Lk7/d;->r(J)Lcom/google/android/gms/common/api/internal/BasePendingResult;

    :cond_37
    return-void
.end method
