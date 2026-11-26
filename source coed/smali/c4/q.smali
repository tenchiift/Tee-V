###### Class c4.q (c4.q)
.class public final Lc4/q;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:Lc4/r;


# direct methods
.method public constructor <init>(Lc4/r;IJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/q;->d:Lc4/r;

    iput p2, p0, Lc4/q;->a:I

    iput-wide p3, p0, Lc4/q;->b:J

    iput-wide p5, p0, Lc4/q;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lc4/q;->d:Lc4/r;

    iget-object v1, v0, Lc4/r;->T:Lc4/r$a;

    iget-wide v3, p0, Lc4/q;->b:J

    iget-wide v5, p0, Lc4/q;->c:J

    iget v2, p0, Lc4/q;->a:I

    invoke-interface/range {v1 .. v6}, Lc4/r$a;->o(IJJ)V

    return-void
.end method
