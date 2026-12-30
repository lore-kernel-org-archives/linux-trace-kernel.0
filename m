Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644936;
	b=m1nCZFYnEAlwHogaZ0dQmwmRk9QwuWarwu69hKZlnCgQGeaBrpm8fO5F34Xs+Ic8EbvV
	 0FdkGwzhKaOTYuNUYxNaHIMczOMAFafx056ipdEvjNQQ44RxTvgSIREiv7AxI3+cDCVeq
	 IZW22ihavFhtdLW/RUGMj02kjXvt2HbKG0oBbGG6WDe4SVgG/1G3ade5huPvdHVkEpWt5
	 tWvVm1Kxb8Cmi7adAgXid/DxJjo/TjMr+mKJfn302BueO9kAjIjJBdNwwpr2A016gUFS0
	 dKyfmuyvi6KTjlhh/HyqixaRmjgxR2a6Z/BFsYQG/Vw3JyoexVW0GfvoJ1Gqg/QU1Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	b=i06RJjR2u0V4Kk3gv5yqAqs9Vmiqmyq1T9Qt7/paY9MqBIoWRPnn3xwTiDb2gcqbPTEQ
	 wSnnbdEMGCr0AMC1IESlT+FTUbEjHQs24F5FdemNebUnmiDVy8c0O9HMXLRugoVv9tWFr
	 ElY7dfnV0a3+0vj217SCnRNrY6i/QTXf7qy/C2c07acTO5SH3GzwlPAsducZOoJaTlZJz
	 5T5K2owt/KSn8lCEv0RTJSWyNr1q7+wPQbFM/b2M+7KmiDL3x9SdPYcnWycJKVbDM2P1i
	 8Yz0Q+A7VE28OwKQA1MWAGR4/kNW70WM+ZiRW2klAMTl69KfnxgX6muORLbaNdA0U2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1ZHEZKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F27A606A31F;
	Wed, 30 Dec 2026 15:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1ZHEZKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3320B1F000DA;
	Wed, 30 Dec 2026 15:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798644936;
	bh=LnKtKRQHJxCbaCxOqpM3PxeMt4f3vVFz7YU9LlY1x6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K1ZHEZKfc4BGI0+FgbpPUHlyruW+Rm0XHDyLd1GVS0e4MVDRX6oJvDEw6wf5gR9OU
	 +/NhUYUBpgc4KVyPDBR+R4frBq+rL/ATRjgGbPtTUjAVhQIlTLJhPmRUKkKkbqfkOJ
	 CpbFMe9NENc7lavpKhV1U18hBMyjCLN6I7mM9L9HFgOi70SAFqOJQJ7a9yEPHVsoJ7
	 7VFcAGJUFSsQt+W2SmWInGlK70WUEYuGunovruFkFXrFhH+TxVM49je6PNJqu9Yfdv
	 +Ja+uiklnuGD/C2I6ip96LQN6elbYenYEHjtXL4ivLq/yiX/k+OcHImORj+MpwkRHu
	 YAu3MGFM7d6ZA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jiri Olsa <jolsa@kernel.org>, Song Liu <song@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Yifan Zhang <yfzhang23@stu.pku.edu.cn>, Kees Cook <kees@kernel.org>, Menglong Dong <menglong8.dong@gmail.com>, linux-kernel@vger.kernel.org, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH v2 07/26] tracing/fprobe: Fix tracepoint_user locking and duplicate registration checks
Date: Thu, 31 Dec 2026 00:35:31 +0900
Message-ID: <20261230150245.82233-8-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261230150245.82233-1-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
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

