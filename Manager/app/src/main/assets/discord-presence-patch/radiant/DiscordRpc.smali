.class final Lradiant/DiscordRpc;
.super Ljava/lang/Object;
.source "DiscordRpc.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lradiant/DiscordRpc$Callback;
    }
.end annotation


# static fields
.field private static final CALLBACK:Ljava/lang/String; = "com.discord.socialsdk.rpc.IDiscordRpcCallback"

.field private static final CONNECTION:Ljava/lang/String; = "com.discord.socialsdk.rpc.IDiscordRpcConnection"

.field private static final DISCORD:Ljava/lang/String; = "com.discord"

.field private static final INVALID_CLIENT_ID:I = 0xfa0

.field private static final RETRY_MS:J = 0xea60L

.field private static final SERVICE:Ljava/lang/String; = "com.discord.socialsdk.rpc.IDiscordRpcService"

.field private static final TAG:Ljava/lang/String; = "RLDiscord"

.field private static final VERSION:Ljava/lang/String; = "1"


# instance fields
.field private final applicationId:J

.field private bound:Z

.field private connection:Landroid/os/IBinder;

.field private final context:Landroid/content/Context;

.field private pending:Z

.field private ready:Z

.field private refused:Z

.field private retryAt:J

.field private session:I

.field private wanted:Lorg/json/JSONObject;

.field private final worker:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetready(Lradiant/DiscordRpc;)Z
    .registers 1

    iget-boolean p0, p0, Lradiant/DiscordRpc;->ready:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwanted(Lradiant/DiscordRpc;)Lorg/json/JSONObject;
    .registers 1

    iget-object p0, p0, Lradiant/DiscordRpc;->wanted:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetworker(Lradiant/DiscordRpc;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpending(Lradiant/DiscordRpc;Z)V
    .registers 2

    iput-boolean p1, p0, Lradiant/DiscordRpc;->pending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputretryAt(Lradiant/DiscordRpc;J)V
    .registers 3

    iput-wide p1, p0, Lradiant/DiscordRpc;->retryAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwanted(Lradiant/DiscordRpc;Lorg/json/JSONObject;)V
    .registers 2

    iput-object p1, p0, Lradiant/DiscordRpc;->wanted:Lorg/json/JSONObject;

    return-void
.end method

.method static bridge synthetic -$$Nest$mbind(Lradiant/DiscordRpc;)V
    .registers 1

    invoke-direct {p0}, Lradiant/DiscordRpc;->bind()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconnect(Lradiant/DiscordRpc;Landroid/os/IBinder;)V
    .registers 2

    invoke-direct {p0, p1}, Lradiant/DiscordRpc;->connect(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflush(Lradiant/DiscordRpc;)V
    .registers 1

    invoke-direct {p0}, Lradiant/DiscordRpc;->flush()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforget(Lradiant/DiscordRpc;)V
    .registers 1

    invoke-direct {p0}, Lradiant/DiscordRpc;->forget()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monClose(Lradiant/DiscordRpc;IILjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lradiant/DiscordRpc;->onClose(IILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monFrame(Lradiant/DiscordRpc;ILjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lradiant/DiscordRpc;->onFrame(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munbind(Lradiant/DiscordRpc;)V
    .registers 1

    invoke-direct {p0}, Lradiant/DiscordRpc;->unbind()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;J)V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lradiant/DiscordRpc;->context:Landroid/content/Context;

    .line 52
    iput-wide p2, p0, Lradiant/DiscordRpc;->applicationId:J

    .line 53
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "RL-Discord"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 55
    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    .line 56
    return-void
.end method

.method private bind()V
    .registers 6

    .line 95
    const-string v0, "RLDiscord"

    iget-boolean v1, p0, Lradiant/DiscordRpc;->bound:Z

    if-nez v1, :cond_49

    iget-boolean v1, p0, Lradiant/DiscordRpc;->refused:Z

    if-nez v1, :cond_49

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lradiant/DiscordRpc;->retryAt:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_15

    goto :goto_49

    .line 97
    :cond_15
    :try_start_15
    iget-object v1, p0, Lradiant/DiscordRpc;->context:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.discord.socialsdk.rpc.IDiscordRpcService"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.discord"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p0, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v1

    iput-boolean v1, p0, Lradiant/DiscordRpc;->bound:Z
    :try_end_2b
    .catchall {:try_start_15 .. :try_end_2b} :catchall_2c

    .line 100
    goto :goto_32

    .line 98
    :catchall_2c
    move-exception v1

    .line 99
    const-string v2, "bind failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    :goto_32
    iget-boolean v1, p0, Lradiant/DiscordRpc;->bound:Z

    if-nez v1, :cond_48

    .line 102
    const-string v1, "Discord is not available"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    iput-wide v0, p0, Lradiant/DiscordRpc;->retryAt:J

    .line 104
    invoke-direct {p0}, Lradiant/DiscordRpc;->release()V

    .line 106
    :cond_48
    return-void

    .line 95
    :cond_49
    :goto_49
    return-void
.end method

.method private static call(Landroid/os/IBinder;ILandroid/os/Parcel;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 189
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 191
    const/4 v1, 0x0

    :try_start_5
    invoke-interface {p0, p1, p2, v0, v1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 192
    invoke-virtual {v0}, Landroid/os/Parcel;->readException()V
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_10

    .line 194
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 195
    nop

    .line 196
    return-void

    .line 194
    :catchall_10
    move-exception p0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 195
    throw p0
.end method

.method private connect(Landroid/os/IBinder;)V
    .registers 7

    .line 140
    const-string v0, "RLDiscord"

    iget-boolean v1, p0, Lradiant/DiscordRpc;->bound:Z

    if-nez v1, :cond_7

    return-void

    .line 141
    :cond_7
    invoke-direct {p0}, Lradiant/DiscordRpc;->forget()V

    .line 142
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 143
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 145
    :try_start_12
    const-string v3, "com.discord.socialsdk.rpc.IDiscordRpcService"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 146
    iget-wide v3, p0, Lradiant/DiscordRpc;->applicationId:J

    invoke-virtual {v1, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    .line 147
    const-string v3, "1"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 148
    new-instance v3, Lradiant/DiscordRpc$Callback;

    iget v4, p0, Lradiant/DiscordRpc;->session:I

    invoke-direct {v3, p0, v4}, Lradiant/DiscordRpc$Callback;-><init>(Lradiant/DiscordRpc;I)V

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 149
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {p1, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 150
    invoke-virtual {v2}, Landroid/os/Parcel;->readException()V

    .line 151
    invoke-virtual {v2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;
    :try_end_39
    .catchall {:try_start_12 .. :try_end_39} :catchall_3a

    goto :goto_40

    .line 152
    :catchall_3a
    move-exception p1

    .line 153
    :try_start_3b
    const-string v3, "connect failed"

    invoke-static {v0, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_5e

    .line 155
    :goto_40
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 156
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 157
    nop

    .line 158
    iget-object p1, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;

    if-nez p1, :cond_5d

    .line 159
    const-string p1, "Discord refused the connection"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 160
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    iput-wide v0, p0, Lradiant/DiscordRpc;->retryAt:J

    .line 161
    invoke-direct {p0}, Lradiant/DiscordRpc;->unbind()V

    .line 163
    :cond_5d
    return-void

    .line 155
    :catchall_5e
    move-exception p1

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 156
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 157
    throw p1
.end method

.method private flush()V
    .registers 6

    .line 166
    iget-boolean v0, p0, Lradiant/DiscordRpc;->pending:Z

    if-eqz v0, :cond_74

    iget-object v0, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;

    if-nez v0, :cond_9

    goto :goto_74

    .line 167
    :cond_9
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 169
    :try_start_d
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "pid"

    .line 170
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "activity"

    .line 171
    iget-object v3, p0, Lradiant/DiscordRpc;->wanted:Lorg/json/JSONObject;

    if-nez v3, :cond_25

    sget-object v3, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_27

    :cond_25
    iget-object v3, p0, Lradiant/DiscordRpc;->wanted:Lorg/json/JSONObject;

    :goto_27
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 172
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "cmd"

    const-string v4, "SET_ACTIVITY"

    .line 173
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "nonce"

    .line 174
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "args"

    .line 175
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 176
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 177
    const-string v2, "com.discord.socialsdk.rpc.IDiscordRpcConnection"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 178
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 179
    iget-object v1, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;

    const/4 v2, 0x1

    invoke-static {v1, v2, v0}, Lradiant/DiscordRpc;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)V

    .line 180
    const/4 v1, 0x0

    iput-boolean v1, p0, Lradiant/DiscordRpc;->pending:Z
    :try_end_61
    .catchall {:try_start_d .. :try_end_61} :catchall_62

    goto :goto_6a

    .line 181
    :catchall_62
    move-exception v1

    .line 182
    :try_start_63
    const-string v2, "RLDiscord"

    const-string v3, "send failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_6a
    .catchall {:try_start_63 .. :try_end_6a} :catchall_6f

    .line 184
    :goto_6a
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 185
    nop

    .line 186
    return-void

    .line 184
    :catchall_6f
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 185
    throw v1

    .line 166
    :cond_74
    :goto_74
    return-void
.end method

.method private forget()V
    .registers 4

    .line 133
    iget v0, p0, Lradiant/DiscordRpc;->session:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lradiant/DiscordRpc;->session:I

    .line 134
    const/4 v0, 0x0

    iput-object v0, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;

    .line 135
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/DiscordRpc;->ready:Z

    .line 136
    iget-object v2, p0, Lradiant/DiscordRpc;->wanted:Lorg/json/JSONObject;

    if-eqz v2, :cond_11

    goto :goto_12

    :cond_11
    move v1, v0

    :goto_12
    iput-boolean v1, p0, Lradiant/DiscordRpc;->pending:Z

    .line 137
    return-void
.end method

.method private onClose(IILjava/lang/String;)V
    .registers 6

    .line 216
    iget v0, p0, Lradiant/DiscordRpc;->session:I

    if-eq p1, v0, :cond_5

    return-void

    .line 217
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "closed by Discord: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "RLDiscord"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    const/16 p1, 0xfa0

    if-ne p2, p1, :cond_2e

    const/4 p1, 0x1

    iput-boolean p1, p0, Lradiant/DiscordRpc;->refused:Z

    .line 219
    :cond_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/32 v0, 0xea60

    add-long/2addr p1, v0

    iput-wide p1, p0, Lradiant/DiscordRpc;->retryAt:J

    .line 220
    invoke-direct {p0}, Lradiant/DiscordRpc;->unbind()V

    .line 221
    return-void
.end method

.method private onFrame(ILjava/lang/String;)V
    .registers 5

    .line 199
    const-string v0, "RLDiscord"

    iget v1, p0, Lradiant/DiscordRpc;->session:I

    if-ne p1, v1, :cond_58

    if-nez p2, :cond_9

    goto :goto_58

    .line 201
    :cond_9
    :try_start_9
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 202
    const-string p2, "evt"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 203
    const-string v1, "READY"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 204
    const-string p1, "connected"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 p1, 0x1

    iput-boolean p1, p0, Lradiant/DiscordRpc;->ready:Z

    .line 206
    invoke-direct {p0}, Lradiant/DiscordRpc;->flush()V

    goto :goto_50

    .line 207
    :cond_28
    const-string v1, "ERROR"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_50

    .line 208
    const-string p2, "data"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Discord answered "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_50
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_50} :catch_51

    .line 212
    :cond_50
    :goto_50
    goto :goto_57

    .line 210
    :catch_51
    move-exception p1

    .line 211
    const-string p2, "unreadable frame"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 213
    :goto_57
    return-void

    .line 199
    :cond_58
    :goto_58
    return-void
.end method

.method private release()V
    .registers 2

    .line 127
    :try_start_0
    iget-object v0, p0, Lradiant/DiscordRpc;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 129
    goto :goto_7

    .line 128
    :catchall_6
    move-exception v0

    .line 130
    :goto_7
    return-void
.end method

.method private unbind()V
    .registers 4

    .line 109
    iget-object v0, p0, Lradiant/DiscordRpc;->connection:Landroid/os/IBinder;

    .line 110
    invoke-direct {p0}, Lradiant/DiscordRpc;->forget()V

    .line 111
    if-eqz v0, :cond_1a

    .line 112
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 114
    :try_start_b
    const-string v2, "com.discord.socialsdk.rpc.IDiscordRpcConnection"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 115
    const/4 v2, 0x2

    invoke-static {v0, v2, v1}, Lradiant/DiscordRpc;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)V
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_15

    goto :goto_16

    .line 116
    :catchall_15
    move-exception v0

    .line 118
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 119
    nop

    .line 121
    :cond_1a
    iget-boolean v0, p0, Lradiant/DiscordRpc;->bound:Z

    if-eqz v0, :cond_21

    invoke-direct {p0}, Lradiant/DiscordRpc;->release()V

    .line 122
    :cond_21
    const/4 v0, 0x0

    iput-boolean v0, p0, Lradiant/DiscordRpc;->bound:Z

    .line 123
    return-void
.end method


# virtual methods
.method disconnect()V
    .registers 3

    .line 72
    iget-object v0, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v1, Lradiant/DiscordRpc$2;

    invoke-direct {v1, p0}, Lradiant/DiscordRpc$2;-><init>(Lradiant/DiscordRpc;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    return-void
.end method

.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 3

    .line 247
    iget-object p1, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v0, Lradiant/DiscordRpc$6;

    invoke-direct {v0, p0}, Lradiant/DiscordRpc$6;-><init>(Lradiant/DiscordRpc;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 254
    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 3

    .line 258
    iget-object p1, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v0, Lradiant/DiscordRpc$7;

    invoke-direct {v0, p0}, Lradiant/DiscordRpc$7;-><init>(Lradiant/DiscordRpc;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 265
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4

    .line 225
    iget-object p1, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v0, Lradiant/DiscordRpc$4;

    invoke-direct {v0, p0, p2}, Lradiant/DiscordRpc$4;-><init>(Lradiant/DiscordRpc;Landroid/os/IBinder;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 231
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 3

    .line 236
    iget-object p1, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v0, Lradiant/DiscordRpc$5;

    invoke-direct {v0, p0}, Lradiant/DiscordRpc$5;-><init>(Lradiant/DiscordRpc;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 242
    return-void
.end method

.method show(Lorg/json/JSONObject;)V
    .registers 4

    .line 59
    iget-object v0, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v1, Lradiant/DiscordRpc$1;

    invoke-direct {v1, p0, p1}, Lradiant/DiscordRpc$1;-><init>(Lradiant/DiscordRpc;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 68
    return-void
.end method

.method stop()V
    .registers 3

    .line 85
    invoke-virtual {p0}, Lradiant/DiscordRpc;->disconnect()V

    .line 86
    iget-object v0, p0, Lradiant/DiscordRpc;->worker:Landroid/os/Handler;

    new-instance v1, Lradiant/DiscordRpc$3;

    invoke-direct {v1, p0}, Lradiant/DiscordRpc$3;-><init>(Lradiant/DiscordRpc;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 92
    return-void
.end method
