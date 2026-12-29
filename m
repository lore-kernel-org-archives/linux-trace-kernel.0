Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563358;
	b=QPoNFaLl7IbMoVq3+hofD5ZQ54AFCJPRrxLqzkCbNYz3isKGeoxlvBE5NdUEPEfyWRZW
	 D3GxEPvn280+02oXbuHD4CWK98bL5DWux8Wg9t+2S6h3/zayL0AQjS9KdCjwXY3quGcWD
	 dc9KWN/MvNh5VATXC404iDrfQT87a24HGCm99BfL8+cHfMCDHzfEAv2t3BZiIpuh+YusP
	 71DjCt1YQfGHgybVdS1E3bVR4uIxAzQUR9Ls/kMNqDkAeaQEbMdO4NyeD58eKvB1aEFDa
	 voG494kOHpgCCLPAB+l78OdiQXw5poQg4uN4n4qN7jWfS6ICh/++7I4WJkeab4fyx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	b=MZvUI3B6zdwefwWY8yrPdStbJzXSJ6IlPMHmL3DC4gYZrDTnR1PqA8DjJMmrPs96fwsE
	 Dku9eJimsdynzLMYj/iYo5Q8rECGDAQxtWsVK/Na5QVaLUTYul+2WjkJfOQneNi4Bh0Ab
	 fWBwUCYvU7xbn9y3qKJxwcU9slVs7gev18K9GMLdJgvA5OVSgf0s+G5zqVN1KLnartQsE
	 pl4CWTipUro+elqdTHmo7krSlnfZxTfDDMpWWvJxJWle3ZkJXAKUCtlCQIuv9bJWco05N
	 lMTbjPJi5xxbM1mQX7ivxRN0qz0LTgtuaNzXhd4gQepF4vKI1QPAd/mqoDvWUrqxGWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Mv+qwW7/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B46606A335;
	Tue, 29 Dec 2026 16:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mv+qwW7/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17001F000DE;
	Tue, 29 Dec 2026 16:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563358;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mv+qwW7/+aqfMxpOheI/+XMJci0BaW8ciCDtfXvpwGhmkKVtNO1ZBJRzkEYLYsFEK
	 R9Z/cuwQKXDlgFo3C9Ic0pJx8IIIq81VkikM/N7f1XDRuUwDSFno30+PJa9NWX5fL5
	 sLzgl7foGTJ+N3V9ELRcJ/AHk/ZcPq+rZgbCFOwpDD9X6jJuRGT7zhreu+KzgiK9MN
	 rZb7MTnnJMu2SoCukvi60QlXWUWj6Nk3GqiBPtUJcdsnIc15VouLMHVQqv9a4Io/HL
	 ewnfNEybviEW0q/B4FjolWAkNYQEokAcAC1qXjMhtxf4HWgCf9VC2FlbOcSyitWexN
	 4f7T6j18BXChw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH 07/26] tracing/fprobe: Fix tracepoint_user locking and duplicate registration checks
Date: Wed, 30 Dec 2026 01:55:53 +0900
Message-ID: <20261229155540.78182-8-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261229155540.78182-1-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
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

