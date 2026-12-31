Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720747;
	b=FLC/wYyXizBCnpNTwYNBPGznUrMbUsYjXS26jnZDm5idFzPuRdmAqjOm4u85l00bQrN9
	 BC1jmfQJcrq8geNfKMK6lIYNiG91jWsa3QVQYsZOS5kv6JMLD0h59R/hQJfQriuWQvz1X
	 SOk7KEsRDWHFAZJZXPPVWSS2HD0PHUYl92rtRsqJyMI51AttqdzGnwjXzsKRHdcbcZvCq
	 Y14pHiFHHzu+K0BkwGCIskqXr9AFEQPgCXg5XBJs+WlSB4PvF7l30te7RiOKbXWX+zFNg
	 uiYKbnXwe1T0HA8jDTo0KolPGc6X6FmBL4JIzilL4wGbxbSpsm517wN8RZYZ7YE7nBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	b=GZxFYNpFd6+2uXViTP8fLkJtORfTIQSyDO3X68CwLpMghE5OnB+F/FGbtQBqfKHcXilR
	 NNFjRBjAxop/3nMLXMEy7pGXdyZYviH0VXB5huWL8GNOOgNvUkOg84cpTJF8DbYjXttJo
	 n0uHYD3nl02fqt9RUyVRs5eJ4bG4TqZmmPtc2ivrWxgjtVQvAIAjslzKdt72S2W2NqF5/
	 wCcbiaD24p4n029OpIvvRX3yiDhwoxBLHK1cyWvf9OfBTDUFsA20FVrj1/FvONUGJwDWx
	 HtNAeV9afPxKfD8wats3YeNbOI/qwbiKuXSTKp5tJ57fKQvNzDA2ulB9fsAfssCD+dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMLksp0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B6C606A31F;
	Thu, 31 Dec 2026 12:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMLksp0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D52BA1F000DE;
	Thu, 31 Dec 2026 12:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720746;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fMLksp0mVXpwoBc1lkx5XB8Ego9TuXaXckXGIVLeeJBY0/OkKoX2GNrqY17pqj/E1
	 92448nmyKduG3uiC8fJg52inAv0iJjTnVuwHAAGsP9facKQJmld9dts9VJfIHH25X0
	 +mNOf64KFEhbC8DHPR86vl8v7IsEFzd+6oSeN7w3De5CeZUudcFr1f77YWfv2cGc8L
	 YU1neMZPJzFrQHCB2eW47j70MmU1an7/M1y3WgVin+/r4I1g0yBv5kEzkfNqGcrVJA
	 MdVoT04xU8aaicm6HAw959gxwaRKJiTqzDs3xiwj51FwZPD3cV3kK9nnhWcphUnOt1
	 ZClKLFGX5oWIQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v3 07/26] tracing/fprobe: Fix tracepoint_user locking and duplicate registration checks
Date: Thu, 31 Dec 2026 21:39:00 +0900
Message-ID: <20261231121228.93954-8-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261231121228.93954-1-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

__register_tracepoint_fprobe() and __tprobe_event_module_cb() read
tuser->tpoint without holding tracepoint_user_mutex, racing with
__tracepoint_probe_module_cb() updates. In addition,
__tprobe_event_module_cb() did not check whether tf->fp was already
registered on MODULE_STATE_COMING (triggering WARN_ON_ONCE(-EEXIST)),
__tracepoint_probe_module_cb() did not skip already-bound entries, and
tracepoint_user_register_again() left tuser->tpoint set on error.

Guard tuser->tpoint reads with tracepoint_user_mutex, skip already-bound
entries and already-registered tprobes on COMING, and clear
tuser->tpoint when tracepoint_user_register_again() fails.

Fixes: 2867495dea86 ("tracing: tprobe-events: Register tracepoint when enable tprobe event")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_fprobe.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 0b8af2c22363..35915fdb2a5c 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -789,11 +789,10 @@ static int __register_tracepoint_fprobe(struct trace_fprobe *tf)
 		return -ENOMEM;
 
 	/* Register fprobe only if the tracepoint is loaded. */
-	if (tuser->tpoint) {
-		ip = tracepoint_user_ip(tuser);
-		if (WARN_ON_ONCE(!ip))
-			return -ENOENT;
-
+	mutex_lock(&tracepoint_user_mutex);
+	ip = tracepoint_user_ip(tuser);
+	mutex_unlock(&tracepoint_user_mutex);
+	if (ip) {
 		ret = register_fprobe_ips(&tf->fp, &ip, 1);
 		if (ret < 0)
 			return ret;
@@ -1070,8 +1069,13 @@ static bool tracepoint_user_within_module(struct tracepoint_user *tuser,
 static int tracepoint_user_register_again(struct tracepoint_user *tuser,
 					  struct tracepoint *tpoint)
 {
+	int ret;
+
 	tuser->tpoint = tpoint;
-	return tracepoint_user_register(tuser);
+	ret = tracepoint_user_register(tuser);
+	if (ret)
+		tuser->tpoint = NULL;
+	return ret;
 }
 
 static void tracepoint_user_unregister_clear(struct tracepoint_user *tuser)
@@ -1094,6 +1098,9 @@ static int __tracepoint_probe_module_cb(struct notifier_block *self,
 	mutex_lock(&tracepoint_user_mutex);
 	for_each_tracepoint_user(tuser) {
 		if (val == MODULE_STATE_COMING) {
+			/* Keep existing tracepoint if already registered. */
+			if (tuser->tpoint)
+				continue;
 			/* This is not a tracepoint in this module. Skip it. */
 			tpoint = find_tracepoint_in_module(tp_mod->mod, tuser->name);
 			if (!tpoint)
@@ -1127,15 +1134,20 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 
 	mutex_lock(&event_mutex);
 	for_each_trace_fprobe(tf, pos) {
+		unsigned long ip;
+
 		/* Skip fprobe and disabled tprobe events. */
 		if (!trace_fprobe_is_tracepoint(tf) || !tf->tuser)
 			continue;
 
+		mutex_lock(&tracepoint_user_mutex);
+		ip = tracepoint_user_ip(tf->tuser);
+		mutex_unlock(&tracepoint_user_mutex);
+
 		/* Before this notification, tracepoint notifier has already done. */
 		if (val == MODULE_STATE_COMING &&
-		    tracepoint_user_within_module(tf->tuser, mod)) {
-			unsigned long ip = tracepoint_user_ip(tf->tuser);
-
+		    !trace_fprobe_is_registered(tf) &&
+		    within_module(ip, mod)) {
 			WARN_ON_ONCE(register_fprobe_ips(&tf->fp, &ip, 1));
 		} else if (val == MODULE_STATE_GOING &&
 			   /*
@@ -1146,7 +1158,7 @@ static int __tprobe_event_module_cb(struct notifier_block *self,
 			    * must be adjusted anyway.
 			    */
 			    trace_fprobe_is_registered(tf) &&
-			    !tf->tuser->tpoint) {
+			    !ip) {
 			unregister_fprobe(&tf->fp);
 		}
 	}
-- 
2.53.0

