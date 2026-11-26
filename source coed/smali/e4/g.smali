###### Class e4.g (e4.g)
.class public final Le4/g;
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

.field public final synthetic i:Le4/h;


# direct methods
.method public constructor <init>(Le4/h;JIILe4/o;JJJJ)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/g;->i:Le4/h;

    iput-wide p2, p0, Le4/g;->a:J

    iput p4, p0, Le4/g;->b:I

    iput p5, p0, Le4/g;->c:I

    iput-object p6, p0, Le4/g;->d:Le4/o;

    iput-wide p7, p0, Le4/g;->e:J

    iput-wide p9, p0, Le4/g;->f:J

    iput-wide p11, p0, Le4/g;->g:J

    iput-wide p13, p0, Le4/g;->h:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Le4/g;->i:Le4/h;

    iget-object v2, v1, Le4/h;->j:Le4/h$b;

    iget v3, v1, Le4/h;->b:I

    iget-wide v4, v0, Le4/g;->e:J

    const-wide/16 v6, 0x3e8

    div-long v9, v4, v6

    iget-wide v4, v0, Le4/g;->f:J

    div-long v11, v4, v6

    iget-wide v13, v0, Le4/g;->g:J

    iget-wide v4, v0, Le4/g;->h:J

    move-wide v15, v4

    iget-wide v4, v0, Le4/g;->a:J

    iget v6, v0, Le4/g;->b:I

    iget v7, v0, Le4/g;->c:I

    iget-object v8, v0, Le4/g;->d:Le4/o;

    invoke-interface/range {v2 .. v16}, Le4/a;->l(IJIILe4/o;JJJJ)V

    return-void
.end method
