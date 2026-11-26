###### Class u4.a (u4.a)
.class public final Lu4/a;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lu4/a;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lu4/a;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v1, -0x1

    const/high16 v2, -0x1000000

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lu4/a;-><init>(IIIILandroid/graphics/Typeface;)V

    sput-object v0, Lu4/a;->f:Lu4/a;

    return-void
.end method

.method public constructor <init>(IIIILandroid/graphics/Typeface;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lu4/a;->a:I

    iput p2, p0, Lu4/a;->b:I

    iput p3, p0, Lu4/a;->c:I

    iput p4, p0, Lu4/a;->d:I

    iput-object p5, p0, Lu4/a;->e:Landroid/graphics/Typeface;

    return-void
.end method
