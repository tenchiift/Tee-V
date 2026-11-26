###### Class q4.k (q4.k)
.class public final Lq4/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Le4/o;

.field public final synthetic e:J

.field public final synthetic f:J

.field public final synthetic g:Lq4/p;


# direct methods
.method public constructor <init>(Lq4/p;JIILe4/o;JJ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/k;->g:Lq4/p;

    iput-wide p2, p0, Lq4/k;->a:J

    iput p4, p0, Lq4/k;->b:I

    iput p5, p0, Lq4/k;->c:I

    iput-object p6, p0, Lq4/k;->d:Le4/o;

    iput-wide p7, p0, Lq4/k;->e:J

    iput-wide p9, p0, Lq4/k;->f:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    iget-object v0, p0, Lq4/k;->g:Lq4/p;

    iget-object v1, v0, Lq4/p;->h:Lq4/p$a;

    iget v2, v0, Lq4/p;->e:I

    iget-wide v3, p0, Lq4/k;->e:J

    const-wide/16 v5, 0x3e8

    div-long v8, v3, v5

    iget-wide v3, p0, Lq4/k;->f:J

    div-long v10, v3, v5

    iget-wide v3, p0, Lq4/k;->a:J

    iget v5, p0, Lq4/k;->b:I

    iget v6, p0, Lq4/k;->c:I

    iget-object v7, p0, Lq4/k;->d:Le4/o;

    invoke-interface/range {v1 .. v11}, Le4/a;->j(IJIILe4/o;JJ)V

    return-void
.end method
