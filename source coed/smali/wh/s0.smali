###### Class wh.s0 (wh.s0)
.class public final Lwh/s0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Luc/f;

.field public final d:Lah/j;

.field public final e:Z


# direct methods
.method public constructor <init>(Lah/j;)V
    .registers 6

    new-instance v0, Luc/f;

    const/high16 v1, -0x80000000

    const v2, 0x7fffffff

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Luc/d;-><init>(III)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, p0, Lwh/s0;->a:Z

    iput-boolean v3, p0, Lwh/s0;->b:Z

    iput-object v0, p0, Lwh/s0;->c:Luc/f;

    iput-object p1, p0, Lwh/s0;->d:Lah/j;

    iput-boolean v3, p0, Lwh/s0;->e:Z

    return-void
.end method
