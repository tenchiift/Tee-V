###### Class a5.i (a5.i)
.class public final La5/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:La5/j;


# direct methods
.method public constructor <init>(La5/j;IJJ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La5/i;->d:La5/j;

    iput p2, p0, La5/i;->a:I

    iput-wide p3, p0, La5/i;->b:J

    iput-wide p5, p0, La5/i;->c:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, La5/i;->d:La5/j;

    iget-object v1, v0, La5/j;->b:La5/c;

    iget-wide v3, p0, La5/i;->b:J

    iget-wide v5, p0, La5/i;->c:J

    iget v2, p0, La5/i;->a:I

    invoke-interface/range {v1 .. v6}, La5/c;->g(IJJ)V

    return-void
.end method
