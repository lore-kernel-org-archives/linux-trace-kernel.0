Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796790756;
	b=NSry1cxQrJEvznRZGZuojRZ/MS0FikEnOsAdaW/FOjwF1V5FSPBnyF0eCWee0M1KL3QE
	 y/Wv2SPgKkGgsj32FZzqB2/LvOLR6rh5kdTMA7f3GTXnEIgpscOJPRj1Od+OhrULXKqtn
	 QrBxxLSDvdtkRjn8xGG0Yze0pjnNuLdc90FgXlzDvvQbIXXjXBYBQaXYRfjqed5O2VjzY
	 PoFlpA90+vGT3tFONuPEM9MJ8WKRrAE0rSm2T3nNRSWbQ+2E3CM9XCh0lBHFxQ2hJl835
	 3t15UWBg1bBq77JlLBRwOtJ/dZc4Jdn+ln+Loit1iHSq2gCdxjB+c7eCHG+i5OQLWqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790756;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mo/8hPc86UyK/vAKTvpb0RpCMpybomXEytSv7/1OI1M=;
	b=Dd0SZ8QR4vJolW6JMRF2ZDIR7hPQA0Z+lFwyghrvPc0zTHuJAR06lNJkIWd6B15WuyHW
	 n6vXI8NhqnFLTkiOixr5+5kqGLGN1BQPouNnXNB0WukQuIPo/f/GWWlDqMNDxDlQ61fss
	 1d7C+E35JRvBJhmRWys1hUVuZLFihw+KN9ZtPXyqp7mHGuPZsVMo8oTE8OLTJi2iruVSO
	 lSihcm7PvE+bgJVtwKetI8xCUo6rFpxLKwx5ItZf9n83eOtSUuK5mypNEbKFYj3nooBRg
	 gIqLgZgVRBWDiVL2yH4IrTAr3777wD9takxJwO1xpTk33K9DohPaICK83BtrTb5d1YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKiMp70B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F85606A31D;
	Wed,  9 Dec 2026 04:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKiMp70B
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796790755;
	b=jbkTNXQwkmv4inFmA+Ewgz9zuPWW56QLW5UmUa/+usbij8g0lk1DpIds2Bq6AUk6WwNP
	 RiUCSUZDpKyGDays4ASnlIwNExjb98kC7Pdc6QnZj8DealijWGMoU2jkVL4zGjUjuKwFm
	 hgPFq3OB/r9s4NJBYlLlfToOG3HALALvR1w5lt9vG6jbQBIh0QUNH0jIpr9lLy4TFN6Ia
	 ZTKhS5zBRe3WxO4H7sYW1h32vvr2C/eEGLaLu6Gn8aUvJmPBGHRFYPq/xs8NmjyvTxByK
	 Y6Ql9dDzQVI+qwVuaDkbl5iPKXxwXIuvM5Lb/UwOwhWg2Dy+y4xi70O3/GCDTsjMUHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796790755;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mo/8hPc86UyK/vAKTvpb0RpCMpybomXEytSv7/1OI1M=;
	b=Rm1Di18tYa5mLYXQ0w8JacGm/Jsz8a/XWJ2RHWo85shOEZsgiBZVLgjOKIrKXvf07c72
	 ved8qfSmC+pW/Xu0yntLxYmO2pkjSh9qzR61U7818YSMgMy2wJcHt0yq7cgwLBF4mZrqg
	 Y12tD1zJRRjqCjsY6revZ3hHZJbp+e40ejrT6LuBrwlzeyyeJ2VPEhy1CQc7FDYEosXbk
	 lzFAMPPAbNCXWulWs/gxAEQq2LXpIICKtDToMd0B/zobW4ryzP/fBNy32ewWK0eVDejIg
	 6qwXoJePKBLfyu70rs8fFFhVSoAczjVScAan3qKb7ggwqI0n8baOtLoh7AMFouSszxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA9FF1F0092B;
	Wed,  9 Dec 2026 04:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796790755;
	bh=Mo/8hPc86UyK/vAKTvpb0RpCMpybomXEytSv7/1OI1M=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=fKiMp70BhPlc9CxC8mByP79vUdh8RPao01w49ytYJU1LMjqxZZn+mVfnL0BhKEeI4
	 cqetVJsEcoGxQ9FnwmenjJKkQ5rhGMzLjaXKj/CoCYY/GCCOfDSBelxsTKokLtt24m
	 jDG8QzwAzEaT/Q2O2ZNIcTd/Zw5tXdVvd/1eaJOVJGJm0o0yL528FXqYj0opPQYTV1
	 LLpZ1+/AGonoPUMSGQukO8XCiqe2V1xbTnF1GbvEgej4XaCrM/069HmFV62oEAHId3
	 /EmL4b6MZyBHR5b3DX6X50BfrdeL+ukYrJTt8hzcMnzWZ6473/0QkKrxmeR7/NXOaY
	 EhGOdjQiu3TAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 449DC516F8;
	Wed,  9 Dec 2026 04:32:34 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH] tracing: sync and disable fsnotify_work before removing
 trace instance
Date: Wed, 09 Dec 2026 12:32:33 +0800
Message-ID: <20261209043233.384-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796790753; l=4743;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=LwWaZ6n40kaI71mgoQyXjhBGdO2zkqq8xshkc+8Wuu0=;
 b=v1lzhnXuwXZksU0pTCJG9mRvC7d7opGqK+zwB1p2gCrQx1MTbb+5+Ef/O0QufCiaNg+7TwK7/
 qJjPYqTTDFTBgdjX/bLINzjyVY2zYDVfMA5a7yfoPkNpnHzSAGBf1r6
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

Dynamic tracefs instances create a "tracing_max_latency" file via
trace_create_maxlat_file(), which initializes tr->fsnotify_irqwork and
tr->fsnotify_work. Whenever a snapshot or max latency update triggers
latency_fsnotify(tr), it queues tr->fsnotify_irqwork, whose handler
queues tr->fsnotify_work onto fsnotify_wq to call
fsnotify_inode(tr->d_max_latency->d_inode, FS_MODIFY).

However, __remove_instance() never synchronizes tr->fsnotify_irqwork or
cancels tr->fsnotify_work before calling tracefs_remove(tr->dir) and
kfree(tr). When an instance is removed shortly after a snapshot or
latency update (for example, mkdir + echo 1 > snapshot + rmdir),
kfree(tr) frees an active work_struct and latency_fsnotify_workfn()
subsequently runs on the freed trace_array / removed dentry:

  [    3.687019] ODEBUG: free active (active state 0) object: 00000000d52f4277 object type: work_struct hint: latency_fsnotify_workfn+0x0/0x170
  [    3.994370]  kfree+0x2e0/0x530
  [    4.000631]  __remove_instance+0x6d4/0x960
  [    4.007053]  instance_rmdir+0x94/0xd0
  [    4.014144]  tracefs_syscall_rmdir+0xe4/0x1a0
  ...
  [    4.983120] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
  [    5.055845] Workqueue: tr_max_lat_wq latency_fsnotify_workfn
  [    5.065508] RIP: 0010:latency_fsnotify_workfn+0x66/0x170

Add trace_destroy_maxlat_file() to wait for tr->fsnotify_irqwork via
irq_work_sync() and disable/wait for tr->fsnotify_work via
disable_work_sync() before clearing tr->d_max_latency. Call it after
stopping tracers and event triggers and before tracefs_remove(tr->dir)
in __remove_instance() and in the trace_array_create_dir() error path.
Also guard latency_fsnotify() against a NULL tr->d_max_latency in case
trace_create_file() fails or an early trace_array has not created its
tracefs files yet.

Fixes: 91edde2e6ae1 ("ftrace: Implement fs notification for tracing_max_latency")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 kernel/trace/trace.c          |  2 ++
 kernel/trace/trace.h          |  2 ++
 kernel/trace/trace_snapshot.c | 13 ++++++++++++-
 3 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 65b9d67647e5..072e46bfb003 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8693,6 +8693,7 @@ static int trace_array_create_dir(struct trace_array *tr)
 	ret = __update_tracer(tr);
 	if (ret) {
 		event_trace_del_tracer(tr);
+		trace_destroy_maxlat_file(tr);
 		tracefs_remove(tr->dir);
 		return ret;
 	}
@@ -8929,6 +8930,7 @@ static int __remove_instance(struct trace_array *tr)
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+	trace_destroy_maxlat_file(tr);
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 1fec567e789e..33f7daa64fc8 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -891,6 +891,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 void trace_create_maxlat_file(struct trace_array *tr,
 			      struct dentry *d_tracer);
+void trace_destroy_maxlat_file(struct trace_array *tr);
 #else
 static inline bool tracer_uses_snapshot(struct tracer *tracer)
 {
@@ -898,6 +899,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 static inline void trace_create_maxlat_file(struct trace_array *tr,
 					    struct dentry *d_tracer) { }
+static inline void trace_destroy_maxlat_file(struct trace_array *tr) { }
 #endif
 
 void trace_last_func_repeats(struct trace_array *tr,
diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 72b8e6803144..1d1edebf6f3f 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -382,7 +382,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -408,6 +408,17 @@ void trace_create_maxlat_file(struct trace_array *tr,
 					      &tracing_max_lat_fops);
 }
 
+void trace_destroy_maxlat_file(struct trace_array *tr)
+{
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		irq_work_sync(&tr->fsnotify_irqwork);
+		disable_work_sync(&tr->fsnotify_work);
+	}
+#endif
+	tr->d_max_latency = NULL;
+}
+
 /*
  * Copy the new maximum trace into the separate maximum-trace
  * structure. (this way the maximum trace is permanently saved,
-- 
2.43.0



