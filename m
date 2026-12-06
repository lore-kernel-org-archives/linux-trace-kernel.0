Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596203;
	b=IaJcULKQZDnA3IW5PsX5KY73wXMjxSy+c8Pt3FqBE51wImji16JR7T/CDgl/GnIXH+dr
	 b2VKdPGnuDKBh0C+NDjN27fUStQrmeYDNZBe3jMR0xk5LfrwvVICRUI6pC7VpTEUSpZHw
	 vgWa7IJYUpQMEIBMcRIOeUTpXsFa1WUXH3FJt1iC7epJ9KHLkdRTrosyQM2vVe01Bdjiw
	 zokGRBDtoMzZ7OXlqzuAsUZw/t1wZa9jOfr4NLxZGmLqbcMdZ7oBRJorxljnBvNVS9FRc
	 boEecPhWeF7eY/3uEepge7fmmqraXe58EonKQX5O9bdegVQfcRjjtWVeYotv01tOgTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JWZpHp6GvjgU4D5EyeM68/hHXp+KVyLfFImA2UHqxno=;
	b=aaPx0OwighhzoK8lpWUsg2ui0TpM6Ng7vR+6nrPjsjHTkVe2Iv2YTV85Cr1QxKh/QPF0
	 PeOXo8A5c9BqiWGgeuVcXCkQsMFw/RODS4s0ZkTPdYXedVsv2DkTI/072BRJILEJCM69H
	 y1KdY4nV5PYWsQ9J8TfKdaOeBiiYdtZzFzZP3GaqiLNltMVh9yRmC9ZNDZKhnOqOzI+KB
	 amiu4YwlhKuYqoE5Y8W5o8SXPYoRSaP+T3Vq7tOuzFzNQnk01dIjWfa5mWrFyejWch0Nb
	 kymdKjuQ+CEqUBM/MO2Y9mS3FfQ/JFH0qNazpIRviRpmaDM9AP8FJ7TUrKrdvtESBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyBpSAlE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30907606A324;
	Sun,  6 Dec 2026 22:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyBpSAlE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890101F0092B;
	Sun,  6 Dec 2026 22:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596203;
	bh=JWZpHp6GvjgU4D5EyeM68/hHXp+KVyLfFImA2UHqxno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oyBpSAlEcKXnBrNHVjfcK/TqSb44oMrt1rmY466AHZRsuS3uJZIG3X5A9Mm3lhf/v
	 li2QxfZtj7fVIRWHMY7p6T5fyiu93l9tCjGj/+PYcoKdUetgssdPnxoMvQOOCwGHZq
	 qCVb41W4/Ewr6kO5XMXq+26wJYJqeypl33MzztyZcObX4o9ITpTToJYkViFisz6rGy
	 S31TlpRShpwWJwDs9VtPHR3r6Gfwg+nGDuOnI6Wi+ChZGpKR/jCNgNOpiXulwJR0Da
	 O1KyvLFbM9Gtkj9ioPtOFaJPNqukI8KZl96E6UUKKZQ8INuu+n41/49DeMkgR1eWM8
	 MnGVE27Q5VBeg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] tracing: Roll back soft-mode and trigger-mode refs on register failure
Date: Mon, 07 Dec 2026 07:30:00 +0900
Message-ID: <20261206215935.55714-5-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206215935.55714-1-mhiramat@kernel.org>
References: <20261206215935.55714-1-mhiramat@kernel.org>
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

Deferring trace_buffered_event_enable() until after call->class->reg()
succeeds also avoids per-CPU page allocation and IPI/RCU teardown under
event_mutex on failure; trace_event_buffer_lock_reserve() safely falls
back to __trace_buffer_lock_reserve() if trace_buffered_event is NULL.

Note that commit 92383cef6679 ("tracing: Undo the registration when
enabling the histogram trigger fails") and enable_eprobe() previously
called trace_event_trigger_enable_disable(file, 0) on failure to pair
the leaked refs, so those callers must be updated atomically in this
patch to avoid underflowing tm_ref and sm_ref.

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

Defer trace_buffered_event_enable() until after registration succeeds,
roll back sm_ref, tm_ref, and mode flags on failure, and update
hist_trigger_enable() / event_hist_trigger_parse() and enable_eprobe()
so they do not double-decrement tm_ref.

Fixes: 1cf4c0732db3 ("tracing: Modify soft-mode only if there's no other referrer")
Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Fixes: 0fc1b09ff1ff ("tracing: Use temp buffer when filtering events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_eprobe.c         |  1 -
 kernel/trace/trace_events.c         | 16 ++++++++++------
 kernel/trace/trace_events_hist.c    | 28 +++++++++++++++-------------
 kernel/trace/trace_events_trigger.c |  4 ++++
 4 files changed, 29 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index 61733cefc4d6..88ea0ca3083d 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -597,7 +597,6 @@ static int enable_eprobe(struct trace_eprobe *ep,
 		struct event_filter *filter = rcu_access_pointer(trigger->filter);
 
 		list_del_rcu(&trigger->list);
-		trace_event_trigger_enable_disable(file, 0);
 		tracepoint_synchronize_unregister();
 		if (filter)
 			free_event_filter(filter);
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index f33fd00d2604..294f1688a8b1 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 		 */
 		if (!soft_disable)
 			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
-		else {
-			if (atomic_inc_return(&file->sm_ref) > 1)
-				break;
-			/* Enable use of trace_buffered_event */
-			trace_buffered_event_enable();
-		}
+		else if (atomic_inc_return(&file->sm_ref) > 1)
+			break;
 
 		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
 			bool cmd = false, tgid = false;
@@ -922,6 +918,11 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 						  &file->flags);
 					tracing_stop_tgid_record();
 				}
+				if (soft_disable) {
+					clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+						  &file->flags);
+					atomic_dec(&file->sm_ref);
+				}
 				pr_info("event trace: Could not enable event "
 					"%s\n", trace_event_name(call));
 				break;
@@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace_event_file *file,
 			/* WAS_ENABLED gets set but never cleared. */
 			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
 		}
+		if (soft_disable)
+			/* Enable use of trace_buffered_event */
+			trace_buffered_event_enable();
 		break;
 	}
 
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

