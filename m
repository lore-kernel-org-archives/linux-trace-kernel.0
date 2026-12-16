Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452401;
	b=OiOw3V/B9SS6yfJNvbPOrLG/6whHGNrC/tKofFvFVloHHXmE9EcTA2I0hrEN6l1FqBmP
	 M6lfcEMavRtF3ImHT/26zbTGN7lD20FjOfPwvwxuLq7UFAC+c/hR7vIwTICgzb5UvFULT
	 jVFv09qyYE5rv3mZPYVnL5NEUXUAhRdka32lY0X32mlE257AjhEE8O62xYuRSaX0vlFvq
	 mf9SMvWGrZ0rVXaaLoU1qVBJ9JQ9csSNwVNuwoj4kR/H60IHo57jr7+hvpB8FRxHSKGNF
	 giyPV8wQAuRuygBgH05Ri+9t0PcWUYC6uT+5+nQv5TIxr2yWTTFq+jx5GxCYVJ5gAwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Aouft+QJyFjtipkQqenbAIXzpTW6ZKUHDB7pj0egXhg=;
	b=L4j6mkq7VId1DT+mM6joPqLiQvowBXoxy4XmvpU8K696f0XgCf818WYucWKLi8903z2Z
	 8iB3w6I5whzEw0xViZsm2j2GEW4osvjMQXvmXR2c/sr+9BZzXiXTz00ubdqU1hrvuG7Nm
	 rpPDhV3egq0nH7Lrgvu37ZP/07/nlK/5rI/zQ/TYTBj5bAubJXfdyBu7uboGQNdW5Onso
	 z1CWdCNuBSRiu1Zf424f3aOW/QXfvZ3+GSsPQ+BZUSl/htrRgS9qOKn1ENSDBzBm6tDhE
	 X/kFhdsvYhwSikGfMC6KwQWtzyZp+JfbFvCTaqs6jGqpgFYiVS51TLV7qUbhyuIRknA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDbwXW1z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DACE606A6AF;
	Wed, 16 Dec 2026 20:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDbwXW1z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797452401;
	b=VaINXLE7Nu7/tbVc+ma+R7cKCgXZ9BdIDyQx2EK4qmo2aB1ZGANx+AaZb54ERPttwP1R
	 uo7Y8gYLMmd2hoNjteTrAY/WWPQv1YisrYlwfXeTsTpuw4ZcpSRSF9KW5+2uuilwE6Dtr
	 5emLp/1emjcAtYLLu0zHJ3jgDS9JXKpiMDrFTQikSww+/1uCZ2Xm+r2D6EneuPii0rYKr
	 EdANc0J3DW2DDW7e0jR93dpcquHUTTa/Q2CJAEUuIMzsP6G081atPssQlO31/lHInATUX
	 4f0P0+BZT9gtWbx58x1W929qgoyxmsDv1ZKNfbNHZW83s6aGe3Xl2Kl+D12aMp2LaaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797452401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Aouft+QJyFjtipkQqenbAIXzpTW6ZKUHDB7pj0egXhg=;
	b=f1IdidoNBDlKnzXn2dQ5T+vV+qRpFn1zRoiA0uIxhm7DO1sa4PkiOxrip89erpxB/yrF
	 iRq1HG7Hv/RxFyWRFIHE48DdhQIl4WEduOiHyWCLVoJc1AjAwcmzUzKdpTT8ijzYEPtvw
	 A046qRRbk4udTSkOTEJ6pI0dlmglDqt7ooZZQhPYqq3MlMIdPht4qCIyWNG95HGmgrLSG
	 BinPLuFqBVvdOQ4H01prTj7C3x8eHLR/JEK7JCqvx04d5Z6jLWy9TVAKMJTTIcwyrq15U
	 p179QiReUOkWCmzetRuBKHo3kfx8Dn48PBfTN2U6TkD7jhbthKKsz8NuGBGruyMUIWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A4C711F01566;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452401;
	bh=Aouft+QJyFjtipkQqenbAIXzpTW6ZKUHDB7pj0egXhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aDbwXW1zEPC6Lajm+dqEDBy48T46LgqwYDm3UmdMRiJ9rggDpBo2UK7dAX11A2KDx
	 yOGuNDhddlmto9MRvINJNzLf9pOHTbrYLBGuca082UgSrPois1FCdEkBGM6aSKC/Xq
	 YH77FEpV8PRUuu/SB2JmTH+8s42tQOTaA3BUtcZWWUoADRZdMjoqYsQjiJPTjEahRk
	 tbBCp44y9oGoiWGk5o+md6PslruWf1R7W0Z/mSDbHyzI0P8Aqfx6Od5RcN1BU82iui
	 03hLmUG1aiHi5qYV6mlbTM9iF0F050ORE1KAHh+DdQ+S2SnY33/0ZsvCt4u+AHih5O
	 fqSJ7PYd/4Zyw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D6D7548D0;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 13:19:54 -0700
Subject: [PATCH RFC v3 4/6] tracing: Batch tracepoint updates across mass
 event enable/disable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-tracepoint-batch-v3-4-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
In-Reply-To: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797452396; l=7487;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=D/4DxOQUHvKSeIuE5JwgBLUj3O0H6Ug7b2gexmMu7qs=;
 b=h1v+AA/hbsYLGTxTBFEOBCbUQivxrKDeQZFzA0eT9XtPO7rLSi+N8WrUegHLuD/7P9KUi8eLj
 7nAbxRT8nLPBjqejQsNKCF7DAl+phi9o1cMKGgvxp7wZT5NsOm9GXXH
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

__ftrace_set_clr_event_nolock() enables or disables matching trace
events one at a time, triggering separate static_call and jump_label
text-poke IPI sequences for every tracepoint event (hundreds to
thousands of events on "echo 1 > events/enable" or instance teardown).
tracing_sched_register() and tracing_sched_unregister() likewise
toggle three scheduler tracepoints sequentially.

Use tracepoint_batch while preserving the existing lock order
(event_mutex -> {sched_register_mutex | syscall_trace_lock} ->
tracepoints_mutex):

1. Wrap tracing_sched_register() and tracing_sched_unregister() in
   guard(tracepoint_batch)() under sched_register_mutex.

2. Collect matching trace_event_reg() files in 256-entry chunks inside
   __ftrace_set_clr_event_nolock() (falling back to single-event
   updates if allocation fails), running cmdline/tgid recording
   refcounts and non-tracepoint event callbacks outside
   scoped_guard(tracepoint_batch) so tracepoints_mutex never nests
   above sched_register_mutex or syscall_trace_lock.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 kernel/trace/trace_events.c       | 149 +++++++++++++++++++++++++++++++++++++-
 kernel/trace/trace_sched_switch.c |   4 +
 2 files changed, 151 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1a70..9ef7f3a392fd 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -943,6 +943,128 @@ static int ftrace_event_enable_disable(struct trace_event_file *file,
 	return __ftrace_event_enable_disable(file, enable, 0);
 }
 
+#define EVENT_TP_BATCH_SIZE 256
+
+static int ftrace_event_enable_disable_batch(struct trace_array *tr,
+					     struct trace_event_file **files,
+					     unsigned int nr, int enable)
+{
+	unsigned int i, nr_todo = 0;
+	int ret = 0, eret = 0;
+	bool soft_mode;
+
+	switch (enable) {
+	case 0:
+		for (i = 0; i < nr; i++) {
+			struct trace_event_file *file = files[i];
+			int disable;
+
+			soft_mode = atomic_read(&file->sm_ref) != 0;
+			disable = !soft_mode;
+			if (disable && (file->flags & EVENT_FILE_FL_ENABLED)) {
+				clear_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags);
+				files[nr_todo++] = file;
+			}
+			if (soft_mode)
+				set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+			else
+				clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+		}
+		if (!nr_todo)
+			break;
+
+		scoped_guard(tracepoint_batch) {
+			for (i = 0; i < nr_todo; i++) {
+				struct trace_event_file *file = files[i];
+				struct trace_event_call *call = file->event_call;
+
+				ret = call->class->reg(call, TRACE_REG_UNREGISTER, file);
+				WARN_ON_ONCE(ret);
+			}
+		}
+
+		for (i = 0; i < nr_todo; i++) {
+			struct trace_event_file *file = files[i];
+
+			if (file->flags & EVENT_FILE_FL_RECORDED_CMD) {
+				tracing_stop_cmdline_record();
+				clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
+			}
+			if (file->flags & EVENT_FILE_FL_RECORDED_TGID) {
+				tracing_stop_tgid_record();
+				clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
+			}
+		}
+		ret = 0;
+		break;
+
+	case 1:
+		for (i = 0; i < nr; i++) {
+			struct trace_event_file *file = files[i];
+
+			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+			if (!(file->flags & EVENT_FILE_FL_ENABLED))
+				files[nr_todo++] = file;
+		}
+		if (!nr_todo)
+			break;
+
+		for (i = 0; i < nr_todo; i++) {
+			struct trace_event_file *file = files[i];
+
+			if (tr->trace_flags & TRACE_ITER(RECORD_CMD)) {
+				tracing_start_cmdline_record();
+				set_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
+			}
+			if (tr->trace_flags & TRACE_ITER(RECORD_TGID)) {
+				tracing_start_tgid_record();
+				set_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
+			}
+		}
+
+		scoped_guard(tracepoint_batch) {
+			for (i = 0; i < nr_todo; i++) {
+				struct trace_event_file *file = files[i];
+				struct trace_event_call *call = file->event_call;
+
+				ret = call->class->reg(call, TRACE_REG_REGISTER, file);
+				if (ret) {
+					pr_info("event trace: Could not enable event %s\n",
+						trace_event_name(call));
+					if (!eret)
+						eret = ret;
+					continue;
+				}
+				set_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags);
+				set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
+			}
+		}
+
+		if (eret) {
+			for (i = 0; i < nr_todo; i++) {
+				struct trace_event_file *file = files[i];
+
+				if (file->flags & EVENT_FILE_FL_ENABLED)
+					continue;
+				if (file->flags & EVENT_FILE_FL_RECORDED_CMD) {
+					tracing_stop_cmdline_record();
+					clear_bit(EVENT_FILE_FL_RECORDED_CMD_BIT, &file->flags);
+				}
+				if (file->flags & EVENT_FILE_FL_RECORDED_TGID) {
+					tracing_stop_tgid_record();
+					clear_bit(EVENT_FILE_FL_RECORDED_TGID_BIT, &file->flags);
+				}
+			}
+			ret = eret;
+		} else {
+			ret = 0;
+		}
+		break;
+	}
+
+	return ret;
+}
+
 #ifdef CONFIG_MODULES
 struct event_mod_load {
 	struct list_head	list;
@@ -1371,12 +1493,16 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 			      const char *mod, char *filter)
 {
 	struct trace_event_file *file;
+	struct trace_event_file **batch __free(kfree) = NULL;
 	struct trace_event_call *call;
 	char *module __free(kfree) = NULL;
 	const char *name;
+	unsigned int nr_batch = 0;
 	int ret = -EINVAL;
 	int eret = 0;
 
+	batch = kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
+
 	if (mod) {
 		char *p;
 
@@ -1421,8 +1547,20 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 		if (filter)
 			ret = apply_event_filter(file, filter);
 
-		if (!filter || !ret)
-			ret = ftrace_event_enable_disable(file, set);
+		if (!filter || !ret) {
+			if (batch && call->class->reg == trace_event_reg) {
+				batch[nr_batch++] = file;
+				if (nr_batch == EVENT_TP_BATCH_SIZE) {
+					ret = ftrace_event_enable_disable_batch(tr, batch,
+										nr_batch, set);
+					nr_batch = 0;
+				} else {
+					ret = 0;
+				}
+			} else {
+				ret = ftrace_event_enable_disable(file, set);
+			}
+		}
 
 		/*
 		 * Save the first error and return that. Some events
@@ -1435,6 +1573,13 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 		ret = eret;
 	}
 
+	if (nr_batch) {
+		ret = ftrace_event_enable_disable_batch(tr, batch, nr_batch, set);
+		if (ret && !eret)
+			eret = ret;
+		ret = eret;
+	}
+
 	/*
 	 * If this is a module setting and nothing was found,
 	 * check if the module was loaded. If it wasn't cache it.
diff --git a/kernel/trace/trace_sched_switch.c b/kernel/trace/trace_sched_switch.c
index 1bd351c1fbfb..c1ca71797dd9 100644
--- a/kernel/trace/trace_sched_switch.c
+++ b/kernel/trace/trace_sched_switch.c
@@ -53,6 +53,8 @@ static int tracing_sched_register(void)
 {
 	int ret;
 
+	guard(tracepoint_batch)();
+
 	ret = register_trace_sched_wakeup(probe_sched_wakeup, NULL);
 	if (ret) {
 		pr_info("wakeup trace: Couldn't activate tracepoint"
@@ -84,6 +86,8 @@ static int tracing_sched_register(void)
 
 static void tracing_sched_unregister(void)
 {
+	guard(tracepoint_batch)();
+
 	unregister_trace_sched_switch(probe_sched_switch, NULL);
 	unregister_trace_sched_wakeup_new(probe_sched_wakeup, NULL);
 	unregister_trace_sched_wakeup(probe_sched_wakeup, NULL);

-- 
2.56.1


