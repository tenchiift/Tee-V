###### Class q4.l (q4.l)
.class public final Lq4/l;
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

.field public final synthetic g:J

.field public final synthetic h:J

.field public final synthetic i:Lq4/p;


# direct methods
.method public constructor <init>(Lq4/p;JIILe4/o;JJJJ)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/l;->i:Lq4/p;

    iput-wide p2, p0, Lq4/l;->a:J

    iput p4, p0, Lq4/l;->b:I

    iput p5, p0, Lq4/l;->c:I

    iput-object p6, p0, Lq4/l;->d:Le4/o;

    iput-wide p7, p0, Lq4/l;->e:J

    iput-wide p9, p0, Lq4/l;->f:J

    iput-wide p11, p0, Lq4/l;->g:J

    iput-wide p13, p0, Lq4/l;->h:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lq4/l;->i:Lq4/p;

    iget-object v2, v1, Lq4/p;->h:Lq4/p$a;

    iget v3, v1, Lq4/p;->e:I

    iget-wide v4, v0, Lq4/l;->e:J

    const-wide/16 v6, 0x3e8

    div-long v9, v4, v6

    iget-wide v4, v0, Lq4/l;->f:J

    div-long v11, v4, v6

    iget-wide v13, v0, Lq4/l;->g:J

    iget-wide v4, v0, Lq4/l;->h:J

    move-wide v15, v4

    iget-wide v4, v0, Lq4/l;->a:J

    iget v6, v0, Lq4/l;->b:I

    iget v7, v0, Lq4/l;->c:I

    iget-object v8, v0, Lq4/l;->d:Le4/o;

    invoke-interface/range {v2 .. v16}, Le4/a;->l(IJIILe4/o;JJJJ)V

    return-void
.end method
