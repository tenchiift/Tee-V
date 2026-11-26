###### Class ag.m (ag.m)
.class public final Lag/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:Loe/m;

.field public final b:Loe/m;


# direct methods
.method public constructor <init>(Loe/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/m;->a:Loe/m;

    iput-object p1, p0, Lag/m;->b:Loe/m;

    return-void
.end method


# virtual methods
.method public final a(Lpc/a;)Ljava/util/ArrayList;
    .registers 6

    iget-object v0, p0, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v1

    sget-object v2, Loe/b;->f:Loe/b;

    if-ne v1, v2, :cond_f

    invoke-virtual {v0}, Loe/m;->D()V

    const/4 p1, 0x0

    return-object p1

    :cond_f
    invoke-virtual {v0}, Loe/m;->r()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v0, :cond_25

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_25
    return-object v1
.end method

.method public final b()Ljava/util/ArrayList;
    .registers 5

    iget-object v0, p0, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v1

    sget-object v2, Loe/b;->f:Loe/b;

    if-ne v1, v2, :cond_f

    invoke-virtual {v0}, Loe/m;->D()V

    const/4 v0, 0x0

    return-object v0

    :cond_f
    invoke-virtual {v0}, Loe/m;->r()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v0, :cond_29

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_23

    const-string v3, ""

    :cond_23
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_29
    return-object v1
.end method

.method public final c()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->d()Loe/b;

    move-result-object v1

    if-nez v1, :cond_a

    const/4 v1, -0x1

    goto :goto_12

    :cond_a
    sget-object v2, Lag/m$a;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    :goto_12
    const/4 v2, 0x1

    if-eq v1, v2, :cond_37

    const/4 v2, 0x2

    if-eq v1, v2, :cond_23

    const/4 v2, 0x3

    if-eq v1, v2, :cond_23

    const/4 v2, 0x4

    if-eq v1, v2, :cond_23

    invoke-virtual {v0}, Loe/m;->G()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_23
    invoke-virtual {v0}, Loe/m;->s()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Loe/m;->p([B)V

    new-instance v0, Ljava/lang/String;

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_37
    invoke-virtual {v0}, Loe/m;->D()V

    const/4 v0, 0x0

    return-object v0
.end method

###### Class ag.m.a (ag.m$a)
.class public final synthetic Lag/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    invoke-static {}, Loe/b;->values()[Loe/b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x4

    :try_start_8
    sget-object v2, Loe/b;->b:Loe/b;

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_d} :catch_d

    :catch_d
    :try_start_d
    sget-object v2, Loe/b;->b:Loe/b;

    const/4 v2, 0x7

    const/4 v3, 0x2

    aput v3, v0, v2
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_13} :catch_13

    :catch_13
    :try_start_13
    sget-object v2, Loe/b;->b:Loe/b;

    const/16 v2, 0x8

    const/4 v3, 0x3

    aput v3, v0, v2
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1a
    sget-object v2, Loe/b;->b:Loe/b;

    const/16 v2, 0x9

    aput v1, v0, v2
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_20} :catch_20

    :catch_20
    sput-object v0, Lag/m$a;->a:[I

    return-void
.end method
