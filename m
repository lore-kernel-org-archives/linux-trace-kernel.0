Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787515;
	b=a1rN42/ECXNAjbBgiL6+v6S0Ss0KpESUCaXFUx53kQgp+psKWuTExK21WHaisrJ2V7fa
	 bA4THDGTSV2aI5vHqnAZhN3o3VQ8rTXLuAYKfyGpBMCg0qc+F5GRBmGopsstD3AxnIruX
	 RSspYg+zkFV4MI6d+MPhY7PjsOI2XpMWb2gL/CsEoPlIF/v8F3q+QMqocwni4aQidNvnB
	 LHnrWTZIYmvyRjAiQLAq47eeSwjn52tnCZKHFcpPrJcrSjDFwTFO3f0MkqAnrjF0OGZZS
	 VprdvsSkuJoydUXNBIGU/alHUzF5h1nzo+lUU+Hgz8AAI4cewLuiUpjS594KFpR3Ldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NwkG9BXg2r6hbDPYFDyFqUBoqywxr4+0qcmNcMDTRVM=;
	b=47TILVE1vRAlOI+QlIWkqsMH3ofELwHqG+y3mmXlM9GTk9K+DrzzQrq2RpECt/l9pWa6
	 k4n2Sr0Si+0ykK868zJR/h43ZYUJaATUnqWeIr9pa52G57fOK4nyspcShb3wVYkyobrRV
	 raSmKY/eH7uvl8sE3ILAO4Ug8VVEwD87hNfGjJpTNhRA+4/XWzOaNr8YH/yzn/xb7bmR7
	 +6WAujtQa3uQVhchjxi2cfqzFG7kCtl+v9Xq4799wWKsVYa1tOnSduxyhQb3EtYKF3FKn
	 pQi81ztSn7gILEGn0j/78nSyj6UOKvqe83qLzT7aHr0IO0j7zfcw6QNIQK8eVCm3rCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YyHmqZNW;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26229606A320
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26229606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YyHmqZNW
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so128129f8f.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:38:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796787513; x=1797392313; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwkG9BXg2r6hbDPYFDyFqUBoqywxr4+0qcmNcMDTRVM=;
        b=YyHmqZNWbQVc1RLVjZUxL5oP95dE7nLWv8izDfEN11iDRBfvupyboAmTuH3toOayVA
         DHHCxJe/az7Z27ECKppjWU+iU9AB7zRW7baX1QCU7lYw19Z0hOu3+dDB03trhF6SfuSC
         HDbmk9mO6GNqF1UBtA255iOTfDNhBatSW3HQZhQSnGLdiqut174ES2UALnQFyhx2JMGg
         b2HiLKTr1Wf4qBpOXIvQpXdwfCg3bQB6P+6XZJqicuRHVMS/g6PJe9TJv472qcLakFQT
         tyxMrUSYviku8jb085QYqGmxCaPSCwmAeEoOEzCXpBESiLTougCugukiB/pDaepGz9IS
         pmeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787513; x=1797392313;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwkG9BXg2r6hbDPYFDyFqUBoqywxr4+0qcmNcMDTRVM=;
        b=L+aIy4htDLwGdgfTU3w1qEiHW97DqHx5PGz24ds+7JK6IWP+2gbvV+BDsBB4n/bLLN
         s9HJaDmRW7xsjsL0EdCYiaEsZxx6p+upwu2UlV/rfK9rdPgUmL3NiJpJ3tav44NpQxu1
         cluzCnkDFnz7swlLUIevlidkMI5mO9UFhfZQTiyh9zNLcPGKazYyFaHNqw8DvbwZX0ci
         gA2cTAqpUipQbuzkhBzuZM1+sTpFUit0vhcIUVoOYFYPLUV3bnKy1uZQZS4j+dc8OOHJ
         feiWVaGYvr50DK3rFkwKfUXBTQj1yKPbkeEPLzYgSuz0In+tNT+TXndlbiG5QWOdSQsC
         r9Ew==
X-Forwarded-Encrypted: i=1; AL+hErHa8h2ikqnYsjL53BT2OuhPPug7SYnya3PtWoyyVSF2hlCew57EzjlUfTpHCGi9fkma7Un7HdOYfQsZIvQjv0PL9nc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/z6rHxfJIBzTFioPp73Jvk+g/bu0O8x91jiQxpw9wZUqI2HfT
	QJlasm0s6OyV9GcqvS9RBwvQw1z1TI27sEuYIDTxgAiKHqqgfTAshn9oC7AwnJtmgaBP31SFJw=
	=
X-Received: from wrme16.prod.google.com ([2002:adf:e390:0:b0:4a6:3bea:7832])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:4e14:b0:4bc:5e8:80ed
 with SMTP id 5b1f17b1804b1-4bc0ed341b4mr24777655e9.25.1796787513318; Tue, 08
 Dec 2026 19:38:33 -0800 (PST)
Date: Wed,  9 Dec 2026 03:38:27 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261209033827.942587-1-dmnk@google.com>
Subject: [PATCH v4] tracing: Bound synthetic event dynamic string and stack
 stores to reserved size
From: Dominik Maier <dmnk@google.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Tom Zanussi <zanussi@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Synthetic events measure dynamic string and stack fields before
reserving ring-buffer space, then copy from unlocked histogram variables
without re-checking the reserved size.

If another CPU stores a longer string or deeper stack trace before the
copy runs, trace_string() and trace_stack() write past the reserved
entry and corrupt adjacent kernel memory. Truncated or empty dynamic
fields can also cause out-of-bounds reads when formatting or keying
events.

Reserve at least one NUL byte per dynamic string, bound string and stack
copies to the remaining budget while NUL-terminating every string, and
guard empty fields and stack depth in readers.

Fixes: bd82631d7ccd ("tracing: Add support for dynamic strings to synthetic events")
Fixes: 00cf3d672a9d ("tracing: Allow synthetic events to pass around stacktraces")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v4:
- Add local str_len = str_item >> 16 in hist_field_dynstring() and
  hist_field_stack() (Steven Rostedt).
- Return -ENOTSUPP for is_stack fields in synth_event_trace() and
  synth_event_trace_array(), matching synth_event_trace_start()
  (Sashiko, Steven Rostedt).
- v3: https://lore.kernel.org/linux-trace-kernel/20261203020420.3573008-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST); compile-tested on
mainline (v3 also verified in QEMU/KVM with KASAN and lockdep).

 kernel/trace/trace_events_hist.c  |  12 ++-
 kernel/trace/trace_events_synth.c | 145 +++++++++++++++++++++---------
 kernel/trace/trace_synth.h        |   1 +
 3 files changed, 115 insertions(+), 43 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 1aae7d7c6dc5..c3fea8d63097 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -249,8 +249,12 @@ static u64 hist_field_dynstring(struct hist_field *hist_field,
 {
 	u32 str_item = *(u32 *)(event + hist_field->field->offset);
 	int str_loc = str_item & 0xffff;
+	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
 
+	if (!str_len)
+		return (u64)(unsigned long)"";
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -4379,10 +4383,15 @@ static u64 hist_field_stack(struct hist_field *hist_field,
 			    struct ring_buffer_event *rbe,
 			    void *event)
 {
+	static const unsigned long empty_stack;
 	u32 str_item = *(u32 *)(event + hist_field->field->offset);
 	int str_loc = str_item & 0xffff;
+	int str_len = str_item >> 16;
 	char *addr = (char *)(event + str_loc);
 
+	if (str_len < sizeof(unsigned long))
+		return (u64)(unsigned long)&empty_stack;
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -5446,7 +5455,8 @@ static void event_hist_trigger(struct event_trigger_data *data,
 
 				field_contents = hist_fn_call(key_field, elt, buffer, rbe, rec);
 				stack = (unsigned long *)(long)field_contents;
-				n_entries = *stack;
+				n_entries = min_t(unsigned long, *stack,
+						  HIST_STACKTRACE_DEPTH);
 				memcpy(entries, ++stack, n_entries * sizeof(unsigned long));
 			} else {
 				stack_trace_save(entries, HIST_STACKTRACE_DEPTH,
diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..5c96d0e3360e 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -376,7 +376,8 @@ static enum print_line_t print_synth_event(struct trace_iterator *iter,
 				union trace_synth_field *data = &entry->fields[n_u64];
 
 				trace_seq_printf(s, print_fmt, se->fields[i]->name,
-						 (char *)entry + data->as_dynamic.offset,
+						 data->as_dynamic.len ?
+						 (char *)entry + data->as_dynamic.offset : "",
 						 i == se->n_fields - 1 ? "" : " ");
 				n_u64++;
 			} else {
@@ -424,11 +425,31 @@ static struct trace_event_functions synth_event_funcs = {
 	.trace		= print_synth_event
 };
 
+static __always_inline unsigned int synth_stack_size(const long *stack)
+{
+	unsigned long n_entries;
+
+	if (!stack)
+		return 0;
+
+	n_entries = min_t(unsigned long,
+			  READ_ONCE(*(const unsigned long *)stack),
+			  HIST_STACKTRACE_DEPTH);
+	return (n_entries + 1) * sizeof(unsigned long);
+}
+
+static __always_inline unsigned int synth_dyn_budget(unsigned int maxlen,
+						     unsigned int rem_strings)
+{
+	return maxlen > rem_strings ? maxlen - rem_strings : 0;
+}
+
 static unsigned int trace_string(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 char *str_val,
 				 bool is_dynamic,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	unsigned int len = 0;
@@ -437,12 +458,20 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 
 	if (is_dynamic) {
 		union trace_synth_field *data = &entry->fields[*n_u64];
-
-		len = fetch_store_strlen((unsigned long)str_val);
-		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
-		data->as_dynamic.len = len;
-
-		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
+		unsigned int offset;
+
+		offset = struct_size(entry, fields, event->n_u64) + data_size;
+		data->as_dynamic.offset = offset;
+		data->as_dynamic.len = min_t(unsigned int, maxlen, MAX_STRING_SIZE);
+
+		ret = fetch_store_string((unsigned long)str_val, data, entry);
+		if (ret > 0) {
+			len = ret;
+		} else if (maxlen) {
+			*((char *)entry + offset) = '\0';
+			data->as_dynamic.len = 1;
+			len = 1;
+		}
 
 		(*n_u64)++;
 	} else {
@@ -468,6 +497,7 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 long *stack,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	union trace_synth_field *data = &entry->fields[*n_u64];
@@ -478,16 +508,18 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
 	data_offset = struct_size(entry, fields, event->n_u64);
 	data_offset += data_size;
 
-	for (len = 0; len < HIST_STACKTRACE_DEPTH; len++) {
-		if (!stack[len])
-			break;
-	}
-
-	len *= sizeof(long);
+	len = min_t(unsigned int, synth_stack_size(stack),
+		    rounddown(maxlen, sizeof(long)));
 
 	/* Find the dynamic section to copy the stack into. */
 	data_loc = (void *)entry + data_offset;
-	memcpy(data_loc, stack, len);
+	if (len) {
+		unsigned long n_entries = len / sizeof(long) - 1;
+
+		memcpy(data_loc, &n_entries, sizeof(n_entries));
+		memcpy(data_loc + sizeof(n_entries), stack + 1,
+		       len - sizeof(n_entries));
+	}
 
 	/* Fill in the field that holds the offset/len combo */
 
@@ -516,13 +548,10 @@ static __always_inline int get_field_size(struct synth_event *event,
 		val_idx = var_ref_idx[field_pos];
 		str_val = (char *)(long)var_ref_vals[val_idx];
 
-		if (event->dynamic_fields[i]->is_stack) {
-			/* reserve one extra element for size */
-			len = *((unsigned long *)str_val) + 1;
-			len *= sizeof(unsigned long);
-		} else {
-			len = fetch_store_strlen((unsigned long)str_val);
-		}
+		if (event->dynamic_fields[i]->is_stack)
+			len = synth_stack_size((const long *)str_val);
+		else
+			len = max(fetch_store_strlen((unsigned long)str_val), 1);
 
 		fields_size += len;
 	}
@@ -532,28 +561,39 @@ static __always_inline int get_field_size(struct synth_event *event,
 static __always_inline void write_synth_entry(struct synth_event *event,
 					      struct synth_trace_event *entry,
 					      u64 *var_ref_vals,
-					      unsigned int *var_ref_idx)
+					      unsigned int *var_ref_idx,
+					      unsigned int fields_size)
 {
-	int data_size = 0;
+	unsigned int fixed_size = event->n_u64 * sizeof(u64);
+	unsigned int maxlen = fields_size > fixed_size ? fields_size - fixed_size : 0;
+	unsigned int rem_strings = event->n_dynamic_strings;
+	unsigned int data_size = 0;
+	unsigned int len;
 	int i, n_u64;
 	int val_idx;
-	int len;
 
 	for (i = 0, n_u64 = 0; i < event->n_fields; i++) {
 		val_idx = var_ref_idx[i];
 		if (event->fields[i]->is_string) {
 			char *str_val = (char *)(long)var_ref_vals[val_idx];
+			unsigned int str_max = 0;
+
+			if (event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(entry, event, str_val,
 					   event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else if (event->fields[i]->is_stack) {
 			long *stack = (long *)(long)var_ref_vals[val_idx];
 
-			len = trace_stack(entry, event, stack,
-					   data_size, &n_u64);
+			len = trace_stack(entry, event, stack, data_size,
+					  synth_dyn_budget(maxlen, rem_strings),
+					  &n_u64);
 			data_size += len;
+			maxlen -= len;
 		} else {
 			struct synth_field *field = event->fields[i];
 			u64 val = var_ref_vals[val_idx];
@@ -610,7 +650,7 @@ static void trace_event_raw_event_synth(void *__data,
 	if (!entry)
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	trace_event_buffer_commit(&fbuffer);
 }
@@ -645,7 +685,7 @@ static void perf_event_raw_event_synth(void *__data,
 	if (unlikely(!entry))
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	perf_fetch_caller_regs(regs);
 
@@ -1072,9 +1112,13 @@ static struct synth_event *alloc_synth_event(const char *name, int n_fields,
 		goto out;
 	}
 
-	for (i = 0; i < n_fields; i++)
-		if (fields[i]->is_dynamic)
+	for (i = 0; i < n_fields; i++) {
+		if (fields[i]->is_dynamic) {
 			n_dynamic_fields++;
+			if (fields[i]->is_string)
+				event->n_dynamic_strings++;
+		}
+	}
 
 	if (n_dynamic_fields) {
 		event->dynamic_fields = kzalloc_objs(*event->dynamic_fields,
@@ -1820,7 +1864,7 @@ __synth_event_trace_end(struct synth_event_trace_state *trace_state)
  */
 int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 {
-	unsigned int i, n_u64, len, data_size = 0;
+	unsigned int i, n_u64, len, maxlen, rem_strings, data_size = 0;
 	struct synth_event_trace_state state;
 	va_list args;
 	int ret;
@@ -1838,12 +1882,13 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 		for (i = 0; i < state.event->n_fields; i++) {
 			u64 val = va_arg(args, u64);
 
-			if (state.event->fields[i]->is_string &&
-			    state.event->fields[i]->is_dynamic) {
-				char *str_val = (char *)(long)val;
-
-				data_size += strlen(str_val) + 1;
+			if (state.event->fields[i]->is_stack) {
+				va_end(args);
+				return -ENOTSUPP;
 			}
+			if (state.event->fields[i]->is_string &&
+			    state.event->fields[i]->is_dynamic)
+				data_size += max(fetch_store_strlen((unsigned long)val), 1);
 		}
 
 		va_end(args);
@@ -1858,6 +1903,8 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 		goto out;
 	}
 
+	maxlen = data_size;
+	rem_strings = state.event->n_dynamic_strings;
 	data_size = 0;
 
 	va_start(args, n_vals);
@@ -1868,11 +1915,16 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 
 		if (state.event->fields[i]->is_string) {
 			char *str_val = (char *)(long)val;
+			unsigned int str_max = 0;
+
+			if (state.event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 
@@ -1925,7 +1977,7 @@ EXPORT_SYMBOL_GPL(synth_event_trace);
 int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 			    unsigned int n_vals)
 {
-	unsigned int i, n_u64, field_pos, len, data_size = 0;
+	unsigned int i, n_u64, field_pos, len, maxlen, rem_strings, data_size = 0;
 	struct synth_event_trace_state state;
 	char *str_val;
 	int ret;
@@ -1939,10 +1991,12 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 
 	if (state.event->n_dynamic_fields) {
 		for (i = 0; i < state.event->n_dynamic_fields; i++) {
+			if (state.event->dynamic_fields[i]->is_stack)
+				return -ENOTSUPP;
+
 			field_pos = state.event->dynamic_fields[i]->field_pos;
 			str_val = (char *)(long)vals[field_pos];
-			len = strlen(str_val) + 1;
-			data_size += len;
+			data_size += max(fetch_store_strlen((unsigned long)str_val), 1);
 		}
 	}
 
@@ -1955,16 +2009,23 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 		goto out;
 	}
 
+	maxlen = data_size;
+	rem_strings = state.event->n_dynamic_strings;
 	data_size = 0;
 
 	for (i = 0, n_u64 = 0; i < state.event->n_fields; i++) {
 		if (state.event->fields[i]->is_string) {
 			char *str_val = (char *)(long)vals[i];
+			unsigned int str_max = 0;
+
+			if (state.event->fields[i]->is_dynamic)
+				str_max = synth_dyn_budget(maxlen, --rem_strings);
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, str_max, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 			u64 val = vals[i];
diff --git a/kernel/trace/trace_synth.h b/kernel/trace/trace_synth.h
index d4ebf01b7049..bf40742f069a 100644
--- a/kernel/trace/trace_synth.h
+++ b/kernel/trace/trace_synth.h
@@ -29,6 +29,7 @@ struct synth_event {
 	unsigned int				n_fields;
 	struct synth_field			**dynamic_fields;
 	unsigned int				n_dynamic_fields;
+	unsigned int				n_dynamic_strings;
 	unsigned int				n_u64;
 	struct trace_event_class		class;
 	struct trace_event_call			call;

base-commit: 7f20c69bb32d25ae2b8219518502c0d5fd7f5984
-- 
2.56.1.987.g2ec0ab4260-goog

