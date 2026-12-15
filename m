Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359656;
	b=jrfLSJamdNVYkKylylp9HswDhGcbrV+4Q+tb+APSfSHBaGE0KvZvTcgwWhrE5eg8aYE0
	 loV8OdqNbx+00vfj9jHhA1Exa/5lmedbNnXxSGn+xCAoN9u8amkZrkYPrBFqX3lVaWtvb
	 slwS3+b/oWeAaWe72oIDs7VGrhboMrGxI3papN+J4ZHKsmq9ZBAs7msts+wdWy7sMhFcT
	 vHJ6Q5UXxStaRm43oy50QKpbVBiS/vUKM8nGi2NUD9hA35DJe/J2GbmDubqfhBL3p0XIP
	 d4TEhnFUSjQ8aswHIqwgw9XcuNMjfrLfz5FW4tEObbUrdqRvtQ0E+zqYavnwHfl29wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iTwqTJg/Akc8C1Yytsxzm3VhyOL1Eymm1IECjSrWh+I=;
	b=kzv8j7DQlB7tanKK3MGMneAj5n1uuyO9m27ijLzmA4xW6eRNCzxQrKwHmgPl85PlKCEH
	 UnQuBYldKO1aejrKdWS68WCWer8ZpYMYrkrDRpMvk4HwD+xu0H9ErJNu/aIC72xhw7iUf
	 qXYi/dKzMMbLWgQIUfoUTbgDBK3yg8vQATX9qZX2ChsSyjmTdbfiPg6iNkBNmmrpArEEC
	 F7iF7UsDKL0+KZeVysm+HvRQ9ZyHWs5sChBpc+VxpP6ky4nniBdaNVh/QJ8lw0rgQsPfa
	 nHA09Lx4m+W9arah+A8hDw1973D7GRLYr+Rpa6ItlJVsgs0WJ2sLNyRNTNfpnqenmTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH2Ok9Z2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352A4606A329;
	Tue, 15 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QH2Ok9Z2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797359655;
	b=NMdRGlgf9Y2RLDY29bLdVmaaRlj6S31F595J4Th/Ohc2alLOhQUh62K50n0qTO6K2o3K
	 e8TFwrrRTribl4cnEHqExkCy6IqO+SDDUGj6E0nB5i3l8ln9sMmhj6CUYN5cwZ+M0gW6c
	 zRu/W1Qt9RxkPp54SA+bvfECmU6nYftDUmENuVUp/t64/0Ok0AePcGminyicDY9UdzDWy
	 yvbqG/Z5ITMNA4PNhcKOQ4HHEZdM8mwHBFYffIgGeAbQtXc6q+S1EiEp8aHRorZwQwHH/
	 wbu29oiJJXgJ9mgEb9fzvrmf8jHkqUDT5HK+qYxyjA2iZ4Pwx4SZw3Cf88cEHURO8xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iTwqTJg/Akc8C1Yytsxzm3VhyOL1Eymm1IECjSrWh+I=;
	b=VkRA1CvLe7R3WFszmvR93/U4HFxrkDiAqJNRuTGAdpixPH6cUKixfvyp3eble4oTuLlL
	 CAS4FnQtuyed0sy8hgXjfZQwz89tPRM0JouT9v/XlUADzJpojXkobBtkNyI8Rq9Y7Gquw
	 HhutBNK1W4LzCQgM2DoAUleCYPDYjDXG0IVsOgAooHUXa3kXL+nZt5MAoSd2KkEH1/lcV
	 j4Zgdp7k6102sgJNf6bbpQam7UOyV3w+raf/ml+KWKfbz6YzAa5Oj7h9/I4MtCCZO6xOV
	 wUN0hYgnHWkZd0eaC36CV8NFTmhWCamGm/QVuXTVxOW6gZ1jQTT/qWqzN97qQhXmadQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F5CB1F01564;
	Tue, 15 Dec 2026 18:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359655;
	bh=iTwqTJg/Akc8C1Yytsxzm3VhyOL1Eymm1IECjSrWh+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QH2Ok9Z2SgC7OxeYr2BmJDsxWVlBzcfmcSF8aFnTtwIYgTzeN/1sMfevXEQnGIjxU
	 MCKsSg182EUtlm3k6+c2jfNUPQ5o6VtGMS1yLqG2dKmubBd68z97zG1HPCKL19UM56
	 sc0IObpu/shQzHzpPrDHsh68c1VrtBhnZwd2LRBOnWRX6j6EWwe5uIw19zS9iTHs7L
	 rd5vRJNydvbvabT+u0ZIUtCW4GD3m49H312T6UZsB9w+3m3sQGUSzP1Xc5mDMo0Spb
	 W7ZP3g3R7195geDfh+2JFapyrl3Zs6TJ0QDoGS9c64chuNXacITmb3sG697YRYQuET
	 lC0Vd+t7NZEEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F68A542E0;
	Tue, 15 Dec 2026 18:34:14 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:34:04 -0700
Subject: [PATCH RFC v2 5/6] tracing: Batch tracepoint updates in
 ftrace_clear_events()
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
Message-Id: <20261215-tracepoint-batch-v2-5-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797359651; l=4596;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=3jbV0aS0mxrE+QiLdvES4BsacxesRcQvRpcTaWuEIMs=;
 b=TZr3AtcAXNMaNyH0i/QSwj77ue01k04Gi9JVbma7P/fUSsCqNLl7mLWmfGY1HwjTxCIF+Kp/e
 eudMXQE4yNVBMTaRdaetzIhOyRtKZeQqdyKoBOVb35sf9v8qa9AA+hC
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Truncating set_event (such as "echo > set_event") invokes
ftrace_clear_events() on open, which walks the trace array's event list
and disables every event one at a time. When many events are armed,
this triggers per-event static_call and jump_label text-poke IPIs
even though mass enable/disable via events/enable is already batched.

On a 4-CPU virtme-ng VM with 1,533 events enabled, truncating set_event
drops from 14,638 CAL IPIs (29,539 on master) to 413 CAL IPIs, and
ftracetest's toplevel-enable.tc drops from 63,477 to 6,553 CAL IPIs.

Move the 256-entry queue/flush/fallback logic out of
__ftrace_set_clr_event_nolock() into a shared ftrace_event_batch_add()
helper that filters no-ops and updates soft-disabled state before
queueing, and use it in ftrace_clear_events() with the batch array
allocated before taking event_mutex.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 kernel/trace/trace_events.c | 68 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 9ef7f3a392fd..e9b172f716d7 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1065,6 +1065,42 @@ static int ftrace_event_enable_disable_batch(struct trace_array *tr,
 	return ret;
 }
 
+static int ftrace_event_batch_add(struct trace_array *tr,
+				  struct trace_event_file **batch,
+				  unsigned int *nr_batch,
+				  struct trace_event_file *file, int set)
+{
+	struct trace_event_call *call = file->event_call;
+
+	if (!batch || !call->class || call->class->reg != trace_event_reg)
+		return ftrace_event_enable_disable(file, set);
+
+	if (!set) {
+		bool soft_mode = atomic_read(&file->sm_ref) != 0;
+
+		if (soft_mode) {
+			set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+			return 0;
+		}
+		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+		if (!(file->flags & EVENT_FILE_FL_ENABLED))
+			return 0;
+	} else {
+		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+		if (file->flags & EVENT_FILE_FL_ENABLED)
+			return 0;
+	}
+
+	batch[(*nr_batch)++] = file;
+	if (*nr_batch == EVENT_TP_BATCH_SIZE) {
+		int ret = ftrace_event_enable_disable_batch(tr, batch,
+							    *nr_batch, set);
+		*nr_batch = 0;
+		return ret;
+	}
+	return 0;
+}
+
 #ifdef CONFIG_MODULES
 struct event_mod_load {
 	struct list_head	list;
@@ -1189,12 +1225,16 @@ static int cache_mod(struct trace_array *tr, const char *mod, int set,
 
 static void ftrace_clear_events(struct trace_array *tr)
 {
+	struct trace_event_file **batch __free(kfree) =
+		kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 	struct trace_event_file *file;
+	unsigned int nr_batch = 0;
 
 	mutex_lock(&event_mutex);
-	list_for_each_entry(file, &tr->events, list) {
-		ftrace_event_enable_disable(file, 0);
-	}
+	list_for_each_entry(file, &tr->events, list)
+		ftrace_event_batch_add(tr, batch, &nr_batch, file, 0);
+	if (nr_batch)
+		ftrace_event_enable_disable_batch(tr, batch, nr_batch, 0);
 	clear_mod_events(tr);
 	mutex_unlock(&event_mutex);
 }
@@ -1493,7 +1533,8 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 			      const char *mod, char *filter)
 {
 	struct trace_event_file *file;
-	struct trace_event_file **batch __free(kfree) = NULL;
+	struct trace_event_file **batch __free(kfree) =
+		kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 	struct trace_event_call *call;
 	char *module __free(kfree) = NULL;
 	const char *name;
@@ -1501,8 +1542,6 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 	int ret = -EINVAL;
 	int eret = 0;
 
-	batch = kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
-
 	if (mod) {
 		char *p;
 
@@ -1547,20 +1586,9 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 		if (filter)
 			ret = apply_event_filter(file, filter);
 
-		if (!filter || !ret) {
-			if (batch && call->class->reg == trace_event_reg) {
-				batch[nr_batch++] = file;
-				if (nr_batch == EVENT_TP_BATCH_SIZE) {
-					ret = ftrace_event_enable_disable_batch(tr, batch,
-										nr_batch, set);
-					nr_batch = 0;
-				} else {
-					ret = 0;
-				}
-			} else {
-				ret = ftrace_event_enable_disable(file, set);
-			}
-		}
+		if (!filter || !ret)
+			ret = ftrace_event_batch_add(tr, batch, &nr_batch,
+						     file, set);
 
 		/*
 		 * Save the first error and return that. Some events

-- 
2.56.1


