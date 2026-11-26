###### Class com.google.android.gms.internal.cast.b2 (com.google.android.gms.internal.cast.b2)
.class public final Lcom/google/android/gms/internal/cast/b2;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lo7/b;

.field public static final e:Ljava/lang/String;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "ApplicationAnalyticsUtils"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/b2;->d:Lo7/b;

    const-string v0, "20.1.0"

    sput-object v0, Lcom/google/android/gms/internal/cast/b2;->e:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/b2;->a:Ljava/lang/String;

    const-string p2, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_ERROR"

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/cast/q4;->a(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/b2;->b:Ljava/util/Map;

    const-string p2, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_CHANGE_REASON"

    invoke-static {p1, p2}, Lcom/google/android/gms/internal/cast/q4;->a(Landroid/os/Bundle;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/b2;->c:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/internal/cast/a2;I)Lcom/google/android/gms/internal/cast/x2;
    .registers 7
    .annotation runtime Lorg/checkerframework/dataflow/qual/Pure;
    .end annotation

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object p1

    iget-object v0, p1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v0, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/x2;->i()Lcom/google/android/gms/internal/cast/p2;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/p2;->j(Lcom/google/android/gms/internal/cast/p2;)Lcom/google/android/gms/internal/cast/o2;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/b2;->c:Ljava/util/Map;

    if-eqz v1, :cond_2d

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    goto :goto_2d

    :cond_1f
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2f

    :cond_2d
    :goto_2d
    add-int/lit16 v1, p2, 0x2710

    :goto_2f
    invoke-virtual {v0, v1}, Lcom/google/android/gms/internal/cast/o2;->g(I)V

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/b2;->b:Ljava/util/Map;

    if-eqz v1, :cond_4f

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    goto :goto_4f

    :cond_41
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-static {p2}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_51

    :cond_4f
    :goto_4f
    add-int/lit16 p2, p2, 0x2710

    :goto_51
    iget-boolean v1, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v1, :cond_5b

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_5b
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v1, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v1, p2}, Lcom/google/android/gms/internal/cast/p2;->s(Lcom/google/android/gms/internal/cast/p2;I)V

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p2

    check-cast p2, Lcom/google/android/gms/internal/cast/p2;

    invoke-virtual {p1, p2}, Lcom/google/android/gms/internal/cast/w2;->g(Lcom/google/android/gms/internal/cast/p2;)V

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    return-object p1
.end method

.method public final b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;
    .registers 10

    invoke-static {}, Lcom/google/android/gms/internal/cast/x2;->j()Lcom/google/android/gms/internal/cast/w2;

    move-result-object v0

    iget-wide v1, p1, Lcom/google/android/gms/internal/cast/a2;->c:J

    iget-boolean v3, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_10

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_10
    iget-object v3, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v3, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v3, v1, v2}, Lcom/google/android/gms/internal/cast/x2;->s(Lcom/google/android/gms/internal/cast/x2;J)V

    iget v1, p1, Lcom/google/android/gms/internal/cast/a2;->d:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p1, Lcom/google/android/gms/internal/cast/a2;->d:I

    iget-boolean v2, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_26

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_26
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/cast/x2;->o(Lcom/google/android/gms/internal/cast/x2;I)V

    iget-object v1, p1, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    if-eqz v1, :cond_41

    iget-boolean v2, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_3a

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_3a
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/cast/x2;->v(Lcom/google/android/gms/internal/cast/x2;Ljava/lang/String;)V

    :cond_41
    iget-object v1, p1, Lcom/google/android/gms/internal/cast/a2;->g:Ljava/lang/String;

    if-eqz v1, :cond_55

    iget-boolean v2, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_4e

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_4e
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/cast/x2;->t(Lcom/google/android/gms/internal/cast/x2;Ljava/lang/String;)V

    :cond_55
    invoke-static {}, Lcom/google/android/gms/internal/cast/n2;->i()Lcom/google/android/gms/internal/cast/m2;

    move-result-object v1

    iget-boolean v2, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_62

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_62
    iget-object v2, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/n2;

    sget-object v3, Lcom/google/android/gms/internal/cast/b2;->e:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/cast/n2;->l(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V

    iget-boolean v2, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_74

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_74
    iget-object v2, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/n2;

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/b2;->a:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/google/android/gms/internal/cast/n2;->k(Lcom/google/android/gms/internal/cast/n2;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/n2;

    iget-boolean v2, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_8c

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_8c
    iget-object v2, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/x2;

    invoke-static {v2, v1}, Lcom/google/android/gms/internal/cast/x2;->q(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/n2;)V

    invoke-static {}, Lcom/google/android/gms/internal/cast/p2;->i()Lcom/google/android/gms/internal/cast/o2;

    move-result-object v1

    iget-object v2, p1, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    if-eqz v2, :cond_c7

    invoke-static {}, Lcom/google/android/gms/internal/cast/f3;->i()Lcom/google/android/gms/internal/cast/e3;

    move-result-object v2

    iget-object v3, p1, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    iget-boolean v5, v2, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v5, :cond_aa

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v2, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_aa
    iget-object v5, v2, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v5, Lcom/google/android/gms/internal/cast/f3;

    invoke-static {v5, v3}, Lcom/google/android/gms/internal/cast/f3;->k(Lcom/google/android/gms/internal/cast/f3;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/internal/cast/f3;

    iget-boolean v3, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v3, :cond_c0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_c0
    iget-object v3, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v3, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v3, v2}, Lcom/google/android/gms/internal/cast/p2;->o(Lcom/google/android/gms/internal/cast/p2;Lcom/google/android/gms/internal/cast/f3;)V

    :cond_c7
    iget-boolean v2, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_d0

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_d0
    iget-object v2, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v2, v4}, Lcom/google/android/gms/internal/cast/p2;->p(Lcom/google/android/gms/internal/cast/p2;Z)V

    iget-object v2, p1, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    if-eqz v2, :cond_120

    :try_start_db
    const-string v3, "-"

    const-string v5, ""

    invoke-virtual {v2, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x10

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/math/BigInteger;

    invoke-direct {v5, v3, v6}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v5}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v2
    :try_end_fa
    .catch Ljava/lang/NumberFormatException; {:try_start_db .. :try_end_fa} :catch_fb

    goto :goto_110

    :catch_fb
    move-exception v3

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v4

    sget-object v2, Lcom/google/android/gms/internal/cast/b2;->d:Lo7/b;

    iget-object v6, v2, Lo7/b;->a:Ljava/lang/String;

    const-string v7, "receiverSessionId %s is not valid for hash"

    invoke-virtual {v2, v7, v5}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-wide/16 v2, 0x0

    :goto_110
    iget-boolean v5, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v5, :cond_119

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_119
    iget-object v5, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v5, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v5, v2, v3}, Lcom/google/android/gms/internal/cast/p2;->q(Lcom/google/android/gms/internal/cast/p2;J)V

    :cond_120
    iget p1, p1, Lcom/google/android/gms/internal/cast/a2;->f:I

    iget-boolean v2, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz v2, :cond_12b

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v1, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_12b
    iget-object v2, v1, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast v2, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {v2, p1}, Lcom/google/android/gms/internal/cast/p2;->t(Lcom/google/android/gms/internal/cast/p2;I)V

    iget-boolean p1, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    if-eqz p1, :cond_13b

    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/g6;->f()V

    iput-boolean v4, v0, Lcom/google/android/gms/internal/cast/g6;->c:Z

    :cond_13b
    iget-object p1, v0, Lcom/google/android/gms/internal/cast/g6;->b:Lcom/google/android/gms/internal/cast/i6;

    check-cast p1, Lcom/google/android/gms/internal/cast/x2;

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/p2;

    invoke-static {p1, v1}, Lcom/google/android/gms/internal/cast/x2;->p(Lcom/google/android/gms/internal/cast/x2;Lcom/google/android/gms/internal/cast/p2;)V

    return-object v0
.end method
