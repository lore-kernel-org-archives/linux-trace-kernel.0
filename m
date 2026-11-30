Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134364;
	b=bf5lio3mvZXfTPY6uO/5UzTn4S8z1TLh8QLNkodaH+dG7+afn+vBGB+ImG44Jg1X8RRp
	 RNRJ4USmt6PWNPBVjUYh4wO+dc1rsFTiP/EXu6Rs5A657RnfTMkyC32dzbdLUPVgB8z3Q
	 7KEB09Ol87Igrdsa+4UmqSJXKICB+w0cyUvmiI+31/bEZJ47lp5htDMTHxiwKeaT0OBtc
	 Lt+RriEhTliVqpfbVKalhdkAira4jpBMmNbb/PVvYJKOr+Qc0VzvczONn2VNSKReHihTU
	 SvnYXLeNMCvabfmEpTSsKnSh0r0/sVaX6vh6BqLfGsjWBOqXRdokOceN5wYDPV0vAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sYWoIdI5d/cDh5bZ/SshMjLcHc/hTIAT6TwRl5hxhnA=;
	b=Trf5nkChtMxgtt7LF/u63g8c/2A7GcLH1/53++S4RPdtoM9RSs+IwLU7cT4fa3D5UUzV
	 0gEwbN/pjBqd2CvZMah2ZLfCwB7N6Zh0JHPo7/ODr68AYwh/ZCfN85wkfYmwi/Soozsna
	 qOhGj9abGbNBktJsUu4rYMi1NDZIrrI989qB4zyGfdvZOaxSJxdb6RjAODsaj8f6tmvxj
	 OQQJ1tWqR9AhG/1pazzkS/GF4n68H1B+xc5y18cQflLUM62pfuEdqBJr90ZPu1MAjdhA7
	 xivXW+MZPjCgmkMSQjNBM7qO/6vTU07TcuoFJNHSOSMo3vPfJ5BOB8wI9DivrWelnmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeA+Gv8G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71423606A31A;
	Tue,  1 Dec 2026 14:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeA+Gv8G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72AF1F0089C;
	Tue,  1 Dec 2026 14:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796134364;
	bh=sYWoIdI5d/cDh5bZ/SshMjLcHc/hTIAT6TwRl5hxhnA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GeA+Gv8G0trFvpfy4nJEBzhFHbY4PPDcrjEXpQbbzzl51LJdxjHVnRFQE2CNbfm6H
	 wXr/gzV2dLjDP22vItVrkJaCY00oPq7EKz0BsyWgTacqxWOa07xc+xX1PwplkNkdV0
	 4F8senp7gHMrEJkqv56kDzKWTtUB3SdyF9abE5AFOG5ABJMcdhFZszfA7xIvmhwaWE
	 7zHtq3JJIbi78862yi6pUNxcdOrMP41M6AykdD9jX0LF6xcELgrWxqyUqbGy5h6JV4
	 XVR05h++EfLuNwaV6TqP/YhQ9AkFnfmt76Lsx4Vc92RW7Jl4xOjCvIjJUq9P6EEUmr
	 dH5+YesEhorNw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@kernel.org>
Cc: Jinchao Wang <wangjinchao600@gmail.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Thomas Gleixner <tglx@linutronix.de>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Ian Rogers <irogers@google.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, x86@kernel.org
Subject: [PATCH v21 08/11] tracing/wprobe: Add set_wprobe and clear_wprobe event triggers
Date: Mon, 30 Nov 2026 02:03:00 +0000
Message-ID: <20261130020252.32126-9-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261130020252.32126-1-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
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

Add set_wprobe and clear_wprobe event triggers to dynamically attach
and detach hardware breakpoint address monitoring based on event field
contents.

Multiple set_wprobe and clear_wprobe triggers targeting the same wprobe
event can be registered in any order within the same trace instance.
Attaching a trigger to a manually enabled wprobe event, or sharing a
single wprobe event across different trace instances, is rejected with
-EBUSY.

Link: https://lore.kernel.org/all/59637b96946653393a7ad3c7de094094796b39c2.1785067572.git.wangjinchao600@gmail.com/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v21:
 - Reset tw->work_pending to 0 after cancel_work_sync() in
   __unregister_trace_wprobe().
 - Track per-wprobe trigger_ref/trigger_file with one event ref;
   batch-free intermediate removals and sync once on final removal.
 - Clear tw->bp_event under tw->lock before
   unregister_wide_hw_breakpoint().
 - Allow clear_wprobe-first and multi-event triggers in one instance;
   reject manually enabled or cross-instance wprobes with -EBUSY.
 - Keep immutable tw->orig_addr for show/match and restore tw->addr on
   wprobe unregistration.
 - Add per-CPU wprobe_trigger_busy reentrancy guard and move
   irq_work_queue() outside tw->lock.
 - Snapshot orig_cmd before tokenization, fix empty-param error offset
   to strlen(glob), update wprobetrace.rst sample, and drop unused fields.
Changes in v20:
 - Do not set EVENT_FILE_FL_SOFT_DISABLED_BIT in wprobe_trigger_free()
   so it follows enable_event semantics and does not prematurely
   silence the wprobe when removing set_wprobe while clear_wprobe is
   still active.
 - Defer trace_event_put_ref() to private_data_free callback after
   trigger_data_free() synchronization, matching enable_event triggers.
Changes in v18:
 - Use register_wide_hw_breakpoint_cpuslocked() under cpus_read_lock()
   in __register_trace_wprobe() to avoid CPU hotplug race and lockdep
   recursive locking warnings.
 - Return early on in_nmi() in wprobe_trigger() before taking tw->lock
   to prevent NMI deadlock.
 - Always evaluate __wprobe_count_func() under tw->lock in
   wprobe_trigger() to fix TOCTOU race for counted triggers.
 - Drop redundant in_nmi() check from __wprobe_count_func().
 - Defer data->count decrement to wprobe_trigger() under tw->lock after
   successful hardware update to avoid consuming count on missed triggers
   and prevent counter underflow.
Changes in v17:
 - Add dynamic CPU hotplug callbacks to handle CPU offline/online.
 - Restore EVENT_FILE_FL_SOFT_DISABLED_BIT in wprobe_trigger_free().
 - Check whether trigger event has "unlimited" field before skipping
   "unlimited" in clear_wprobe trigger parsing.
 - Call tracepoint_synchronize_unregister() before freeing trigger
   data via data->cmd_ops->free() on registration failure.
 - Implement __wprobe_count_func()/wprobe_count_func() helpers to
   consolidate precondition checks and use it for count_func() and
   inside wprobe_trigger() function.
Changes in v16:
 - Immediately update the hardware breakpoint on the local CPU via
   trace_wprobe_update_local() in wprobe_trigger() to avoid workqueue
   latency, and only kick irq_work for other CPUs.
 - Skip redundant updates in trace_wprobe_update_local() if
   bp->attr.bp_addr already matches the target address.
 - Use strcmp() instead of strncmp() for "unlimited" to avoid
   misinterpreting field names starting with "unlimited" as count.
 - Normalize "unlimited" and "count=" parameters before creating
   trigger data so trigger parsing handles count keywords correctly.
Changes in v15:
 - Use trace_wprobe_is_valid_addr() in wprobe_trigger() to validate
   address and natural alignment for wprobe length.
 - Record SMP local update failures in tw->missed counter.
 - Expose missed event count as a trailing comment in trigger file.
 - Add set_wprobe and clear_wprobe triggers to readme_msg in trace.c.
 - Fix line length exceeding 100 columns in wprobe_trigger_log_err
   macro.
 - Initialize irq_work and work structs immediately after allocation
   in alloc_trace_wprobe() and check tw->work.func in
   free_trace_wprobe() to prevent WARN_ON(!work->func) on early
   allocation failure.
Changes in v14:
 - Allow '-1' as a dummy address in parse_address_spec() to set initial
   address to WPROBE_DEFAULT_CLEAR_ADDRESS for trigger-only wprobes.
 - In trace_wprobe_show(), format WPROBE_DEFAULT_CLEAR_ADDRESS as '-1'.
 - Update documentation and examples to use '-1' instead of '0'.
 - Skip field parsing in clear_wprobe if parameter is a count keyword.
 - Set tw->addr to WPROBE_DEFAULT_CLEAR_ADDRESS before soft-enabling
   event and roll back on failure.
 - Fix memory and refcount leak of trigger_data/wprobe_data on error
   path.
Changes in v13:
 - Align WPROBE_DEFAULT_CLEAR_ADDRESS to 8 bytes using dedicated u64.
 - Remove manual count decrement to rely on core event_trigger_count().
 - Parse optional FIELD argument in clear_wprobe command.
 - Fix trigger reference count leak and error cleanup in command
   parsing.
 - Update document to add [:COUNT] to trigger syntax and fix adjust
   forms.
 - Add notes about the exclusive trigger setting behavior.
 - Remove unused dyn_event_ops_mutex.
Changes in v12:
 - Decrement trigger data->count only when watchpoint state is actually
   changed.
 - Remove dyn_event_ops_mutex to fix lockdep circular dependency
   deadlock.
 - Add event_trigger_init() call to prevent premature freeing of
   trigger_data.
---
 Documentation/trace/wprobetrace.rst | 101 ++++
 include/linux/trace_events.h        |   1 +
 kernel/trace/Kconfig                |  10 +
 kernel/trace/trace.c                |   4 +
 kernel/trace/trace.h                |   1 +
 kernel/trace/trace_events_trigger.c |   2 +-
 kernel/trace/trace_probe.c          |   2 +-
 kernel/trace/trace_probe.h          |   9 +-
 kernel/trace/trace_wprobe.c         | 909 +++++++++++++++++++++++++++-
 9 files changed, 1030 insertions(+), 9 deletions(-)

diff --git a/Documentation/trace/wprobetrace.rst b/Documentation/trace/wprobetrace.rst
index 49d1c04f67b5..da90336eddad 100644
--- a/Documentation/trace/wprobetrace.rst
+++ b/Documentation/trace/wprobetrace.rst
@@ -76,3 +76,104 @@ Wprobe event does not disable itself even if the module is unloaded.
 For example, if you add a wprobe event on a module variable, and then
 unload the module, the wprobe event will still be enabled. This is for
 watching the address is used unexpectedly after the module is unloaded.
+
+Combination with trigger action
+-------------------------------
+The event trigger action can extend the utilization of this wprobe.
+
+- set_wprobe:WPEVENT:FIELD[+|-ADJUST][:COUNT]
+- clear_wprobe:WPEVENT[:FIELD[+|-ADJUST][:COUNT]]
+
+Set these triggers to the target event, then the WPROBE event will be
+setup to trace the memory access at FIELD[+|-ADJUST] address.
+When clear_wprobe is hit, if FIELD is NOT specified, the WPEVENT is
+forcibly cleared. If FIELD[+|-ADJUST] is set, it clears WPEVENT only
+if its watching address is the same as the FIELD[+|-ADJUST] value.
+If COUNT is specified, it will set/clear WPEVENT only if it hits COUNT
+times.
+
+Notes:
+- set_wprobe only works on the wprobe which is NOT set a valid address yet,
+  and it must be enabled after the trigger is set.
+- clear_wprobe only works on the wprobe which is set a valid address, and it
+  will be soft-disabled after the trigger is cleared.
+- Therefore, if a trigger sets/clears a wprobe, other/same trigger events
+  will not work (on the same event) while the wprobe is set.
+
+The set_wprobe trigger does not change the type and length, these
+must be set when creating a new wprobe.
+
+The WPROBE event must be disabled when setting the first trigger
+(either set_wprobe or clear_wprobe) and it will be busy afterwards.
+Once managed by triggers, additional set_wprobe and clear_wprobe
+triggers targeting the same WPROBE event can be attached to other
+events in the same trace instance in any order. Attaching a trigger
+to a manually enabled WPROBE event, or sharing one WPROBE event
+across different trace instances, is rejected with -EBUSY.
+Recommended usage is to add a new wprobe at invalid dummy address (-1)
+and keep it disabled.
+
+Wprobe triggers only support target addresses in kernel memory. If a
+set_wprobe trigger evaluates to a user-space memory address or NULL
+pointer, the trigger action ignores the update and skips setting the
+watchpoint.
+
+Wprobe triggers are not supported on kprobe_events, because kprobes
+themselves can use software breakpoints which conflicts with wprobe
+operation.
+
+
+For example, trace the first 8 bytes of the dentry data structure passed
+to do_truncate() until it is deleted by dentry_kill().
+(Note: all tracefs setup uses '>>' so that it does not kick do_truncate())
+::
+
+  # echo 'w:watch rw@-1:8 address=$addr value=+0($addr)' >> dynamic_events
+  # echo 'f:truncate do_truncate dentry=$arg2' >> dynamic_events
+  # echo 'set_wprobe:watch:dentry' >> events/fprobes/truncate/trigger
+  # echo 'f:dentry_kill dentry_kill dentry=$arg1' >> dynamic_events
+  # echo 'clear_wprobe:watch:dentry' >> events/fprobes/dentry_kill/trigger
+  # echo 1 >> events/fprobes/truncate/enable
+  # echo 1 >> events/fprobes/dentry_kill/enable
+
+  # echo aaa > /tmp/hoge
+  # echo bbb > /tmp/hoge
+  # echo ccc > /tmp/hoge
+  # rm /tmp/hoge
+
+Then, the trace data will show::
+
+ # tracer: nop
+ #
+ # entries-in-buffer/entries-written: 20/20   #P:4
+ #
+ #                                _-----=> irqs-off/BH-disabled
+ #                               / _----=> need-resched
+ #                              | / _---=> hardirq/softirq
+ #                              || / _--=> preempt-depth
+ #                              ||| / _-=> migrate-disable
+ #                              |||| /     delay
+ #           TASK-PID     CPU#  |||||  TIMESTAMP  FUNCTION
+ #              | |         |   |||||     |         |
+    run_target.sh-90      [002] ...1.    47.475343: truncate: (do_truncate+0x4/0xf0) dentry=0xffff88800500ef20
+    run_target.sh-90      [002] d.Z..    47.475539: watch: (lookup_fast+0x48/0x110) address=0xffff88800500ef20 value=0x8200080
+    run_target.sh-90      [002] d.Z..    47.475545: watch: (path_openat+0x118/0xaa0) address=0xffff88800500ef20 value=0x8200080
+    run_target.sh-90      [002] d.Z..    47.475549: watch: (path_openat+0x137/0xaa0) address=0xffff88800500ef20 value=0x8200080
+    run_target.sh-90      [002] d.Z..    47.475554: watch: (path_openat+0x1ce/0xaa0) address=0xffff88800500ef20 value=0x8200080
+    run_target.sh-90      [002] d.Z..    47.475558: watch: (path_openat+0x94c/0xaa0) address=0xffff88800500ef20 value=0x8200080
+    run_target.sh-90      [002] ...1.    47.475562: truncate: (do_truncate+0x4/0xf0) dentry=0xffff88800500ef20
+               rm-869     [003] d.Z..    47.475962: watch: (lookup_fast+0x48/0x110) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475966: watch: (path_lookupat+0x11d/0x2a0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475975: watch: (lookup_fast+0x48/0x110) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475979: watch: (path_lookupat+0x11d/0x2a0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475989: watch: (lookup_dcache+0x2f/0x80) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475992: watch: (lookup_one_qstr_excl+0x3b/0xf0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.475996: watch: (may_delete_dentry+0x27/0x1e0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.476000: watch: (may_delete_dentry+0x124/0x1e0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z..    47.476012: watch: (vfs_unlink+0x81/0x3b0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z1.    47.476050: watch: (d_make_discardable+0x21/0xc0) address=0xffff88800500ef20 value=0x8200080
+               rm-869     [003] d.Z1.    47.476054: watch: (d_make_discardable+0x3a/0xc0) address=0xffff88800500ef20 value=0x200080
+               rm-869     [003] ...2.    47.476056: dentry_kill: (dentry_kill+0x0/0x410) dentry=0xffff88800500ef20
+               rm-869     [003] .l.2.    47.476102: dentry_kill: (dentry_kill+0x0/0x410) dentry=0xffff88800500ef20
+
+You can see the watch event is correctly configured on the dentry.
diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 55bf869731a7..d89a0d71c711 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -738,6 +738,7 @@ enum event_trigger_type {
 	ETT_EVENT_HIST		= (1 << 4),
 	ETT_HIST_ENABLE		= (1 << 5),
 	ETT_EVENT_EPROBE	= (1 << 6),
+	ETT_EVENT_WPROBE	= (1 << 7),
 };
 
 extern int filter_match_preds(struct event_filter *filter, void *rec);
diff --git a/kernel/trace/Kconfig b/kernel/trace/Kconfig
index 5e2015d1d3b6..495a1bb26321 100644
--- a/kernel/trace/Kconfig
+++ b/kernel/trace/Kconfig
@@ -884,6 +884,16 @@ config WPROBE_EVENTS
 	  Those events can be inserted wherever hardware breakpoints can be
 	  set, and record accessed memory address and values.
 
+config WPROBE_TRIGGERS
+	depends on WPROBE_EVENTS
+	depends on HAVE_MODIFY_LOCAL_HW_BREAKPOINT_ADDR
+	bool
+	default y
+	help
+	  This adds an event trigger which will set the wprobe on a specific
+	  field of an event. This allows user to trace the memory access of
+	  an address pointed by the event field.
+
 config BPF_EVENTS
 	depends on BPF_SYSCALL
 	depends on (KPROBE_EVENTS || UPROBE_EVENTS) && PERF_EVENTS
diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index c37a2df42271..b9b049b773ed 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -4384,6 +4384,10 @@ static const char readme_msg[] =
 	"\t   trigger: traceon, traceoff\n"
 	"\t            enable_event:<system>:<event>\n"
 	"\t            disable_event:<system>:<event>\n"
+#ifdef CONFIG_WPROBE_TRIGGERS
+	"\t            set_wprobe:<wprobe-event>:<field>[+|-<offset>]\n"
+	"\t            clear_wprobe:<wprobe-event>[:<field>[+|-<offset>]]\n"
+#endif
 #ifdef CONFIG_HIST_TRIGGERS
 	"\t            enable_hist:<system>:<event>\n"
 	"\t            disable_hist:<system>:<event>\n"
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index e60b8857e1e0..2f601e6ef6f0 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1986,6 +1986,7 @@ trigger_data_alloc(struct event_command *cmd_ops, char *cmd, char *param,
 		   void *private_data);
 extern void trigger_data_free(struct event_trigger_data *data);
 extern int event_trigger_init(struct event_trigger_data *data);
+extern void event_trigger_free(struct event_trigger_data *data);
 extern int trace_event_trigger_enable_disable(struct trace_event_file *file,
 					      int trigger_enable);
 extern void update_cond_flag(struct trace_event_file *file);
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 96203ba72ab9..375d78d81dff 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -589,7 +589,7 @@ int event_trigger_init(struct event_trigger_data *data)
  * Usually used directly as the @free method in event trigger
  * implementations.
  */
-static void
+void
 event_trigger_free(struct event_trigger_data *data)
 {
 	if (WARN_ON_ONCE(data->ref <= 0))
diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index db75cd74f0ed..6155a6f9d6f5 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -20,7 +20,7 @@
 #undef C
 #define C(a, b)		b
 
-static const char *trace_probe_err_text[] = { ERRORS };
+const char *trace_probe_err_text[] = { ERRORS };
 
 static const char *reserved_field_names[] = {
 	"common_type",
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index f20cafb87cc6..1e11077ead67 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -636,7 +636,12 @@ extern int traceprobe_define_arg_fields(struct trace_event_call *event_call,
 	C(TYPECAST_SYM_OFFSET,	"@SYM+/-OFFSET with typecast needs parentheses"),	\
 	C(USED_ARG_NAME,	"This argument name is already used"),		\
 	C(WPROBE_NO_MAXACT,	"Watchpoint probe does not support maxactive"),	\
-	C(WPROBE_NO_SIBLING,	"Watchpoint probe does not support sibling probes"),
+	C(WPROBE_NO_SIBLING,	"Watchpoint probe does not support sibling probes"), \
+	C(WPROBE_ON_KPROBE,	"Wprobe trigger is not supported on kprobe event"), \
+	C(WPROBE_NOT_FOUND,	"Target wprobe event is not found"),		\
+	C(WPROBE_BUSY,		"Target wprobe event is already enabled"),	\
+	C(WPROBE_NEED_FIELD,	"Wprobe trigger requires a target field"),	\
+	C(WPROBE_BAD_FIELD,	"Target field must be pointer size"),
 
 #undef C
 #define C(a, b)		TP_ERR_##a
@@ -660,6 +665,8 @@ void __trace_probe_log_err(int offset, int err);
 
 DEFINE_FREE(trace_probe_log_clear, const char *, if (_T) trace_probe_log_clear())
 
+extern const char *trace_probe_err_text[];
+
 #define trace_probe_log_err(offs, err)	\
 	__trace_probe_log_err(offs, TP_ERR_##err)
 
diff --git a/kernel/trace/trace_wprobe.c b/kernel/trace/trace_wprobe.c
index 90073c9471e9..0d40082462a2 100644
--- a/kernel/trace/trace_wprobe.c
+++ b/kernel/trace/trace_wprobe.c
@@ -6,7 +6,11 @@
  */
 #define pr_fmt(fmt)	"trace_wprobe: " fmt
 
+#include <linux/atomic.h>
 #include <linux/compiler.h>
+#include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
+#include <linux/errno.h>
 #include <linux/hw_breakpoint.h>
 #include <linux/kallsyms.h>
 #include <linux/list.h>
@@ -16,11 +20,15 @@
 #include <linux/preempt.h>
 #include <linux/rculist.h>
 #include <linux/security.h>
+#include <linux/spinlock.h>
 #include <linux/tracepoint.h>
 #include <linux/uaccess.h>
+#include <linux/workqueue.h>
+#include <linux/irq_work.h>
 
 #include <asm/ptrace.h>
 
+#include "trace.h"
 #include "trace_dynevent.h"
 #include "trace_probe.h"
 #include "trace_probe_kernel.h"
@@ -46,12 +54,29 @@ static struct dyn_event_operations trace_wprobe_ops = {
 
 struct trace_wprobe {
 	struct dyn_event	devent;
+	struct list_head	active_list;
 	struct perf_event * __percpu *bp_event;
 	unsigned long		addr;
+#ifdef CONFIG_WPROBE_TRIGGERS
+	unsigned long		orig_addr;
+	int			trigger_ref;
+	struct trace_event_file	*trigger_file;
+#endif
 	int			offset;
 	int			len;
 	int			type;
 	const char		*symbol;
+	raw_spinlock_t		lock;
+	struct irq_work		irq_work;
+	struct work_struct	work;
+	atomic_t		missed;
+	/*
+	 * work_pending is set to 1 before irq_work_queue() and cleared to 0
+	 * after wprobe_work_func() finishes on_each_cpu(). This prevents a
+	 * new trigger from overwriting tw->addr while the work is propagating
+	 * the old address to per-CPU debug registers via IPI.
+	 */
+	atomic_t		work_pending;
 	struct trace_probe	tp;
 };
 
@@ -65,6 +90,9 @@ static struct trace_wprobe *to_trace_wprobe(struct dyn_event *ev)
 	return container_of(ev, struct trace_wprobe, devent);
 }
 
+static DEFINE_MUTEX(wprobe_mutex);
+static LIST_HEAD(active_wprobes);
+
 #define for_each_trace_wprobe(pos, dpos)			\
 	for_each_dyn_event(dpos)				\
 		if (is_trace_wprobe(dpos) && (pos = to_trace_wprobe(dpos)))
@@ -79,6 +107,15 @@ static bool trace_wprobe_is_busy(struct dyn_event *ev)
 static int __parse_address_spec(const char *spec, unsigned long *addr, int *type,
 				int *len, char **symbol, int *offset, bool is_match);
 
+static inline unsigned long trace_wprobe_orig_addr(struct trace_wprobe *tw)
+{
+#ifdef CONFIG_WPROBE_TRIGGERS
+	return tw->orig_addr;
+#else
+	return tw->addr;
+#endif
+}
+
 static bool trace_wprobe_match_command_head(struct trace_wprobe *tw,
 					    int argc, const char **argv)
 {
@@ -99,7 +136,7 @@ static bool trace_wprobe_match_command_head(struct trace_wprobe *tw,
 		if (!symbol || strcmp(tw->symbol, symbol) != 0 ||
 		    tw->offset != offset)
 			return false;
-	} else if (symbol || tw->addr != addr) {
+	} else if (symbol || trace_wprobe_orig_addr(tw) != addr) {
 		return false;
 	}
 
@@ -226,28 +263,154 @@ static int __register_trace_wprobe(struct trace_wprobe *tw)
 	attr.bp_len = tw->len;
 	attr.bp_type = tw->type;
 
-	tw->bp_event = register_wide_hw_breakpoint(&attr, wprobe_perf_handler, tw);
+	cpus_read_lock();
+	tw->bp_event = register_wide_hw_breakpoint_cpuslocked(&attr,
+							      wprobe_perf_handler,
+							      tw);
 	if (IS_ERR_PCPU(tw->bp_event)) {
 		int ret = PTR_ERR_PCPU(tw->bp_event);
 
 		tw->bp_event = NULL;
+		cpus_read_unlock();
 		return ret;
 	}
 
+	mutex_lock(&wprobe_mutex);
+	list_add(&tw->active_list, &active_wprobes);
+	mutex_unlock(&wprobe_mutex);
+	cpus_read_unlock();
+
 	return 0;
 }
 
 static void __unregister_trace_wprobe(struct trace_wprobe *tw)
 {
+	struct perf_event * __percpu *bp_event;
+	unsigned long flags;
+
 	if (tw->bp_event) {
-		unregister_wide_hw_breakpoint(tw->bp_event);
-		tw->bp_event = NULL;
+		mutex_lock(&wprobe_mutex);
+		list_del_init(&tw->active_list);
+		mutex_unlock(&wprobe_mutex);
+
+		raw_spin_lock_irqsave(&tw->lock, flags);
+		bp_event = tw->bp_event;
+		WRITE_ONCE(tw->bp_event, NULL);
+		raw_spin_unlock_irqrestore(&tw->lock, flags);
+
+		irq_work_sync(&tw->irq_work);
+		cancel_work_sync(&tw->work);
+		atomic_set(&tw->work_pending, 0);
+		unregister_wide_hw_breakpoint(bp_event);
+#ifdef CONFIG_WPROBE_TRIGGERS
+		WRITE_ONCE(tw->addr, tw->orig_addr);
+#endif
+	}
+}
+
+static int wprobe_cpu_online(unsigned int cpu)
+{
+	struct trace_wprobe *tw;
+
+	mutex_lock(&wprobe_mutex);
+	list_for_each_entry(tw, &active_wprobes, active_list) {
+		if (tw->bp_event && !per_cpu(*tw->bp_event, cpu)) {
+			struct perf_event_attr attr;
+			struct perf_event *bp;
+
+			hw_breakpoint_init(&attr);
+			attr.bp_addr = READ_ONCE(tw->addr);
+			attr.bp_len = tw->len;
+			attr.bp_type = tw->type;
+
+			bp = perf_event_create_kernel_counter(&attr, cpu, NULL,
+							      wprobe_perf_handler, tw);
+			if (!IS_ERR(bp))
+				per_cpu(*tw->bp_event, cpu) = bp;
+		}
 	}
+	mutex_unlock(&wprobe_mutex);
+
+	return 0;
+}
+
+static int wprobe_cpu_offline(unsigned int cpu)
+{
+	struct trace_wprobe *tw;
+
+	mutex_lock(&wprobe_mutex);
+	list_for_each_entry(tw, &active_wprobes, active_list) {
+		if (tw->bp_event) {
+			struct perf_event *bp = per_cpu(*tw->bp_event, cpu);
+
+			if (bp) {
+				per_cpu(*tw->bp_event, cpu) = NULL;
+				unregister_hw_breakpoint(bp);
+			}
+		}
+	}
+	mutex_unlock(&wprobe_mutex);
+
+	return 0;
+}
+
+static int trace_wprobe_update_local(struct trace_wprobe *tw, unsigned long addr)
+{
+	struct perf_event * __percpu *pevent;
+	struct perf_event *bp;
+
+	pevent = READ_ONCE(tw->bp_event);
+	if (!pevent)
+		return -EINVAL;
+
+	bp = *this_cpu_ptr(pevent);
+	if (!bp)
+		return -EINVAL;
+
+	if (bp->attr.bp_addr == addr)
+		return 0;
+
+	return modify_local_hw_breakpoint_addr(bp, addr);
+}
+
+static void wprobe_smp_update_func(void *info)
+{
+	struct trace_wprobe *tw = info;
+	unsigned long addr = READ_ONCE(tw->addr);
+
+	if (trace_wprobe_update_local(tw, addr))
+		atomic_inc(&tw->missed);
+}
+
+static void wprobe_work_func(struct work_struct *work)
+{
+	struct trace_wprobe *tw = container_of(work, struct trace_wprobe, work);
+
+	cpus_read_lock();
+	on_each_cpu(wprobe_smp_update_func, tw, true);
+	cpus_read_unlock();
+	/*
+	 * Clear work_pending after all CPUs have updated their local debug
+	 * registers.  A new trigger may now update tw->addr and queue a new
+	 * irq_work.
+	 */
+	atomic_set(&tw->work_pending, 0);
+}
+
+static void wprobe_irq_work_func(struct irq_work *irq_work)
+{
+	struct trace_wprobe *tw = container_of(irq_work, struct trace_wprobe, irq_work);
+
+	schedule_work(&tw->work);
 }
 
 static void free_trace_wprobe(struct trace_wprobe *tw)
 {
 	if (tw) {
+		if (tw->work.func) {
+			irq_work_sync(&tw->irq_work);
+			cancel_work_sync(&tw->work);
+		}
 		trace_probe_cleanup(&tw->tp);
 		kfree(tw->symbol);
 		kfree(tw);
@@ -272,6 +435,13 @@ static struct trace_wprobe *alloc_trace_wprobe(const char *group,
 	if (!tw)
 		return ERR_PTR(-ENOMEM);
 
+	raw_spin_lock_init(&tw->lock);
+	INIT_LIST_HEAD(&tw->active_list);
+	init_irq_work(&tw->irq_work, wprobe_irq_work_func);
+	INIT_WORK(&tw->work, wprobe_work_func);
+	atomic_set(&tw->missed, 0);
+	atomic_set(&tw->work_pending, 0);
+
 	if (symbol) {
 		tw->symbol = kstrdup(symbol, GFP_KERNEL);
 		if (!tw->symbol)
@@ -279,6 +449,9 @@ static struct trace_wprobe *alloc_trace_wprobe(const char *group,
 	}
 	tw->offset = offset;
 	tw->addr = addr;
+#ifdef CONFIG_WPROBE_TRIGGERS
+	tw->orig_addr = addr;
+#endif
 	tw->len = len;
 	tw->type = type;
 
@@ -550,6 +723,11 @@ static bool trace_wprobe_is_valid_addr(unsigned long addr, int len)
 	return true;
 }
 
+#ifdef CONFIG_WPROBE_TRIGGERS
+static u64 wprobe_trigger_clear_target __aligned(8);
+#define WPROBE_DEFAULT_CLEAR_ADDRESS ((unsigned long)&wprobe_trigger_clear_target)
+#endif
+
 static int __parse_address_spec(const char *spec, unsigned long *addr, int *type,
 				int *len, char **symbol, int *offset, bool is_match)
 {
@@ -616,7 +794,13 @@ static int __parse_address_spec(const char *spec, unsigned long *addr, int *type
 		}
 	}
 
+#ifdef CONFIG_WPROBE_TRIGGERS
+	if (strcmp(at + 1, "-1") == 0) {
+		_addr = WPROBE_DEFAULT_CLEAR_ADDRESS;
+	} else if (kstrtoul(at + 1, 0, &_addr) != 0) {
+#else
 	if (kstrtoul(at + 1, 0, &_addr) != 0) {
+#endif
 		char *off_str = strpbrk(at + 1, "+-");
 
 		if (off_str) {
@@ -786,6 +970,7 @@ static int trace_wprobe_release(struct dyn_event *ev)
 static int trace_wprobe_show(struct seq_file *m, struct dyn_event *ev)
 {
 	struct trace_wprobe *tw = to_trace_wprobe(ev);
+	unsigned long addr = trace_wprobe_orig_addr(tw);
 	const char *type_str;
 	int i, len;
 
@@ -814,8 +999,12 @@ static int trace_wprobe_show(struct seq_file *m, struct dyn_event *ev)
 				   tw->offset, len);
 		else
 			seq_printf(m, " %s@%s:%d", type_str, tw->symbol, len);
+#ifdef CONFIG_WPROBE_TRIGGERS
+	} else if (addr == WPROBE_DEFAULT_CLEAR_ADDRESS) {
+		seq_printf(m, " %s@-1:%d", type_str, len);
+#endif
 	} else {
-		seq_printf(m, " %s@0x%lx:%d", type_str, tw->addr, len);
+		seq_printf(m, " %s@0x%lx:%d", type_str, addr, len);
 	}
 
 	for (i = 0; i < tw->tp.nr_args; i++)
@@ -826,9 +1015,717 @@ static int trace_wprobe_show(struct seq_file *m, struct dyn_event *ev)
 	return 0;
 }
 
+static enum cpuhp_state wprobe_hp_state __ro_after_init;
+
 static __init int init_wprobe_trace(void)
 {
-	return dyn_event_register(&trace_wprobe_ops);
+	int ret;
+
+	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "trace/wprobe:online",
+				wprobe_cpu_online, wprobe_cpu_offline);
+	if (ret < 0)
+		return ret;
+
+	wprobe_hp_state = ret;
+
+	ret = dyn_event_register(&trace_wprobe_ops);
+	if (ret)
+		cpuhp_remove_state(wprobe_hp_state);
+
+	return ret;
 }
 fs_initcall(init_wprobe_trace);
 
+#ifdef CONFIG_WPROBE_TRIGGERS
+
+#define SET_WPROBE_STR		"set_wprobe"
+#define CLEAR_WPROBE_STR	"clear_wprobe"
+#define wprobe_trigger_log_err(file, glob, offs, err) \
+	tracing_log_err((file)->tr, "wprobe_trigger", glob, \
+			trace_probe_err_text, TP_ERR_##err, offs)
+
+struct wprobe_trigger_data {
+	struct trace_event_file	*file;
+	struct trace_wprobe	*tw;
+	int			offset;
+	long			adjust;
+	const char		*field;
+	bool			clear;
+};
+
+static DEFINE_PER_CPU(bool, wprobe_trigger_busy);
+
+static bool __wprobe_count_func(struct event_trigger_data *data,
+				unsigned long addr)
+{
+	struct wprobe_trigger_data *wprobe_data = data->private_data;
+	struct trace_wprobe *tw = wprobe_data->tw;
+	unsigned long cur_addr;
+
+	if (atomic_read(&tw->work_pending))
+		return false;
+
+	cur_addr = READ_ONCE(tw->addr);
+
+	if (!wprobe_data->clear) {
+		if (cur_addr != WPROBE_DEFAULT_CLEAR_ADDRESS)
+			return false;
+		if (!trace_wprobe_is_valid_addr(addr, tw->len))
+			return false;
+	} else {
+		if (cur_addr == WPROBE_DEFAULT_CLEAR_ADDRESS)
+			return false;
+		if (wprobe_data->field && cur_addr != addr)
+			return false;
+	}
+
+	return true;
+}
+
+static bool wprobe_count_func(struct event_trigger_data *data,
+			      struct trace_buffer *buffer, void *rec,
+			      struct ring_buffer_event *event)
+{
+	struct wprobe_trigger_data *wprobe_data = data->private_data;
+	struct trace_wprobe *tw = wprobe_data->tw;
+	unsigned long addr = 0;
+
+	if (in_nmi())
+		return false;
+
+	if (this_cpu_read(wprobe_trigger_busy)) {
+		atomic_inc(&tw->missed);
+		return false;
+	}
+
+	if (!data->count)
+		return false;
+
+	if (wprobe_data->field) {
+		if (!rec)
+			return false;
+		addr = *(unsigned long *)((char *)rec + wprobe_data->offset);
+		addr += wprobe_data->adjust;
+	}
+
+	/*
+	 * Pre-check locklessly whether the wprobe can accept this trigger.
+	 * If the probe is already busy, record it as missed and do not invoke
+	 * wprobe_trigger(). Note that data->count is not decremented here;
+	 * it is decremented under tw->lock in wprobe_trigger() to ensure
+	 * count budget is only consumed when the hardware update succeeds.
+	 */
+	if (!__wprobe_count_func(data, addr)) {
+		atomic_inc(&tw->missed);
+		return false;
+	}
+
+	return true;
+}
+
+static void wprobe_trigger(struct event_trigger_data *data,
+			   struct trace_buffer *buffer,  void *rec,
+			   struct ring_buffer_event *event)
+{
+	struct wprobe_trigger_data *wprobe_data = data->private_data;
+	struct trace_wprobe *tw = wprobe_data->tw;
+	unsigned long target_addr, addr = 0, flags;
+	bool queue_work = false;
+
+	if (in_nmi())
+		return;
+
+	if (wprobe_data->field) {
+		if (!rec)
+			return;
+		addr = *(unsigned long *)((char *)rec + wprobe_data->offset);
+		addr += wprobe_data->adjust;
+	}
+
+	/*
+	 * Guard against reentrancy on the local CPU. Nested events can fire
+	 * from inside trace_wprobe_update_local() (e.g., fprobe) or from
+	 * irq_work_queue() (e.g., msr:write_msr on x2APIC) and would
+	 * otherwise self-deadlock on tw->lock.
+	 */
+	local_irq_save(flags);
+	if (__this_cpu_read(wprobe_trigger_busy)) {
+		atomic_inc(&tw->missed);
+		local_irq_restore(flags);
+		return;
+	}
+	__this_cpu_write(wprobe_trigger_busy, true);
+
+	raw_spin_lock(&tw->lock);
+
+	if (!__wprobe_count_func(data, addr)) {
+		atomic_inc(&tw->missed);
+		goto out;
+	}
+
+	/*
+	 * For counted triggers, verify data->count is still available under
+	 * tw->lock to prevent concurrent executions from exceeding the limit.
+	 */
+	if ((data->flags & EVENT_TRIGGER_FL_COUNT) && !data->count)
+		goto out;
+
+	target_addr = wprobe_data->clear ? WPROBE_DEFAULT_CLEAR_ADDRESS : addr;
+
+	/*
+	 * Try updating the hardware breakpoint on the local CPU first.
+	 * If this fails, skip updating tw->addr and do not queue irq_work.
+	 * Note that this wprobe will not be traced until tw_addr is updated.
+	 * (e.g. NMI happens on this CPU.)
+	 */
+	if (trace_wprobe_update_local(tw, target_addr)) {
+		atomic_inc(&tw->missed);
+		goto out;
+	}
+
+	/*
+	 * Decrement data->count here under tw->lock only after the local
+	 * hardware breakpoint has been successfully updated. This avoids:
+	 * 1) Consuming count on trigger attempts that failed/missed.
+	 * 2) Race windows where concurrent CPUs decrement count and underflow
+	 *    to -1 (unlimited).
+	 */
+	if (data->flags & EVENT_TRIGGER_FL_COUNT) {
+		if (data->count > 0)
+			(data->count)--;
+	}
+
+	WRITE_ONCE(tw->addr, target_addr);
+	if (!wprobe_data->clear)
+		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &wprobe_data->file->flags);
+	else
+		set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &wprobe_data->file->flags);
+
+	/*
+	 * For other CPUs, kick irq_work to asynchronously propagate
+	 * the new address after dropping tw->lock.
+	 */
+	if (num_online_cpus() > 1) {
+		atomic_set(&tw->work_pending, 1);
+		queue_work = true;
+	}
+
+out:
+	raw_spin_unlock(&tw->lock);
+	if (queue_work)
+		irq_work_queue(&tw->irq_work);
+	__this_cpu_write(wprobe_trigger_busy, false);
+	local_irq_restore(flags);
+}
+
+static void free_wprobe_trigger_data(struct wprobe_trigger_data *wprobe_data)
+{
+	if (wprobe_data) {
+		kfree(wprobe_data->field);
+		kfree(wprobe_data);
+	}
+}
+
+static void free_private_wprobe_trigger_data(struct event_trigger_data *data)
+{
+	free_wprobe_trigger_data(data->private_data);
+}
+
+static int wprobe_trigger_print(struct seq_file *m,
+			       struct event_trigger_data *data)
+{
+	struct wprobe_trigger_data *wprobe_data = data->private_data;
+	int missed = atomic_read(&wprobe_data->tw->missed);
+
+	if (wprobe_data->clear) {
+		seq_printf(m, "%s:%s", CLEAR_WPROBE_STR,
+			   trace_event_name(wprobe_data->file->event_call));
+		if (wprobe_data->field) {
+			seq_printf(m, ":%s%+ld",
+				   wprobe_data->field, wprobe_data->adjust);
+		}
+	} else {
+		seq_printf(m, "%s:%s:%s%+ld", SET_WPROBE_STR,
+			   trace_event_name(wprobe_data->file->event_call),
+			   wprobe_data->field, wprobe_data->adjust);
+	}
+
+	if (data->count == -1)
+		seq_puts(m, ":unlimited");
+	else
+		seq_printf(m, ":count=%ld", data->count);
+
+	if (data->filter_str)
+		seq_printf(m, " if %s", data->filter_str);
+
+	if (missed)
+		seq_printf(m, " # missed: %d", missed);
+
+	seq_putc(m, '\n');
+
+	return 0;
+}
+
+static struct wprobe_trigger_data *
+wprobe_trigger_alloc(struct trace_wprobe *tw, struct trace_event_file *file,
+		     bool clear)
+{
+	struct wprobe_trigger_data *wprobe_data;
+
+	wprobe_data = kzalloc_obj(*wprobe_data);
+	if (!wprobe_data)
+		return NULL;
+
+	wprobe_data->tw = tw;
+	wprobe_data->clear = clear;
+	wprobe_data->file = file;
+
+	return wprobe_data;
+}
+
+static void wprobe_trigger_free(struct event_trigger_data *data)
+{
+	struct wprobe_trigger_data *wprobe_data = data->private_data;
+	struct trace_wprobe *tw = wprobe_data->tw;
+
+	if (WARN_ON_ONCE(data->ref <= 0))
+		return;
+
+	data->ref--;
+	if (!data->ref) {
+		tw->trigger_ref--;
+		if (tw->trigger_ref > 0) {
+			/*
+			 * Other triggers remain attached to this wprobe, so
+			 * tw->bp_event and the event reference stay alive.
+			 * Batch-free trigger data asynchronously via
+			 * trigger_kthread; free_private_wprobe_trigger_data()
+			 * does not touch tw or file.
+			 */
+			trace_event_enable_disable(wprobe_data->file, 0, 1);
+			trigger_data_free(data);
+			return;
+		}
+
+		/*
+		 * Last trigger on this wprobe: synchronize once so all
+		 * in-flight wprobe_trigger() callbacks exit before tearing
+		 * down tw->bp_event and releasing the dynamic event ref.
+		 */
+		tw->trigger_file = NULL;
+		if (rcu_access_pointer(data->filter) && data->cmd_ops->set_filter)
+			data->cmd_ops->set_filter(NULL, data, NULL);
+		else if (system_state != SYSTEM_BOOTING)
+			tracepoint_synchronize_unregister();
+
+		/* Remove the SOFT_MODE flag */
+		trace_event_enable_disable(wprobe_data->file, 0, 1);
+		trace_event_put_ref(trace_probe_event_call(&tw->tp));
+		free_wprobe_trigger_data(wprobe_data);
+		kfree(data);
+	}
+}
+
+static int wprobe_trigger_cmd_parse(struct event_command *cmd_ops,
+				    struct trace_event_file *file,
+				    char *glob, char *cmd,
+				    char *param_and_filter)
+{
+	/*
+	 * set_wprobe:EVENT:FIELD[+OFFS]
+	 * clear_wprobe:EVENT[:FIELD[+OFFS]]
+	 */
+	struct wprobe_trigger_data *wprobe_data = NULL;
+	struct event_trigger_data *trigger_data = NULL;
+	struct trace_event_file *wprobe_file;
+	struct trace_array *tr = file->tr;
+	char *orig_cmd __free(kfree) = NULL;
+	char *event_str, *field_str, *comment;
+	struct ftrace_event_field *field;
+	struct trace_event_call *event;
+	bool remove, clear = false;
+	struct trace_wprobe *tw;
+	char *param, *filter;
+	int ret;
+
+	remove = event_trigger_check_remove(glob);
+
+	if (!strcmp(cmd, CLEAR_WPROBE_STR))
+		clear = true;
+
+	if (event_trigger_empty_param(param_and_filter)) {
+		wprobe_trigger_log_err(file, glob, strlen(glob), WPROBE_NOT_FOUND);
+		return -EINVAL;
+	}
+
+	/* Recover original trigger string to show the error log correctly. */
+	if (cmd[strlen(cmd)] == '\0' && cmd + strlen(cmd) < param_and_filter) {
+		size_t cmd_len = strlen(cmd);
+
+		cmd[cmd_len] = (cmd + cmd_len == param_and_filter - 1) ? ':' : ' ';
+	}
+	comment = strchr(param_and_filter, '#');
+	if (comment)
+		*comment = '\0';
+
+	orig_cmd = kstrdup(glob, GFP_KERNEL);
+	if (!orig_cmd)
+		return -ENOMEM;
+
+	if (!*param_and_filter) {
+		wprobe_trigger_log_err(file, orig_cmd, param_and_filter - glob,
+				       WPROBE_NOT_FOUND);
+		return -EINVAL;
+	}
+
+	ret = event_trigger_separate_filter(param_and_filter, &param, &filter, true);
+	if (ret)
+		return ret;
+
+	if (file->event_call->flags & TRACE_EVENT_FL_KPROBE) {
+		wprobe_trigger_log_err(file, orig_cmd, 0, WPROBE_ON_KPROBE);
+		return -EOPNOTSUPP;
+	}
+
+	event_str = strsep(&param, ":");
+
+	/* Find target wprobe */
+	tw = find_trace_wprobe(event_str, WPROBE_EVENT_SYSTEM);
+	if (!tw) {
+		wprobe_trigger_log_err(file, orig_cmd, event_str - glob,
+				       WPROBE_NOT_FOUND);
+		return -ENOENT;
+	}
+
+	wprobe_file = find_event_file(tr, WPROBE_EVENT_SYSTEM, event_str);
+	if (!wprobe_file) {
+		wprobe_trigger_log_err(file, orig_cmd, event_str - glob,
+				       WPROBE_NOT_FOUND);
+		return -EINVAL;
+	}
+
+	/*
+	 * Reject attaching triggers to a manually enabled wprobe, or
+	 * sharing one wprobe across different trace instances.
+	 */
+	if (!remove) {
+		if (tw->trigger_ref) {
+			if (tw->trigger_file != wprobe_file) {
+				wprobe_trigger_log_err(file, orig_cmd,
+						       event_str - glob,
+						       WPROBE_BUSY);
+				return -EBUSY;
+			}
+		} else if (trace_probe_is_enabled(&tw->tp)) {
+			wprobe_trigger_log_err(file, orig_cmd,
+					       event_str - glob, WPROBE_BUSY);
+			return -EBUSY;
+		}
+	}
+
+	wprobe_data = wprobe_trigger_alloc(tw, wprobe_file, clear);
+	if (!wprobe_data)
+		return -ENOMEM;
+
+	/* clear_wprobe does not need field, but can have optional field. */
+	if (!clear) {
+		char *offs;
+
+		/* Find target field, which must be equivalent to "void *" */
+		field_str = strsep(&param, ":");
+		if (!field_str) {
+			wprobe_trigger_log_err(file, orig_cmd,
+					       (event_str - glob) + strlen(event_str),
+					       WPROBE_NEED_FIELD);
+			ret = -EINVAL;
+			goto out_free;
+		}
+
+		offs = strpbrk(field_str, "+-");
+		if (offs) {
+			long val;
+
+			if (kstrtol(offs, 0, &val) < 0) {
+				wprobe_trigger_log_err(file, orig_cmd,
+						       offs - glob,
+						       BAD_DEREF_OFFS);
+				ret = -EINVAL;
+				goto out_free;
+			}
+			wprobe_data->adjust = val;
+			*offs = '\0';
+		}
+
+		event = file->event_call;
+		field = trace_find_event_field(event, field_str);
+		if (!field) {
+			wprobe_trigger_log_err(file, orig_cmd, field_str - glob,
+					       NO_EVENT_FIELD);
+			ret = -ENOENT;
+			goto out_free;
+		}
+
+		if (field->size != sizeof(void *)) {
+			wprobe_trigger_log_err(file, orig_cmd, field_str - glob,
+					       WPROBE_BAD_FIELD);
+			ret = -ENOEXEC;
+			goto out_free;
+		}
+		wprobe_data->offset = field->offset;
+		wprobe_data->field = kstrdup(field_str, GFP_KERNEL);
+		if (!wprobe_data->field) {
+			ret = -ENOMEM;
+			goto out_free;
+		}
+	} else if (param && (isalpha(param[0]) || param[0] == '_')) {
+		if (strncmp(param, "count=", 6) != 0 &&
+		    (strcmp(param, "unlimited") != 0 ||
+		     trace_find_event_field(file->event_call, "unlimited"))) {
+			char *offs;
+
+			field_str = strsep(&param, ":");
+			offs = strpbrk(field_str, "+-");
+			if (offs) {
+				long val;
+
+				if (kstrtol(offs, 0, &val) < 0) {
+					wprobe_trigger_log_err(file, orig_cmd,
+							       offs - glob,
+							       BAD_DEREF_OFFS);
+					ret = -EINVAL;
+					goto out_free;
+				}
+				wprobe_data->adjust = val;
+				*offs = '\0';
+			}
+
+			event = file->event_call;
+			field = trace_find_event_field(event, field_str);
+			if (!field) {
+				wprobe_trigger_log_err(file, orig_cmd,
+						       field_str - glob,
+						       NO_EVENT_FIELD);
+				ret = -ENOENT;
+				goto out_free;
+			}
+
+			if (field->size != sizeof(void *)) {
+				wprobe_trigger_log_err(file, orig_cmd,
+						       field_str - glob,
+						       WPROBE_BAD_FIELD);
+				ret = -ENOEXEC;
+				goto out_free;
+			}
+			wprobe_data->offset = field->offset;
+			wprobe_data->field = kstrdup(field_str, GFP_KERNEL);
+			if (!wprobe_data->field) {
+				ret = -ENOMEM;
+				goto out_free;
+			}
+		}
+	}
+
+	if (param) {
+		if (!strcmp(param, "unlimited"))
+			param = NULL;
+		else if (!strncmp(param, "count=", 6))
+			param += 6;
+	}
+
+	trigger_data = trigger_data_alloc(cmd_ops, cmd, param, wprobe_data);
+	if (!trigger_data) {
+		ret = -ENOMEM;
+		goto out_free;
+	}
+
+	trigger_data->private_data_free = free_private_wprobe_trigger_data;
+
+	if (remove) {
+		event_trigger_unregister(cmd_ops, file, glob + 1, trigger_data);
+		free_wprobe_trigger_data(wprobe_data);
+		kfree(trigger_data);
+		return 0;
+	}
+
+	/* Up the trigger_data count to make sure nothing frees it on failure */
+	event_trigger_init(trigger_data);
+
+	ret = event_trigger_parse_num(param, trigger_data);
+	if (ret) {
+		wprobe_trigger_log_err(file, orig_cmd, param - glob, BAD_IMM);
+		goto out_free_trigger;
+	}
+
+	ret = event_trigger_set_filter(cmd_ops, file, filter, trigger_data);
+	if (ret < 0)
+		goto out_free_trigger;
+
+	/*
+	 * Take one dynamic event reference and park tw->addr on the dummy
+	 * clear address when attaching the first trigger to this wprobe.
+	 */
+	if (!tw->trigger_ref) {
+		if (!trace_event_try_get_ref(wprobe_file->event_call)) {
+			ret = -ENODEV;
+			goto out_free_trigger;
+		}
+		WRITE_ONCE(tw->addr, WPROBE_DEFAULT_CLEAR_ADDRESS);
+	}
+
+	ret = trace_event_enable_disable(wprobe_file, 1, 1);
+	if (ret < 0) {
+		if (!tw->trigger_ref)
+			WRITE_ONCE(tw->addr, tw->orig_addr);
+		goto out_put;
+	}
+
+	ret = event_trigger_register(cmd_ops, file, glob, trigger_data);
+	if (ret)
+		goto out_disable;
+
+	if (!tw->trigger_ref)
+		tw->trigger_file = wprobe_file;
+	tw->trigger_ref++;
+
+	/* Balance the event_trigger_init() at registration start */
+	event_trigger_free(trigger_data);
+	return 0;
+
+out_disable:
+	trace_event_enable_disable(wprobe_file, 0, 1);
+	if (!tw->trigger_ref && !trace_probe_is_enabled(&tw->tp))
+		WRITE_ONCE(tw->addr, tw->orig_addr);
+out_put:
+	if (!tw->trigger_ref)
+		trace_event_put_ref(wprobe_file->event_call);
+out_free_trigger:
+	event_trigger_reset_filter(cmd_ops, trigger_data);
+	free_wprobe_trigger_data(wprobe_data);
+	kfree(trigger_data);
+	return ret;
+
+out_free:
+	free_wprobe_trigger_data(wprobe_data);
+	return ret;
+}
+
+/* Return event_trigger_data if there is a trigger which points the same wprobe */
+static struct event_trigger_data *
+wprobe_trigger_find_same(struct event_trigger_data *test,
+			 struct trace_event_file *file)
+{
+	struct wprobe_trigger_data *test_wprobe_data = test->private_data;
+	struct wprobe_trigger_data *wprobe_data;
+	struct event_trigger_data *iter;
+
+	list_for_each_entry(iter, &file->triggers, list) {
+		wprobe_data = iter->private_data;
+		if (!wprobe_data ||
+		    iter->cmd_ops->trigger_type !=
+		    test->cmd_ops->trigger_type)
+			continue;
+		if (wprobe_data->tw == test_wprobe_data->tw &&
+		    wprobe_data->clear == test_wprobe_data->clear)
+			return iter;
+	}
+	return NULL;
+}
+
+static int wprobe_register_trigger(char *glob,
+				   struct event_trigger_data *data,
+				   struct trace_event_file *file)
+{
+	int ret = 0;
+
+	lockdep_assert_held(&event_mutex);
+
+	/* The same wprobe is not accept on the same file (event) */
+	if (wprobe_trigger_find_same(data, file))
+		return -EEXIST;
+
+	if (data->cmd_ops->init) {
+		ret = data->cmd_ops->init(data);
+		if (ret < 0)
+			return ret;
+	}
+
+	list_add_rcu(&data->list, &file->triggers);
+
+	update_cond_flag(file);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		list_del_rcu(&data->list);
+		update_cond_flag(file);
+		tracepoint_synchronize_unregister();
+		if (data->cmd_ops->free)
+			data->cmd_ops->free(data);
+	}
+	return ret;
+}
+
+static void wprobe_unregister_trigger(char *glob,
+				      struct event_trigger_data *test,
+				      struct trace_event_file *file)
+{
+	struct event_trigger_data *data;
+
+	lockdep_assert_held(&event_mutex);
+
+	data = wprobe_trigger_find_same(test, file);
+	if (!data)
+		return;
+
+	list_del_rcu(&data->list);
+	trace_event_trigger_enable_disable(file, 0);
+	update_cond_flag(file);
+	if (data->cmd_ops->free)
+		data->cmd_ops->free(data);
+}
+
+static struct event_command trigger_wprobe_set_cmd = {
+	.name			= SET_WPROBE_STR,
+	.trigger_type		= ETT_EVENT_WPROBE,
+	/* This triggers after when the event is recorded. */
+	.flags			= EVENT_CMD_FL_NEEDS_REC,
+	.parse			= wprobe_trigger_cmd_parse,
+	.reg			= wprobe_register_trigger,
+	.unreg			= wprobe_unregister_trigger,
+	.set_filter		= set_trigger_filter,
+	.trigger		= wprobe_trigger,
+	.count_func		= wprobe_count_func,
+	.print			= wprobe_trigger_print,
+	.init			= event_trigger_init,
+	.free			= wprobe_trigger_free,
+};
+
+static struct event_command trigger_wprobe_clear_cmd = {
+	.name			= CLEAR_WPROBE_STR,
+	.trigger_type		= ETT_EVENT_WPROBE,
+	/* This triggers after when the event is recorded. */
+	.flags			= EVENT_CMD_FL_NEEDS_REC,
+	.parse			= wprobe_trigger_cmd_parse,
+	.reg			= wprobe_register_trigger,
+	.unreg			= wprobe_unregister_trigger,
+	.set_filter		= set_trigger_filter,
+	.trigger		= wprobe_trigger,
+	.count_func		= wprobe_count_func,
+	.print			= wprobe_trigger_print,
+	.init			= event_trigger_init,
+	.free			= wprobe_trigger_free,
+};
+
+static __init int init_trigger_wprobe_cmds(void)
+{
+	int ret;
+
+	ret = register_event_command(&trigger_wprobe_set_cmd);
+	if (WARN_ON(ret < 0))
+		return ret;
+	ret = register_event_command(&trigger_wprobe_clear_cmd);
+	if (WARN_ON(ret < 0))
+		unregister_event_command(&trigger_wprobe_set_cmd);
+
+	return ret;
+}
+fs_initcall(init_trigger_wprobe_cmds);
+#endif /* CONFIG_WPROBE_TRIGGERS */
-- 
2.43.0

