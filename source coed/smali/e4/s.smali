###### Class e4.s (e4.s)
.class public abstract Le4/s;
.super Le4/c;


# instance fields
.field public final g:J

.field public final h:J

.field public final i:I


# direct methods
.method public constructor <init>(La5/e;La5/g;ILe4/o;JJII)V
    .registers 18

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    move/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Le4/c;-><init>(La5/e;La5/g;IILe4/o;I)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-wide p5, p0, Le4/s;->g:J

    iput-wide p7, p0, Le4/s;->h:J

    move/from16 p1, p9

    iput p1, p0, Le4/s;->i:I

    return-void
.end method
