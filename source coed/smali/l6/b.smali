###### Class l6.b (l6.b)
.class public final Ll6/b;
.super Ljava/lang/Object;


# static fields
.field public static final d:Ll5/t;


# instance fields
.field public final a:Ll5/h;

.field public final b:Lcom/google/android/exoplayer2/Format;

.field public final c:Ld7/g0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ll5/t;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ll6/b;->d:Ll5/t;

    return-void
.end method

.method public constructor <init>(Ll5/h;Lcom/google/android/exoplayer2/Format;Ld7/g0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/b;->a:Ll5/h;

    iput-object p2, p0, Ll6/b;->b:Lcom/google/android/exoplayer2/Format;

    iput-object p3, p0, Ll6/b;->c:Ld7/g0;

    return-void
.end method
