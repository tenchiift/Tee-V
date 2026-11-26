###### Class fh.a (fh.a)
.class public abstract enum Lfh/a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lfh/a;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Lfh/a$c;

.field public static final c:Lcc/n;

.field public static final enum d:Lfh/a$e;

.field public static final enum e:Lfh/a$f;

.field public static final enum f:Lfh/a$h;

.field public static final enum g:Lfh/a$g;

.field public static final enum h:Lfh/a$i;

.field public static final enum i:Lfh/a$j;

.field public static final enum j:Lfh/a$a;

.field public static final enum k:Lfh/a$k;

.field public static final synthetic l:[Lfh/a;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 22

    new-instance v0, Lfh/a$e;

    const-string v1, "default"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "Default"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v0, Lfh/a;->d:Lfh/a$e;

    new-instance v1, Lfh/a$f;

    const-string v2, "flussonic"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v4, "Flussonic"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v1, Lfh/a;->e:Lfh/a$f;

    new-instance v2, Lfh/a$h;

    const-string v4, "flussonic-hls"

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v6, "FlussonicHls"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v2, Lfh/a;->f:Lfh/a$h;

    new-instance v4, Lfh/a$g;

    const-string v6, "flussonic-dash"

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const-string v8, "FlussonicDash"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v6}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v4, Lfh/a;->g:Lfh/a$g;

    new-instance v6, Lfh/a$i;

    const-string v8, "flussonic-ts"

    const-string v10, "fs"

    filled-new-array {v8, v10}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    const-string v10, "FlussonicTs"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v8}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v6, Lfh/a;->h:Lfh/a$i;

    new-instance v8, Lfh/a$j;

    const-string v10, "shift"

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    const-string v12, "Shift"

    const/4 v13, 0x5

    invoke-direct {v8, v12, v13, v10}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v8, Lfh/a;->i:Lfh/a$j;

    new-instance v10, Lfh/a$b;

    const-string v12, "archive"

    invoke-static {v12}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    const-string v14, "Archive"

    const/4 v15, 0x6

    invoke-direct {v10, v14, v15, v12}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    new-instance v12, Lfh/a$l;

    const-string v14, "xc"

    invoke-static {v14}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    const/16 v16, 0x0

    const-string v3, "XC"

    const/16 v17, 0x2

    const/4 v7, 0x7

    invoke-direct {v12, v3, v7, v14}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    new-instance v3, Lfh/a$a;

    const-string v14, "append"

    invoke-static {v14}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    const/16 v18, 0x7

    const-string v7, "Append"

    const/16 v19, 0x3

    const/16 v9, 0x8

    invoke-direct {v3, v7, v9, v14}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v3, Lfh/a;->j:Lfh/a$a;

    new-instance v7, Lfh/a$k;

    const-string v14, "timeshift"

    invoke-static {v14}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    const/16 v20, 0x8

    const-string v9, "Timeshift"

    const/16 v21, 0x4

    const/16 v11, 0x9

    invoke-direct {v7, v9, v11, v14}, Lfh/a;-><init>(Ljava/lang/String;ILjava/util/List;)V

    sput-object v7, Lfh/a;->k:Lfh/a$k;

    const/16 v9, 0xa

    new-array v9, v9, [Lfh/a;

    aput-object v0, v9, v16

    aput-object v1, v9, v5

    aput-object v2, v9, v17

    aput-object v4, v9, v19

    aput-object v6, v9, v21

    aput-object v8, v9, v13

    aput-object v10, v9, v15

    aput-object v12, v9, v18

    aput-object v3, v9, v20

    aput-object v7, v9, v11

    sput-object v9, Lfh/a;->l:[Lfh/a;

    new-instance v0, Lfh/a$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lfh/a;->b:Lfh/a$c;

    new-instance v0, Lah/w;

    invoke-direct {v0, v5}, Lah/w;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lfh/a;->c:Lcc/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lfh/a;->a:Ljava/util/List;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfh/a;
    .registers 2

    const-class v0, Lfh/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lfh/a;

    return-object p0
.end method

.method public static values()[Lfh/a;
    .registers 1

    sget-object v0, Lfh/a;->l:[Lfh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfh/a;

    return-object v0
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
.end method

###### Class fh.a.C0228a (fh.a$a)
.class public final Lfh/a$a;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 3

    iget-object p2, p2, Lfh/a$d;->a:Ljava/lang/String;

    invoke-static {p1, p2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.b (fh.a$b)
.class public final Lfh/a$b;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 4

    const/4 p2, 0x0

    const/4 v0, 0x6

    invoke-static {v0, p1, p2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    sget-object p2, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "archive"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lfh/i0;->h:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "archive_end"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.c (fh.a$c)
.class public final Lfh/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Lfh/a;
    .registers 6

    if-nez p0, :cond_3

    goto :goto_1d

    :cond_3
    sget-object v0, Lfh/a;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfh/a;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1d

    aget-object v3, v0, v2

    iget-object v4, v3, Lfh/a;->a:Ljava/util/List;

    invoke-interface {v4, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1a

    return-object v3

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1d
    :goto_1d
    const/4 p0, 0x0

    return-object p0
.end method

###### Class fh.a.d (fh.a$d)
.class public final Lfh/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Log/a0$a;

.field public final c:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Log/a0$a;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfh/a$d;->a:Ljava/lang/String;

    iput-object p2, p0, Lfh/a$d;->b:Log/a0$a;

    iput p3, p0, Lfh/a$d;->c:I

    return-void
.end method

###### Class fh.a.e (fh.a$e)
.class public final Lfh/a$e;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 3

    return-object p1
.end method

###### Class fh.a.f (fh.a$f)
.class public final Lfh/a$f;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 6

    const/16 v0, 0x2f

    invoke-static {v0, p1, p1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3f

    invoke-static {v0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_13

    goto :goto_1b

    :cond_13
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_1b
    const-string v1, ".mpd"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2b

    sget-object v0, Lfh/a;->g:Lfh/a$g;

    invoke-virtual {v0, p1, p2}, Lfh/a$g;->a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2b
    const-string v1, ".ts"

    invoke-static {v0, v1, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3a

    sget-object v0, Lfh/a;->h:Lfh/a$i;

    invoke-virtual {v0, p1, p2}, Lfh/a$i;->a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3a
    sget-object v0, Lfh/a;->f:Lfh/a$h;

    invoke-virtual {v0, p1, p2}, Lfh/a$h;->a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.g (fh.a$g)
.class public final Lfh/a$g;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 6

    const/4 p2, 0x6

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v1, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    iget-object p1, p1, Lag/c0;->b:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1a

    const/16 p2, 0x2f

    invoke-static {p2, p1, p1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1a
    sget-object p1, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p1}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lfh/i0;->j:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "archive-"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mpd"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/Uri$Builder;->encodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.h (fh.a$h)
.class public final Lfh/a$h;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 9

    const-string p2, "/index.m3u8"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    const-string v2, "-"

    const-string v3, ".m3u8"

    if-eqz v1, :cond_24

    sget-object v1, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {v1}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lfh/i0;->j:Lfh/i0;

    invoke-virtual {v4}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object v4

    const-string v5, "/archive-"

    invoke-static {v5, v1, v2, v4, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2, v1, v0}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_24
    const-string p2, "/video.m3u8"

    invoke-static {p1, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_43

    sget-object v1, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {v1}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lfh/i0;->j:Lfh/i0;

    invoke-virtual {v4}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object v4

    const-string v5, "/video-"

    invoke-static {v5, v1, v2, v4, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, p2, v1, v0}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_43
    const/4 p2, 0x6

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v1, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    iget-object p1, p1, Lag/c0;->b:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5d

    const/16 p2, 0x2f

    invoke-static {p2, p1, p1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_5d
    sget-object p1, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p1}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/timeshift_abs-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/Uri$Builder;->encodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.i (fh.a$i)
.class public final Lfh/a$i;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "i"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 5

    const/4 p2, 0x6

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v1, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-static {p2, p1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    iget-object p1, p1, Lag/c0;->b:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1a

    const/16 p2, 0x2f

    invoke-static {p2, p1, p1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_1a
    sget-object p1, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p1}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/timeshift_abs-"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".ts"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/net/Uri$Builder;->encodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.j (fh.a$j)
.class public final Lfh/a$j;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "j"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 4

    const/4 p2, 0x0

    const/4 v0, 0x6

    invoke-static {v0, p1, p2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    sget-object p2, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "utc"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lfh/i0;->i:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "lutc"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.k (fh.a$k)
.class public final Lfh/a$k;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "k"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 4

    const/4 p2, 0x0

    const/4 v0, 0x6

    invoke-static {v0, p1, p2}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    sget-object p2, Lfh/i0;->g:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "timeshift"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lfh/i0;->i:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "timenow"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class fh.a.l (fh.a$l)
.class public final Lfh/a$l;
.super Lfh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "l"
.end annotation


# virtual methods
.method public final a(Ljava/lang/String;Lfh/a$d;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v2

    iget-object v2, v2, Lag/c0;->b:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_10

    const-string v2, ""

    :cond_10
    const/16 v3, 0x2f

    invoke-static {v3, v2, v2}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2e

    invoke-static {v3, v2, v2}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "://"

    invoke-static {p1, v3}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v5, "/"

    invoke-static {p1, v5}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, v3, p1, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    const-string v0, "streaming"

    invoke-static {p1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v0, "timeshift.php"

    invoke-static {p1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, p2, Lfh/a$d;->b:Log/a0$a;

    iget-object v3, v0, Log/a0$a;->f:Ljava/lang/String;

    const-string v4, "username"

    invoke-virtual {p1, v3, v4}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "password"

    iget-object v4, v0, Log/a0$a;->g:Ljava/lang/String;

    invoke-virtual {p1, v4, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "stream"

    invoke-virtual {p1, v2, v3}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget p2, p2, Lfh/a$d;->c:I

    int-to-long v2, p2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    iget-object p2, v0, Log/a0$a;->j:Log/m;

    if-eqz p2, :cond_5f

    goto :goto_60

    :cond_5f
    move-object p2, v1

    :goto_60
    instance-of v0, p2, Lvg/e1;

    if-eqz v0, :cond_67

    check-cast p2, Lvg/e1;

    goto :goto_68

    :cond_67
    move-object p2, v1

    :goto_68
    if-eqz p2, :cond_6c

    iget-object v1, p2, Lvg/e1;->g:Ljava/lang/String;

    :cond_6c
    invoke-static {v2, v3, v1}, Lvh/j1;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "start"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p2, Lfh/i0;->k:Lfh/i0;

    invoke-virtual {p2}, Lfh/i0;->k()Ljava/lang/String;

    move-result-object p2

    const-string v0, "duration"

    invoke-virtual {p1, p2, v0}, Lag/c0;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
