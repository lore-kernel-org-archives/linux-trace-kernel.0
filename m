Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069754;
	b=IrDSCpBBl8u6Xgmz+UEe8i31igkSie9mJW7Q3rY9GK3tYF8nO8C1jjgTGluva/8OcZIN
	 2F6/4MRsiwLtkGWTy4EE9izHR0IBOCuKuJ09LksAxK64NgXpZoZ29sbaxkC9jjurxsJLW
	 uzFzLmRA3U29pi8IpAUCbeXu5a4/S/U7L/6K3JuPa48owt9Ffqy40Zpem+t9wAeHHHgPj
	 qdZWygp6D2MCvDjHFpMh1NSvdOWVph97Nu8n+o/nTeyI04HbWN7oBDSWdrEfSov1emIHJ
	 V84ZRjxw9ou0PyhM2La2rwb+7dnltXms1ja6Sgyv7oJYxMSvyhMn+ZbRun1WbahnGMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069754;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OkLhBgfbdzrCDnhjIS3DvGKi7mWN2JlVxKp73IzM4Ew=;
	b=1dGOLLZwaJe5sTouU14+/od+R7KlvA1Y1gRHoztQMSY/S4gLc+Smp6mlC6iTtelWh86T
	 YW/mjv2XT3DzCBh+eqQ4t5OTDWL0Z5xC9Fwi5DkHvT4blgHvLDpWXW3cOiqVHQGp2jNyG
	 VIb3CjKPSLUveUJEycMg0e116jrn8CAPOX3PE/93iDXHk1vLHHNh0PDI2XpUUigzdcn4k
	 Ba+aLuZk9lW0bDqi6Af3YiwKiO0LFWMCDp4/TniNOAcxIWadnZPaM09cEyWghnlAkrdvk
	 rCdPlyB3zje4KBNR2CO3lzje3jmM34q1oMxHSAG+mqeqc0Y6ZW1XCc/1BymJDCW28sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=WIDz4zl1;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB8D606A31A;
	Wed, 23 Dec 2026 23:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB8D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=WIDz4zl1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=OkLhBgfbdzrCDnhjIS3DvGKi7mWN2JlVxKp73IzM4Ew=;
	t=1798069753; x=2113429753; b=WIDz4zl1dXErYP8aF6R/Go44YgHvRn3oF7ExTXCI005tKhG
	/SK9BL82qpvbQKdsRP6vf5d4dKkVwqoPBg+nfZVR+m/83//wYtlmebqW+2brovzAK3Vfrq16nO0fn
	/M0nkT8MJJSOwy1DRZwXlApSa1w6LiUTF7HUaxgBn7QJRzkzCPqTLwCDzIQP2p0AE81Wp3+0vhzqv
	tSbzhL1I7ch8uHhZXs3mkLaIjLVsIrDcHpMMDtpsSmyha+4U+7c11mrEWrgQKpCIa78DZd/By06la
	kP1SaI4OdP5o9JPx4Wox06WNFjYG0XrgGYpXda78TvsLaeZ++2U4cf7W5YNFD83w==;
Received: from [177.62.247.34] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xgW4s-00000009dtZ-3rbf;
	Thu, 24 Dec 2026 00:49:03 +0100
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
To: linux-trace-kernel@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	kernel@gpiccoli.net,
	kernel-dev@igalia.com,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	Mauricio Faria de Oliveira <mfo@igalia.com>
Subject: [PATCH] tracing: Add panic event trigger
Date: Wed, 23 Dec 2026 20:48:35 -0300
Message-ID: <20261223234849.118957-1-gpiccoli@igalia.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Event triggers let an action run when a trace event fires, gated by an
optional filter on the event's fields - for example, there is the action
"stacktrace" to show the call trace of such event. Being able to panic on
a trigger is very useful to stop the system at the exact moment some
filter-expressed (and potentially rare) condition occurs, so that the
state can be captured by a kdump or pstore, for example. This can be
useful as a form of soft watchdog, helpful when working with remote
systems - just set the panic trigger at points where odd failures might
occur, and if the conditions ever occur, system panics and not only have
the panic data collected, but automatically reboots as well, if that is
configured by the remote operator.

Add a new "panic" trigger command that calls panic() when the (optionally
filtered) event fires - example:
  # echo 'f foo%return ret=$retval' >> dynamic_events
  # echo 'panic if ret == 0' > events/fprobes/foo__exit/trigger

It is registered as a post trigger, so the triggering event is committed
to the ring buffer before the panic happens. The command reuses the
generic trigger helpers and, like the other simple commands, is limited
to a single instance per triggering event. It can also be armed at boot
time via the "trace_trigger=" kernel parameter (for events that exist at
boot) or via boot-time tracing (bootconfig) for dynamic probe events.

Suggested-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Tested-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Guilherme G. Piccoli <gpiccoli@igalia.com>
---
 Documentation/trace/events.rst      | 45 +++++++++++++++++++++++++++++
 include/linux/trace_events.h        |  1 +
 kernel/trace/trace_events_trigger.c | 41 ++++++++++++++++++++++++++
 3 files changed, 87 insertions(+)

diff --git a/Documentation/trace/events.rst b/Documentation/trace/events.rst
index 88a9099f1688..ba1db9f5bc32 100644
--- a/Documentation/trace/events.rst
+++ b/Documentation/trace/events.rst
@@ -604,6 +604,51 @@ The following commands are supported:
   Note that there can be only one traceon or traceoff trigger per
   triggering event.
 
+- panic
+
+  This command causes a kernel panic whenever the triggering event
+  occurs, as if panic() had been called at that point. It is meant to
+  catch a rare condition, expressed as a filter, and stop the machine
+  exactly when it happens so the state can be captured by kdump or a
+  pstore, for example. A typical use is a return probe on a function
+  that only occasionally fails, combined with a filter on its ret value.
+
+  This is a "post" trigger: the triggering event is committed to the ring
+  buffer before the panic, so it is present in any trace dumped on panic
+  (see ftrace_dump_on_oops in Documentation/trace/ftrace.rst).
+
+  The following command panics the kernel when a kmalloc request happens
+  with a size >= 64K::
+
+	  # echo 'panic if bytes_req >= 65536' > \
+		/sys/kernel/tracing/events/kmem/kmalloc/trigger
+
+  To remove the above command::
+
+	  # echo '!panic if bytes_req >= 65536' > \
+		/sys/kernel/tracing/events/kmem/kmalloc/trigger
+
+  The panic trigger can also be armed at boot. For an event that already
+  exists at boot time, use the "trace_trigger=" kernel command-line
+  parameter::
+
+	  trace_trigger="sched_switch.panic if prev_pid == 0"
+
+  For a dynamic event (kprobe/fprobe) the probe does not exist yet when
+  boot triggers are applied, so "trace_trigger=" alone is not enough; use
+  boot-time tracing (bootconfig) to create the probe and attach the action
+  together. This needs CONFIG_BOOTTIME_TRACING and CONFIG_HIST_TRIGGERS::
+
+	  ftrace.event.fprobes.myprobe {
+		  probes  = "some_func%return ret=$retval"
+		  actions = "panic if ret == 0"
+		  enable
+	  }
+
+  See Documentation/trace/boottime-trace.rst for details.
+
+  Note that there can be only one panic trigger per triggering event.
+
 - hist
 
   This command aggregates event hits into a hash table keyed on one or
diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 3c684bd9b4bc..1b69cc095894 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -737,6 +737,7 @@ enum event_trigger_type {
 	ETT_EVENT_HIST		= (1 << 4),
 	ETT_HIST_ENABLE		= (1 << 5),
 	ETT_EVENT_EPROBE	= (1 << 6),
+	ETT_PANIC		= (1 << 7),
 };
 
 extern int filter_match_preds(struct event_filter *filter, void *rec);
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 96203ba72ab9..ad96a49909ae 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -1662,6 +1662,46 @@ static __init int register_trigger_stacktrace_cmd(void)
 static __init int register_trigger_stacktrace_cmd(void) { return 0; }
 #endif /* CONFIG_STACKTRACE */
 
+static void
+panic_trigger(struct event_trigger_data *data,
+	      struct trace_buffer *buffer, void *rec,
+	      struct ring_buffer_event *event)
+{
+	panic("event trigger\n");
+}
+
+static int
+panic_trigger_print(struct seq_file *m, struct event_trigger_data *data)
+{
+	return event_trigger_print("panic", m, (void *)data->count,
+				   data->filter_str);
+}
+
+static struct event_command trigger_panic_cmd = {
+	.name			= "panic",
+	.trigger_type		= ETT_PANIC,
+	.flags			= EVENT_CMD_FL_POST_TRIGGER,
+	.parse			= event_trigger_parse,
+	.reg			= register_trigger,
+	.unreg			= unregister_trigger,
+	.set_filter		= set_trigger_filter,
+	.trigger		= panic_trigger,
+	.count_func		= event_trigger_count,
+	.print			= panic_trigger_print,
+	.init			= event_trigger_init,
+	.free			= event_trigger_free,
+};
+
+static __init int register_trigger_panic_cmd(void)
+{
+	int ret;
+
+	ret = register_event_command(&trigger_panic_cmd);
+	WARN_ON(ret < 0);
+
+	return ret;
+}
+
 static __init void unregister_trigger_traceon_traceoff_cmds(void)
 {
 	unregister_event_command(&trigger_traceon_cmd);
@@ -1994,6 +2034,7 @@ __init int register_trigger_cmds(void)
 	register_trigger_traceon_traceoff_cmds();
 	register_trigger_snapshot_cmd();
 	register_trigger_stacktrace_cmd();
+	register_trigger_panic_cmd();
 	register_trigger_enable_disable_cmds();
 	register_trigger_hist_enable_disable_cmds();
 	register_trigger_hist_cmd();
-- 
2.50.1

