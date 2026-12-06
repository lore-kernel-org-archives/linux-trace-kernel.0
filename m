Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559755;
	b=ZglW6Vw2ThZdWK5tOipTJCSEZrBRn7LQ+AgOvZA2LrEIizbLIiTZ+sXiLhAbfylWlX8b
	 7FxVIPRl67OPmi/QLzTFyr2vQ4PTYCPGsZOqbmSqr0WUqc4WSFIbrAkULSvzl4gWZZG1R
	 4Y6PsSONBZlyFEfLcgCJl/vVGykKfJcMSMBAgO8Xn7bYS698i6u7oMjhYagoUFJpDFKDv
	 +/VuseJktdqEIaQ0A2INU2IPEN9Vfwsk8Ai0cGFgjdIZLbnrmOeQ6orspWKLX/rlAGywF
	 d6HrqO/rLQgFcm7qrB2MTIv0EcAlByM6UjvM425Kh32fLT5BwG2KEOHy0etQ7O95CSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+B55MVL3+5iVhW+2PXTWa595oK7+7viKlvzMqMVRMzw=;
	b=lCw9EDBh8ubHOPSlMyJNz3hrBLqJscISjo2HaSyOvBEFxBQaufT8THyIixcHZrxzCFPF
	 vGZhgTeNruHOC4GqnJOQyxIzxCr4rUKKeOTp/VLTw8NX6AJkvcMySQ85WAiSM3oLBOvx0
	 +c3UD1rBFITaDrV6XOufKspkuX7CNaLkubMhcKTgBXsAfxK0SRVG0P2hfQjs5FR6XUHzS
	 DJbKBHI841XbQjaG69tXIhsqHDLNoXuOCIzYN/fqrz0sKh3F0qDlsOit1NSKMgK4f9QoP
	 CWT9Pb549Z8dantFV/DXE3Q+zSaM14E9tjWn/pEedtsKQXItWEz05N28DwkTx/VDdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/35UKvI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25199606A322;
	Sun,  6 Dec 2026 12:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/35UKvI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752FB1F0092B;
	Sun,  6 Dec 2026 12:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559755;
	bh=+B55MVL3+5iVhW+2PXTWa595oK7+7viKlvzMqMVRMzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P/35UKvI71EWy4FnqQEexljEBt9s5GwhWzsnDiYW9Ag2keBHsOpfr1Vov/BWw3Qyd
	 dNbwsgYIpIqOwq3ejLBFB5XNgNh4bHQFz267jk1QIOEVuprhXRSM9zSR25VAf3Bu63
	 8276z4hjB2j40x/Emnm5XdvOnVLXWyuiFuhECkN4NHfFQnpjmCx0LNsvKD6mnmcryG
	 Wh2pIB9vrK7gO0Ita7idHV8LVcDd7bb8w10BrctMvZy4HTV9wg157YUqblHaQAC9NM
	 bu4WiY8h8V4xVHRvTWlTK6LK5GWhMUMZGAHRvaO80uCY5+Sh0t4+27bZWMLJqTbDp1
	 57NAt/Sck/YIA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <tom.zanussi@linux.intel.com>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Sun, 06 Dec 2026 21:22:32 +0900
Message-ID: <20261206115150.61594-4-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206115150.61594-1-mhiramat@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org>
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

In __ftrace_event_enable_disable(), when enabling an event in soft mode
(soft_disable == 1), file->sm_ref is incremented,
trace_buffered_event_enable() is called, and
EVENT_FILE_FL_SOFT_DISABLED_BIT is set before calling
call->class->reg(call, TRACE_REG_REGISTER, file). If reg() fails, those
soft-mode updates are never rolled back.

Similarly, trace_event_trigger_enable_disable() increments file->tm_ref
and sets EVENT_FILE_FL_TRIGGER_MODE_BIT before calling
trace_event_enable_disable(file, 1, 1), leaving them leaked on error.

This leak allows a subsequent trigger registration on the same file to
bypass TRACE_REG_REGISTER via the refcount fast path (> 1). Moreover, if
the event is later enabled and the trace instance is removed,
event_trace_del_tracer() sees a stale sm_ref > 0, skips
TRACE_REG_UNREGISTER, and frees trace_event_file while it is still
linked to the event, causing a use-after-free.

Note that commit 92383cef6679 ("tracing: Undo the registration when
enabling the histogram trigger fails") relied on hist_unregister_trigger()
calling trace_event_trigger_enable_disable(file, 0) to pair the leaked
refs on failure, so the hist error path must be updated atomically in
this patch to avoid underflowing tm_ref and sm_ref.

Reproducer (using trace-events-sample module to fail register_fprobe()):

  cd /sys/kernel/tracing
  modprobe trace-events-sample
  echo 'f:fprobes/testfp sample_timer_cb' >> dynamic_events
  rmmod trace-events-sample
  mkdir instances/B
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger
  cat instances/B/events/fprobes/testfp/enable
  echo 'traceon' > instances/B/events/fprobes/testfp/trigger

  # UAF / leaked-file reproducer (skip the second trigger write above):
  modprobe trace-events-sample
  echo 1 > instances/B/events/fprobes/testfp/enable
  rmdir instances/B
  sleep 2
  echo > dynamic_events

Before:
  1) After the first failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0*
  2) The second `echo 'traceon' > .../trigger` bypasses TRACE_REG_REGISTER
     via tm_ref > 1 and succeeds (exit status 0).
  3) In the UAF sequence, `rmdir instances/B` skips TRACE_REG_UNREGISTER
     due to stale sm_ref == 1 and frees trace_event_file while it is still
     linked to testfp, causing a use-after-free when sample_timer_cb fires
     and leaving `echo > dynamic_events` failing with -EBUSY.

Expected:
  1) After the first failed trigger write (-ENOENT),
     `cat instances/B/events/fprobes/testfp/enable` prints:
       0
  2) The second `echo 'traceon' > .../trigger` also fails with -ENOENT.
  3) `rmdir instances/B` cleanly unregisters testfp before freeing
     trace_event_file, and `echo > dynamic_events` succeeds with no
     warnings or use-after-free.

Roll back the soft-mode and trigger-mode state on registration failure,
and update hist_trigger_enable() / event_hist_trigger_parse() to clean up
the trigger directly without double-decrementing tm_ref.

Fixes: 1cf4c0732db3 ("tracing: Modify soft-mode only if there's no other referrer")
Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_events.c         |  6 ++++++
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 3 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index f33fd00d2604..dbe10b26d5bc 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -922,6 +922,12 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 						  &file->flags);
 					tracing_stop_tgid_record();
 				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					trace_buffered_event_disable();
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff19e5..6fdcfd804a65 100644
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
@@ -6992,8 +6991,15 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		goto out_free;
 
 	ret = hist_trigger_enable(trigger_data, file);
-	if (ret)
-		goto out_unreg;
+	if (ret) {
+		struct hist_trigger_data *td = trigger_data->private_data;
+
+		if (td->enable_timestamps)
+			tracing_set_filter_buffering(file->tr, false);
+		if (trigger_data->cmd_ops->free)
+			trigger_data->cmd_ops->free(trigger_data);
+		goto out;
+	}
 
 	se = find_synth_event_call(file->event_call);
 	if (se)
@@ -7003,10 +7009,6 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		hist_err_clear();
 
 	return ret;
- out_unreg:
-	event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-	/* The unregister frees trigger_data, skip out_free */
-	goto out;
  out_free:
 	remove_hist_vars(hist_data);
 
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 96203ba72ab9..34943c648fa8 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -610,6 +610,10 @@ int trace_event_trigger_enable_disable(struct trace_event_file *file,
 			return ret;
 		set_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
 		ret = trace_event_enable_disable(file, 1, 1);
+		if (ret < 0) {
+			clear_bit(EVENT_FILE_FL_TRIGGER_MODE_BIT, &file->flags);
+			atomic_dec(&file->tm_ref);
+		}
 	} else {
 		if (atomic_dec_return(&file->tm_ref) > 0)
 			return ret;
-- 
2.43.0

