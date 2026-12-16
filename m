Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437250;
	b=5YuIvAsO20pMSgqZFlrgzvdh9X73tI1Pa2YY8Bu/a5ojqWcXjQRLvsCqOExksJAN3aFI
	 TPON4e+VwLfn9Ci7g/fBpeNn69U+N23E03wEzqATwI/jecJLuh9hrS6+HzGOPsUAWP+wo
	 o+syUGbsI0FfPXZntiNnewlE/PduNvq245uWcTw8JvPwwE0ixUE89a1sqdM5bfWKD/IC8
	 wef5dHLZdIynHtl4TPPAvTIhSWo1mmPT/l5ySXwvkXj1I55z1K1eyu7ffnGcYjB0WvN+r
	 gPJa3oUJndFzHaBol18T+Nv0WtmdIBG804p19oqshr1cZypJqiJakvHqe4EeltnDZsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yw1Nl4Bj0/1oFvybn2LKt9ZAmJHT0p7B+Pxp00vPgU4=;
	b=P86xYS5n81HPIHKDADS0Cwmts1eee+kuZ7DkucQdm1UCvLsFxQph/3u/ZNCWJtrmO9Kf
	 mv6GQPhdDW/N50oRe4v/tR3OnRq3xYfx9LTLSzX121nE51WQCnkp7IBAkMci0jb/2uXto
	 K8iTvK77khbxdkbTVTFdIEjV98+jmOSovUEKKoewidHL0KRwY9FjI5OetnpuKaz2IVqM/
	 Znf3UK01UzRvTcTpldHCVknzE90KfVKks1MdCyNN4mgEsXJqnhflQVQgHhFd7p5NrDnbY
	 NStD2uj94w0P/N+iePraIzChbypTfpzGVn+bnXPZigLCQTEcHtW8QUC5cfThYvhPwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig3e0dNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4360160A2635;
	Wed, 16 Dec 2026 16:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig3e0dNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73DC81F0156B;
	Wed, 16 Dec 2026 16:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437249;
	bh=Yw1Nl4Bj0/1oFvybn2LKt9ZAmJHT0p7B+Pxp00vPgU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ig3e0dNJ4/OA0umO+eoXrZmz/+3FxekNChOdTG814zAeeatt1vtNhtILn2gHIvjge
	 ExpNQB/UYFZi8CETS65tZAAXzXhXGVU+7Ga1Lduilkemo21y2s4dzRywH1K/4ZAdjO
	 z09ni/Hsa0xCbGiCbFLffDtWhiiSfHqDROIM73tk1cfkKWzj9vfFOoQkqPjJQ1Vm4F
	 Atypi141MmTZzZ74jTq5n538S3+scJrMnzPFbgzBTMporBifMgN9mJW7rnP4HhXNzO
	 9cIZt+itBTrf4sFs5nBGj3lXXWs+XaRAqI+PWtZYS7BSHbUspe05lIHQugmpzj+b/K
	 cP/7g9MX9BVlA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 5/6] tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enable() failure
Date: Thu, 17 Dec 2026 01:07:27 +0900
Message-ID: <20261216144524.46878-6-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261216144524.46878-1-mhiramat@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org>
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

Commit 92383cef6679 ("tracing: Undo the registration when enabling the
histogram trigger fails") made event_hist_trigger_parse() call
event_trigger_unregister() when hist_trigger_enable() fails, which in
turn calls trace_event_trigger_enable_disable(file, 0) to compensate for
the tm_ref and sm_ref leaks on registration failure.

Now that trace_event_trigger_enable_disable() rolls back file->tm_ref
and file->sm_ref itself on failure, calling event_trigger_unregister()
from event_hist_trigger_parse() double-decrements and underflows both
refcounts and can trigger an unmatched trace_buffered_event_disable().
In addition, hist_trigger_enable() currently masks the real registration
error with -1 (-EPERM).

Unlink the trigger and update the cond flag directly in
hist_trigger_enable() on failure, propagate the real error code, and
release filter buffering and trigger_data at out_unreg instead of calling
event_trigger_unregister().

Fixes: 92383cef6679 ("tracing: Undo the registration when enabling the histogram trigger fails")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v4:
 - Split trace_events_hist.c changes out of v3 [4/4] into a separate
   patch.
 - Keep `goto out_unreg;` in event_hist_trigger_parse() and place the
   cleanup there.
 - Refine the commit description.

 kernel/trace/trace_events_hist.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..3c018d4cdcfc 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6704,18 +6704,17 @@ static int hist_register_trigger(char *glob,
 static int hist_trigger_enable(struct event_trigger_data *data,
 			       struct trace_event_file *file)
 {
-	int ret = 0;
+	int ret;
 
 	list_add_tail_rcu(&data->list, &file->triggers);
 
 	update_cond_flag(file);
 
-	/*
-	 * On failure the caller undoes the registration, and
-	 * hist_unregister_trigger() can only find the trigger here.
-	 */
-	if (trace_event_trigger_enable_disable(file, 1) < 0)
-		ret--;
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&data->list);
+		update_cond_flag(file);
+	}
 
 	return ret;
 }
@@ -7004,8 +7003,11 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 
 	return ret;
  out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
+	hist_data = trigger_data->private_data;
+	if (hist_data->enable_timestamps)
+		tracing_set_filter_buffering(file->tr, false);
+	if (trigger_data->cmd_ops->free)
+		trigger_data->cmd_ops->free(trigger_data);
 	goto out;
  out_free:
 	remove_hist_vars(hist_data);
-- 
2.43.0

