Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054657;
	b=eFWpYvx34sGV/IRC4jgBYX8SvuHWBAKmFg7SoEKVAGkRqEA15VEACETv4COc5D9C+mOC
	 eN8kzHDdYU9FDkCi944Glu54B2TvDxhErY8iuvyGo+OkPA2PVc4ibd7gQIyJCBI1/bgnp
	 XdlK24n09Dt2ir9gJaoJh6nnJExGfNArrp615kc0dPZ8Y4jnIbPvc0Div4t/gELorFNaB
	 hr1ekIVoVWVltkjbY/112k6cI+oo5WgcYnkoiMrVLmLX4GT8tYjH4si3veOdlcRTSgEsV
	 VzpiIvZsa3eCEVtzsWplVW+ElBvle/LlOeM3AKohRWZi36bxMXe13ohqvdO9Ie5xkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KhR3y1SN1E/+bSKESRO/GAzp6p/IlAHQhAVI1+ZMYvk=;
	b=AW6XHUsdqI9H54M0Y8873y+9NcmSLyc1VXDd2UJJC/o3XV+EecLllq//wzWIIiOdVz3q
	 v2t1e+ivSt4FpTpgERGB2MVz7/FsQ/UyKrGvpaZ1/4fix+Ihg/NhM/YUYX0ogFsBzd4E5
	 xrX/g319UQDIU8ChUs9mcghX39nXobPa8TznILG3wQAgf30pfQwJOerw0hUPbMe7zEjEw
	 ViSf2uoHzFvDLfsTo9DPi7sKzzEcq7vK6jzHgt6kKnqmKuXvmERxWHVishqv1Jx90v3H1
	 vR7NDUxDYC0L2fQxJ0xRPVu4A10W4k4QlZdcNQEVNpjAMgQVEP0D5IlEhvsV9JPLIaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=deu7BUYv;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C43F606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C43F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=deu7BUYv
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4915ba023d4so6900057f8f.0
        for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054655; x=1796659455; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KhR3y1SN1E/+bSKESRO/GAzp6p/IlAHQhAVI1+ZMYvk=;
        b=deu7BUYvm8CAeJEr4yA22DiYj5YpxV/hequOqZ4oSR3RR6Wr7Wz0+EwB0qg5WttFIE
         5Z1lu5Y11IcTmka6V+Lkn1oCxfS4i8vSD/VsQHQlLDO2lnY4cR/54Pxaty+UJkLWr3/O
         DHT74fjZg86VbiTvRHP7BKzEN0NAH8XH1HBUCxMGBJfMYkVZ9QI11PNIuS6McZDet2cJ
         9YiDWlj+EFPA8vWOt8cyo0g0Q+/78eCyoqunvq4XDHU3w3uN0F+4spMS3HlWTLhiiN0+
         2wZWydxhVRfgkLgKPgxPGfidFF53oGVoaE+e+0lp3SUpDKIOTzdjDvhDHHcqERzEfl7f
         QSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054655; x=1796659455;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KhR3y1SN1E/+bSKESRO/GAzp6p/IlAHQhAVI1+ZMYvk=;
        b=meEXMgKr/ybZf33W7xLbOWYUFL/tPf/f/9b6bZNTEwlBN4cl8DkZtGV4wu+r+N86rQ
         zLkQb6m9jNmGPsy281hK/1Fo6u6HxLAswNbzblmR1ZNa63xANXGYDy+yMD4i8Gbn1Jj0
         HjEGto8mtn8I28zfWpINcUal4P17akpbTX0J/XJVYrXp+2/84yKlcHSKXM71fcde5K9r
         VzXIihIW79gV9zpo4Uk+SvljKDK+lkEHqNcd9jqTkSVNP78WmwVY5I6LU2iyhk+RNZMc
         vA/oSHcxzWeWDNQKBddon4ImRlk+BVujOQJWB8qv5j2moUTuLkGkedGobgXHBDEaDf9U
         Tnfg==
X-Forwarded-Encrypted: i=1; AL+hErHKa8pdqU1xodMIACqt6QRpyy+tNp0doXU9aPAfxj0vgiZFBPsA6qfXU0l5oCso4NqcbAGQjcWmn7TKBbxoR1CdGTI=@vger.kernel.org
X-Gm-Message-State: APuU4Z89WbHcKv5U2N/8k5ZWhiiWlsqR1s8I0sIlU8WjQph4jVhDgFpx
	kMs5Q+4erTUBVJ8yNEVC/p9l5n5nKM1kEhcueFfbAhYyGRnnlcWYAnCP8skzvvhjE4/z/DbOhg=
	=
X-Received: from wrme1.prod.google.com ([2002:adf:e381:0:b0:48e:5d2f:1d09])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:1841:b0:48e:6f76:de9d
 with SMTP id ffacd0b85a97d-4abb4c7ac1dmr78214960f8f.46.1796054654250; Mon, 30
 Nov 2026 08:04:14 -0800 (PST)
Date: Mon, 30 Nov 2026 17:04:12 +0100
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130160412.2637358-1-dmnk@google.com>
Subject: [PATCH v2] tracing/synthetic: bound dynamic string and stack stores
 to reserved size
From: Dominik Maier <dmnk@google.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Tom Zanussi <zanussi@kernel.org>, linux-trace-kernel@vger.kernel.org, 
	dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Synthetic events can write past their reserved ring buffer space when a
dynamic string or stack trace grows between sizing and copying.

Histogram string and stack variables are updated across CPUs without
per-element locking, so re-measuring the source while writing the entry
can copy more bytes than were reserved. Downstream histograms on the
event can also dereference zero-length dynamic fields or read past the
maximum stack depth.

Pass the remaining reserved byte budget into the string and stack copy
helpers so writes never exceed the entry, store the copied frame count,
and guard empty dynamic fields and stack depth in histogram readers.

Fixes: bd82631d7ccd ("tracing: Add support for dynamic strings to synthetic events")
Fixes: 00cf3d672a9d ("tracing: Allow synthetic events to pass around stacktraces")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
v2:
- Store copied frame count at data_loc[0] in trace_stack(), return empty
  fallbacks for 0-length dynamic fields in hist_field_dynstring() and
  hist_field_stack(), and clamp n_entries in event_hist_trigger() (Sashiko).
- Base directly on v7.4-rc5 without external patch prerequisites and drop
  unrelated goto churn in synth_event_trace{,_array}().
- v1: https://lore.kernel.org/linux-trace-kernel/20261126035553.406453-1-dmnk@google.com/

Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM with KASAN, lockdep, and synth_event_gen_test.
 kernel/trace/trace_events_hist.c  | 10 +++-
 kernel/trace/trace_events_synth.c | 81 +++++++++++++++++++++----------
 2 files changed, 64 insertions(+), 27 deletions(-)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..a3a093d36f85 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -251,6 +251,9 @@ static u64 hist_field_dynstring(struct hist_field *hist_field,
 	int str_loc = str_item & 0xffff;
 	char *addr = (char *)(event + str_loc);
 
+	if (!(str_item >> 16))
+		return (u64)(unsigned long)"";
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -4384,10 +4387,14 @@ static u64 hist_field_stack(struct hist_field *hist_field,
 			    struct ring_buffer_event *rbe,
 			    void *event)
 {
+	static const unsigned long empty_stack;
 	u32 str_item = *(u32 *)(event + hist_field->field->offset);
 	int str_loc = str_item & 0xffff;
 	char *addr = (char *)(event + str_loc);
 
+	if ((str_item >> 16) < sizeof(unsigned long))
+		return (u64)(unsigned long)&empty_stack;
+
 	return (u64)(unsigned long)addr;
 }
 
@@ -5451,7 +5458,8 @@ static void event_hist_trigger(struct event_trigger_data *data,
 
 				field_contents = hist_fn_call(key_field, elt, buffer, rbe, rec);
 				stack = (unsigned long *)(long)field_contents;
-				n_entries = *stack;
+				n_entries = min_t(unsigned long, *stack,
+						  HIST_STACKTRACE_DEPTH);
 				memcpy(entries, ++stack, n_entries * sizeof(unsigned long));
 			} else {
 				stack_trace_save(entries, HIST_STACKTRACE_DEPTH,
diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_events_synth.c
index e2870212e58d..4989b5947366 100644
--- a/kernel/trace/trace_events_synth.c
+++ b/kernel/trace/trace_events_synth.c
@@ -424,11 +424,25 @@ static struct trace_event_functions synth_event_funcs = {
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
 static unsigned int trace_string(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 char *str_val,
 				 bool is_dynamic,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	unsigned int len = 0;
@@ -438,11 +452,12 @@ static unsigned int trace_string(struct synth_trace_event *entry,
 	if (is_dynamic) {
 		union trace_synth_field *data = &entry->fields[*n_u64];
 
-		len = fetch_store_strlen((unsigned long)str_val);
 		data->as_dynamic.offset = struct_size(entry, fields, event->n_u64) + data_size;
-		data->as_dynamic.len = len;
+		data->as_dynamic.len = min_t(unsigned int, maxlen, MAX_STRING_SIZE);
 
 		ret = fetch_store_string((unsigned long)str_val, &entry->fields[*n_u64], entry);
+		if (ret > 0)
+			len = ret;
 
 		(*n_u64)++;
 	} else {
@@ -468,6 +483,7 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
 				 struct synth_event *event,
 				 long *stack,
 				 unsigned int data_size,
+				 unsigned int maxlen,
 				 unsigned int *n_u64)
 {
 	union trace_synth_field *data = &entry->fields[*n_u64];
@@ -478,16 +494,15 @@ static unsigned int trace_stack(struct synth_trace_event *entry,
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
+		memcpy(data_loc, stack, len);
+		*(unsigned long *)data_loc = len / sizeof(long) - 1;
+	}
 
 	/* Fill in the field that holds the offset/len combo */
 
@@ -518,10 +533,11 @@ static __always_inline int get_field_size(struct synth_event *event,
 
 		if (event->dynamic_fields[i]->is_stack) {
 			/* reserve one extra element for size */
-			len = *((unsigned long *)str_val) + 1;
-			len *= sizeof(unsigned long);
+			len = synth_stack_size((const long *)str_val);
 		} else {
 			len = fetch_store_strlen((unsigned long)str_val);
+			if (len < 0)
+				len = 0;
 		}
 
 		fields_size += len;
@@ -532,12 +548,15 @@ static __always_inline int get_field_size(struct synth_event *event,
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
+	unsigned int data_size = 0;
+	unsigned int len;
 	int i, n_u64;
 	int val_idx;
-	int len;
 
 	for (i = 0, n_u64 = 0; i < event->n_fields; i++) {
 		val_idx = var_ref_idx[i];
@@ -546,14 +565,16 @@ static __always_inline void write_synth_entry(struct synth_event *event,
 
 			len = trace_string(entry, event, str_val,
 					   event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, maxlen, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else if (event->fields[i]->is_stack) {
 			long *stack = (long *)(long)var_ref_vals[val_idx];
 
 			len = trace_stack(entry, event, stack,
-					   data_size, &n_u64);
+					  data_size, maxlen, &n_u64);
 			data_size += len;
+			maxlen -= len;
 		} else {
 			struct synth_field *field = event->fields[i];
 			u64 val = var_ref_vals[val_idx];
@@ -610,7 +631,7 @@ static void trace_event_raw_event_synth(void *__data,
 	if (!entry)
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	trace_event_buffer_commit(&fbuffer);
 }
@@ -645,7 +666,7 @@ static void perf_event_raw_event_synth(void *__data,
 	if (unlikely(!entry))
 		return;
 
-	write_synth_entry(event, entry, var_ref_vals, var_ref_idx);
+	write_synth_entry(event, entry, var_ref_vals, var_ref_idx, fields_size);
 
 	perf_fetch_caller_regs(regs);
 
@@ -1820,7 +1841,7 @@ __synth_event_trace_end(struct synth_event_trace_state *trace_state)
  */
 int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 {
-	unsigned int i, n_u64, len, data_size = 0;
+	unsigned int i, n_u64, len, maxlen, data_size = 0;
 	struct synth_event_trace_state state;
 	va_list args;
 	int ret;
@@ -1840,9 +1861,10 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 
 			if (state.event->fields[i]->is_string &&
 			    state.event->fields[i]->is_dynamic) {
-				char *str_val = (char *)(long)val;
+				int slen = fetch_store_strlen((unsigned long)val);
 
-				data_size += strlen(str_val) + 1;
+				if (slen > 0)
+					data_size += slen;
 			}
 		}
 
@@ -1858,6 +1880,7 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 		goto out;
 	}
 
+	maxlen = data_size;
 	data_size = 0;
 
 	va_start(args, n_vals);
@@ -1871,8 +1894,9 @@ int synth_event_trace(struct trace_event_file *file, unsigned int n_vals, ...)
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, maxlen, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 
@@ -1925,7 +1949,7 @@ EXPORT_SYMBOL_GPL(synth_event_trace);
 int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 			    unsigned int n_vals)
 {
-	unsigned int i, n_u64, field_pos, len, data_size = 0;
+	unsigned int i, n_u64, field_pos, len, maxlen, data_size = 0;
 	struct synth_event_trace_state state;
 	char *str_val;
 	int ret;
@@ -1939,10 +1963,13 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 
 	if (state.event->n_dynamic_fields) {
 		for (i = 0; i < state.event->n_dynamic_fields; i++) {
+			int slen;
+
 			field_pos = state.event->dynamic_fields[i]->field_pos;
 			str_val = (char *)(long)vals[field_pos];
-			len = strlen(str_val) + 1;
-			data_size += len;
+			slen = fetch_store_strlen((unsigned long)str_val);
+			if (slen > 0)
+				data_size += slen;
 		}
 	}
 
@@ -1955,6 +1982,7 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 		goto out;
 	}
 
+	maxlen = data_size;
 	data_size = 0;
 
 	for (i = 0, n_u64 = 0; i < state.event->n_fields; i++) {
@@ -1963,8 +1991,9 @@ int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
 
 			len = trace_string(state.entry, state.event, str_val,
 					   state.event->fields[i]->is_dynamic,
-					   data_size, &n_u64);
+					   data_size, maxlen, &n_u64);
 			data_size += len; /* only dynamic string increments */
+			maxlen -= len;
 		} else {
 			struct synth_field *field = state.event->fields[i];
 			u64 val = vals[i];

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

