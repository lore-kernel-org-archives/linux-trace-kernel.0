Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577712;
	b=yuI9zgC62scncohZhUBV/NxN1jZUNB7zuyFdIkLp40CbgATM2h20SlWZ/n1G5i1BVDy0
	 fA0vYW6uT/u3FSOIpdYADdRZ9w/KvqHb8rcDWnE9Us86aCmSO2CCIvXcC9iw6fgUHaJ1x
	 Tje/uwYQET/A6oUdGEopoeGG0J5BMbW4yBbhSeI0yaibtKh+yUWD6JLsy10Nk7QfODm+L
	 2t1SG8a/Lrc38AWTutj6/1Z0UoA7T1kY4LzVpLSeKoifvh62m8peZkuALJj6seNmxSp3B
	 1QlKkvTWAtHAONmCv9ShYlj93RBK4AoBWGt3ja85UhgVykGKYGFbJj16+KqgyYlQtTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577712;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vis3alZlpro8v7BWa/7CjQBq5kVqt7mpwnHHkQWLdKk=;
	b=xF8YakzjF7WOPitUU1A5pq8ZV4yBJzG+prnHfQZtnnyWUyddqdBD2ihHBT2m0J2KFro9
	 N2zqEyblnRIfT6ZkVlrbESSTVoVbEodf8YEaNi+7nfjVXdeyQmIbq2x/+G1kL6Uakf1BV
	 +ZiAhiY348WiuWFAR8RBFKVUP4u5REdmO0TdYZ9HYnQY5Mcu1H/Y/ETRE/rjnQZi/+P6F
	 V0oYHLmPZGadmqlj5wp0QKgeeqTFQK3GfwDD7n6VD8HMuo6cgf8/KOyCK22cJz9m9nO3n
	 8RAeo1DsNPTbR+PzoczCcQ6RoJ0xziC5d0f5vw5HOkZVTo25IdhanNXp0tuGKFp4r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sKSif1cq;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB79606A31F;
	Tue, 29 Dec 2026 20:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=sKSif1cq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=Vis3alZlpro8v7BWa/7CjQBq5kVqt7mpwnHHkQWLdKk=;
	t=1798577710; x=2113937710; b=sKSif1cq80fANhHv/wUo5ZAMtg7DOyemVrq5Adwq/qgAeyA
	LTxXlwPSTo8gA3IrvxfJoX1k0R2/RGynknI0bXQ1cAJGGvATrBPcY6ZNLLXlxe+3XTER34ByghuhF
	JRjY7bw6OMRI335CILJFvcU5EQ+tkCjhLop6HxA+vQ//tJn9dmDgaYyFDzZkz5yy55UhyXawuwekc
	EBm76fFizGPw0/WHP7XTPO0Ib6b2j2DWAkplksiV+GBEFO1VIda+GLE7xD26F1dNDV5LiwaAA9YKV
	6NkRBl5JHdnn+e6Ypb6xf788TWVvI7O0NRNZCHEgMepLilKSCDARu+iIF51aoKYw==;
Received: from 200-207-32-218.dsl.telesp.net.br ([200.207.32.218] helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xieDo-0000000B9c1-2jZy;
	Tue, 29 Dec 2026 21:55:05 +0100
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
Subject: [PATCH V2] tracing: Add panic event trigger
Date: Tue, 29 Dec 2026 17:42:19 -0300
Message-ID: <20261229205447.317002-1-gpiccoli@igalia.com>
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
"stacktrace" to show the call trace of such event. Being able to panic
on a trigger is very useful to stop the system at the exact moment some
filter-expressed (and potentially rare) condition occurs, so that the
state can be captured by a kdump or pstore, for example. This can be
useful as a form of soft watchdog, helpful when working with remote
systems - just set the panic trigger in some places of potentially odd
failures, and if the conditions ever occur, system panics and not only
have the panic data collected, but automatically reboots as well, if
that is configured by the remote operator.

Add a new "panic" trigger command that calls panic() when the
(optionally filtered) event fires, as the following example:
  # echo 'f foo%return ret=$retval' >> dynamic_events
  # echo 'panic if ret == 0' > events/fprobes/foo__exit/trigger

It is registered as a post trigger, so the triggering event is committed
to the ring buffer before the panic happens (provided the event is also
enabled for tracing). The command reuses the generic trigger helpers
and, like the other simple commands, is limited to a single instance
per triggering event. It can also be armed at boot time via the
"trace_trigger=" kernel parameter (for events that exist at boot)
or via boot-time tracing (bootconfig) for dynamic probe events. Finally,
this trigger requires the CAP_SYS_BOOT capability, since it's possible
for non-root users to make use of tracefs and panic() brings down the
whole system.

Suggested-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Tested-by: Mauricio Faria de Oliveira <mfo@igalia.com>
Signed-off-by: Guilherme G. Piccoli <gpiccoli@igalia.com>
---


Hi folks, Sashiko reviewed the patch and noticed many things to
improve, so here is the V2. V1->V2 changes below, but first, some
links:

V1: https://lore.kernel.org/r/20261223234849.118957-1-gpiccoli@igalia.com/

Sashiko review: https://lore.kernel.org/r/sashiko-outbox-286661@kernel.org/

Thanks in advance for reviews / suggestions!
Cheers,

Guilherme


V1->V2:

* Guard against recursing into panic() when the triggering event fires
  again from within the panic path on the same CPU.

* Call nmi_panic() instead of panic() when in NMI context.

* Require CAP_SYS_BOOT to arm the trigger, since panic() brings down
  the machine and tracefs instances can be delegated to non-root users.

* Reject an explicit :count parameter, since effectively panic() can
  only run once (and then machine is crashed).

* List "panic" in the trigger commands enumerated by tracefs' README
  (readme_msg), matching every other trigger command.

* Fix a doc cross-reference: ftrace_dump_on_oops is documented in
  debugging.rst, not ftrace.rst.

* Mention in the docs that the triggering event must also be enabled
  (not just have the trigger armed) to appear in the panic dump, and
  update the examples accordingly.

* Document that the order of registering the triggers matter in this
  case; if panic is registered as final trigger, it runs *first* and
  well...it's a panic, no other trigger will run hehe. This is purely
  documented and users might still do that, up to them.

* Nice work Sashiko \o/

 Documentation/trace/events.rst      | 70 ++++++++++++++++++++++
 include/linux/trace_events.h        |  1 +
 kernel/trace/trace.c                |  1 +
 kernel/trace/trace_events_trigger.c | 91 +++++++++++++++++++++++++++++
 4 files changed, 163 insertions(+)

diff --git a/Documentation/trace/events.rst b/Documentation/trace/events.rst
index 88a9099f1688..31ad1c9093b3 100644
--- a/Documentation/trace/events.rst
+++ b/Documentation/trace/events.rst
@@ -604,6 +604,76 @@ The following commands are supported:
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
+  Arming this trigger requires the CAP_SYS_BOOT capability (the same one
+  reboot(2) requires), since unlike every other trigger command, it can
+  bring the whole host down immediately and irrecoverably rather than
+  just affecting the tracing subsystem - this matters in particular for
+  a tracefs instance delegated to a non-root user.
+
+  This is a "post" trigger: the triggering event is committed to the ring
+  buffer before the panic, so it is present in any trace dumped on panic
+  (see ftrace_dump_on_oops in Documentation/trace/debugging.rst). Note
+  that this only holds if the event is also enabled for tracing (e.g. via
+  its "enable" file) - a trigger set on an otherwise-disabled event is
+  processed, but the record itself is discarded before being committed,
+  so it would not appear in the dump.
+
+  If more than one post trigger (such as stacktrace or traceoff) is
+  attached to the same event, they run in the reverse of the order they
+  were registered in - the most recently added trigger runs first. Since
+  panic() never returns, any post trigger registered *before* panic on the
+  same event will never run for that event. If you want other post
+  triggers to also take effect before the crash, register the panic
+  trigger first, then add the others afterwards.
+
+  Unlike the other trigger commands, panic does not support a :count
+  parameter - since panic() never returns, it can only ever fire once,
+  so a count has no meaningful effect and is rejected.
+
+  The following commands panic the kernel when a kmalloc request happens
+  with a size >= 64K::
+
+	  # echo 1 > /sys/kernel/tracing/events/kmem/kmalloc/enable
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
+  parameter, together with "trace_event=" to also enable the event so it
+  is present in the dump::
+
+	  trace_event="sched_switch" trace_trigger="sched_switch.panic if prev_pid == 0"
+
+  For a dynamic event (kprobe/fprobe) the probe does not exist yet when
+  boot triggers are applied, so "trace_trigger=" alone is not enough; use
+  boot-time tracing (bootconfig) to create the probe and attach the action
+  together. This needs CONFIG_BOOTTIME_TRACING and CONFIG_HIST_TRIGGERS.
+  The "enable" line below both enables the event and arms the trigger::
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
index 0ece3cd03a79..095c964b3308 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -744,6 +744,7 @@ enum event_trigger_type {
 	ETT_EVENT_HIST		= (1 << 4),
 	ETT_HIST_ENABLE		= (1 << 5),
 	ETT_EVENT_EPROBE	= (1 << 6),
+	ETT_PANIC		= (1 << 7),
 };
 
 extern int filter_match_preds(struct event_filter *filter, void *rec);
diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bcf2631dcb8f..71cceb022c6d 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4388,6 +4388,7 @@ static const char readme_msg[] =
 	"\t   trigger: traceon, traceoff\n"
 	"\t            enable_event:<system>:<event>\n"
 	"\t            disable_event:<system>:<event>\n"
+	"\t            panic\n"
 #ifdef CONFIG_HIST_TRIGGERS
 	"\t            enable_hist:<system>:<event>\n"
 	"\t            disable_hist:<system>:<event>\n"
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 34943c648fa8..d3c851268189 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -1666,6 +1666,96 @@ static __init int register_trigger_stacktrace_cmd(void)
 static __init int register_trigger_stacktrace_cmd(void) { return 0; }
 #endif /* CONFIG_STACKTRACE */
 
+static void
+panic_trigger(struct event_trigger_data *data,
+	      struct trace_buffer *buffer, void *rec,
+	      struct ring_buffer_event *event)
+{
+	/*
+	 * Avoid recursing into panic() if the triggering event fired again
+	 * from within the panic path on this same CPU (e.g. the console
+	 * tracepoint hit by panic()'s own pr_emerg() calls) - vpanic() only
+	 * guards against *other* CPUs, not a reentrant call on the panicking
+	 * CPU itself. Also, if we got here from NMI context use nmi_panic()
+	 * instead so that path is handled correctly.
+	 */
+	if (panic_on_this_cpu())
+		return;
+
+	if (in_nmi())
+		nmi_panic(NULL, "event trigger\n");
+	else
+		panic("event trigger\n");
+}
+
+static int
+panic_trigger_print(struct seq_file *m, struct event_trigger_data *data)
+{
+	/*
+	 * panic() never returns, so a :count is meaningless here (and would
+	 * misleadingly suggest the trigger can fire more than once); print
+	 * the command with no count suffix.
+	 */
+	seq_puts(m, "panic");
+
+	if (data->filter_str)
+		seq_printf(m, " if %s\n", data->filter_str);
+	else
+		seq_putc(m, '\n');
+
+	return 0;
+}
+
+static int
+panic_trigger_reg(char *glob, struct event_trigger_data *data,
+		  struct trace_event_file *file)
+{
+	/*
+	 * Reject an explicit :count - see panic_trigger_print() above.
+	 * The function trigger_data_alloc() leaves data->count at its
+	 * "unlimited" default, so any other value here means :count was
+	 * given.
+	 */
+	if (data->count != -1)
+		return -EINVAL;
+
+	/*
+	 * Unlike every other trigger command, panic brings the whole
+	 * host down immediately. Given that tracefs supports delegating
+	 * eventfs files to non-root users, let's require the same
+	 * capability reboot(2)/kexec_load(2) do, otherwise unprivileged
+	 * tracing users could crash the machine.
+	 */
+	if (!capable(CAP_SYS_BOOT))
+		return -EPERM;
+
+	return register_trigger(glob, data, file);
+}
+
+static struct event_command trigger_panic_cmd = {
+	.name			= "panic",
+	.trigger_type		= ETT_PANIC,
+	.flags			= EVENT_CMD_FL_POST_TRIGGER,
+	.parse			= event_trigger_parse,
+	.reg			= panic_trigger_reg,
+	.unreg			= unregister_trigger,
+	.set_filter		= set_trigger_filter,
+	.trigger		= panic_trigger,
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
@@ -1998,6 +2088,7 @@ __init int register_trigger_cmds(void)
 	register_trigger_traceon_traceoff_cmds();
 	register_trigger_snapshot_cmd();
 	register_trigger_stacktrace_cmd();
+	register_trigger_panic_cmd();
 	register_trigger_enable_disable_cmds();
 	register_trigger_hist_enable_disable_cmds();
 	register_trigger_hist_cmd();
-- 
2.50.1

