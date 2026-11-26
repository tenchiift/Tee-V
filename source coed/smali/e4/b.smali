###### Class e4.b (e4.b)
.class public abstract Le4/b;
.super Le4/s;


# instance fields
.field public final j:Z

.field public k:Li4/c;

.field public l:I


# direct methods
.method public constructor <init>(La5/e;La5/g;ILe4/o;JJIZI)V
    .registers 23

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move/from16 v9, p9

    move/from16 v10, p11

    invoke-direct/range {v0 .. v10}, Le4/s;-><init>(La5/e;La5/g;ILe4/o;JJII)V

    move/from16 p1, p10

    iput-boolean p1, p0, Le4/b;->j:Z

    return-void
.end method


# virtual methods
.method public abstract k()Lh4/a;
.end method

.method public abstract l()Lcom/google/android/exoplayer/MediaFormat;
.end method
