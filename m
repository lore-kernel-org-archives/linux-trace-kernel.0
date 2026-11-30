Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068186;
	b=s4C3b0F1FBoEk5r3schVYsMLMHK0WULOC3hOw+4prrlCyFc1KsCK7MsRSKB4pT3FDHbM
	 uORwgH/qBh7lgw7A2iCJHwx3C5zsJcQ4Me/wtAqz3Pfwii2p4jlFqbLZOOWGdH5SC4ymk
	 w4vNuWUtOdKPgkSrpZRzKZDcYru39C0vhHXMMkP6ODh4YSoY7H5b3Q8ReYhTOCoBAd1Ty
	 Mfdz/5gPwNUYE+SBIrZucJj+AtW7cY7v/JcX9WyvFFY9hOw44ehUinhb+H+SB2B3vNohS
	 2mBH8cf2XuMbf68Li4mZLWh4vN9CbFeTMNx0BL11H8DBKuCnS0G4eOqllnUUSro6XNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068186;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2hklqlWGMhVs1b5kBAX40Ct5ax3ocpTLSVcm+FseQo4=;
	b=GBvKcE7IdZMEXrz8U779hdSndEVjGSfYoPEaqlb0CK3vxEOINEGRlCyGu8x8SC/xdUJV
	 KN9OYxaAEyPLzkVgt1O92mNa7YryRGognzYZ+6esliFn+WGWu6hWjxU5CigzzmRRrrw6z
	 HxWy+DhAhelD2fdljYy2mKLroT8Fc0Pi6ORvlm2Gme4rfiQSPg9Xb9NtI+FnMT5+qG2nv
	 ru0itR9x/BL+XhO6OLmf99vzMtKDt6EHWExTA0TA7uIkZGQD2ik0ln5YJm96bC9QuCEJK
	 f2xkVQPOl4gybQ+xwbvuY6pa2hd0vtWxbzDNtX1dJPn0R1gEptHd+HWB7QGBG36FKxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b="lI/0Em14";
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14AB606A320;
	Mon, 30 Nov 2026 19:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14AB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=lI/0Em14
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3B3F6A8A31;
	Mon, 30 Nov 2026 19:49:44 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id 9E9FE20028;
	Mon, 30 Nov 2026 19:49:42 +0000 (UTC)
Date: Mon, 30 Nov 2026 14:49:41 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>
Subject: [PATCH v7] tracing: Rename __dynamic_array() to __dynamic_field()
 for ftrace events
Message-ID: <20261130144941.27cdb72d@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 9E9FE20028
X-Stat-Signature: m5k98tw45q4w4decg3zsf7k6sw9gwppd
X-Rspamd-Server: rspamout02
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/jdggPX1SRus0XZd7nXAjanjE5OcZ2rks=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2hklqlWGMhVs1b5kBAX40Ct5ax3ocpTLSVcm+FseQo4=; b=lI/0Em14fWKg6KYoTYyGZYNrEiQpX0UOl2gILXRg6evegP/ZEX2QqI4xFxF35C2a2/0DugBu+F9sQawgok9tecFVoAzxnsQ+mDnSnOtT8+lvKwR2PHj84dbwYPSpCm01rzKEo8brSsJES3yL3mfWHuTrXeMeokN8Ix10nU7thQ4=
X-HE-Tag: 1796068182-215504
X-HE-Meta: U2FsdGVkX18kVF1guRP2rO2OxRuLaBM3UaXyFKEsvqw5DBLEd8y7jJyGZlKccZGevU7oYXOLkHcEk/LQa/DCdKBrHhwpuNu9CyOd/TKzbwcozS4vQ80p3OMZLFy1fFI6OUw8Au8ybLQBTYyzvtsTaCscj9Cf2QjtnYlTcAJAjYcQfHBxu7VlsX/h8i+Ph0ZW5TPxrDSgkfZAjS05ioGEU+il1ryMAh1f7thx7bvnqJPVM+ICCqZv/CosyVN95n3ThSzToiE+kXJmrrK3lHtr5CmafP3mTHOk1OEcPIk8GyNfsm/EFpkeRBn7Khrczy1l6sJlRQXV6AXCIjbl+y3S1QjxnorW5r8F63QUi9gWfW7qlfUMrukqBmLoemOd0uUC+u+BkXV9N8S2ikM0BRcLJGX+yRUssvqLbPR0Pt6Ei5fKKcXAu2y91L0G/ydjDd2h7h/zt4YA6+gThMY83AKhiihJYw7rWGFQ1o14wJSFtLc=

From: Steven Rostedt <rostedt@goodmis.org>

The ftrace events (like function, trace_print, etc) are created somewhat
manually and not via the TRACE_EVENT() or tracepoint magic macros. It has
its own macros.

The dynamic fields used __dynamic_array() to be created, but the output is
different than the __dynamic_array() used by TRACE_EVENT().

The TRACE_EVENT() __dynamic_array() creates the field like:

	field:__data_loc u8[] v_data;   offset:120;     size:4; signed:0;

Whereas the ftrace event is created as:

	field:char buf[];       offset:12;      size:0; signed:0;

The difference is that the ftrace field is defined as the rest of the size
of the event saved in the ring buffer. TRACE_EVENT() doesn't have such a
dynamic field, and its version saves a word that holds the offset into the
event that the field is stored, as well as the size.

For consistency rename the ftrace event macro to __dynamic_field(). This
way the ftrace event can also include a __dynamic_array() later that works
the same as the TRACE_EVENT() dynamic array.

Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
Changes since v6: https://patch.msgid.link/20250828180356.716157474@kernel.org

- Make a separate patch from the user stack trace series. This patch stands
  on its own.

- Update a missed conversion due to the fgraph_retaddr_ent_entry event
  being added.

 kernel/trace/trace.h         |  4 ++--
 kernel/trace/trace_entries.h | 12 ++++++------
 kernel/trace/trace_export.c  | 12 ++++++------
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 2efb580d7a15..ff08474d6e79 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -97,8 +97,8 @@ enum trace_type {
 #undef __array_desc
 #define __array_desc(type, container, item, size)
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)	type	item[];
+#undef __dynamic_field
+#define __dynamic_field(type, item)	type	item[];
 
 #undef __rel_dynamic_array
 #define __rel_dynamic_array(type, item)	type	item[];
diff --git a/kernel/trace/trace_entries.h b/kernel/trace/trace_entries.h
index 54417468fdeb..4981f21267a7 100644
--- a/kernel/trace/trace_entries.h
+++ b/kernel/trace/trace_entries.h
@@ -63,7 +63,7 @@ FTRACE_ENTRY_REG(function, ftrace_entry,
 	F_STRUCT(
 		__field_fn(	unsigned long,		ip		)
 		__field_fn(	unsigned long,		parent_ip	)
-		__dynamic_array( unsigned long,		args		)
+		__dynamic_field( unsigned long,		args		)
 	),
 
 	F_printk(" %ps <-- %ps",
@@ -81,7 +81,7 @@ FTRACE_ENTRY(funcgraph_entry, ftrace_graph_ent_entry,
 		__field_struct(	struct ftrace_graph_ent,	graph_ent	)
 		__field_desc_packed(unsigned long,	graph_ent,	func	)
 		__field_desc_packed(unsigned long,	graph_ent,	depth	)
-		__dynamic_array(unsigned long,	args				)
+		__dynamic_field(unsigned long,	args				)
 	),
 
 	F_printk("--> %ps (%lu)", (void *)__entry->func, __entry->depth)
@@ -99,7 +99,7 @@ FTRACE_ENTRY_PACKED(fgraph_retaddr_entry, fgraph_retaddr_ent_entry,
 		__field_desc_packed(	unsigned long,	graph_rent.ent,	func	)
 		__field_desc_packed(	unsigned long,	graph_rent.ent,	depth	)
 		__field_desc_packed(	unsigned long,	graph_rent,	retaddr	)
-		__dynamic_array(unsigned long,	args				)
+		__dynamic_field(unsigned long,	args				)
 	),
 
 	F_printk("--> %ps (%lu) <- %ps", (void *)__entry->func, __entry->depth,
@@ -260,7 +260,7 @@ FTRACE_ENTRY(bprint, bprint_entry,
 	F_STRUCT(
 		__field(	unsigned long,	ip	)
 		__field(	const char *,	fmt	)
-		__dynamic_array(	u32,	buf	)
+		__dynamic_field(	u32,	buf	)
 	),
 
 	F_printk("%ps: %s",
@@ -273,7 +273,7 @@ FTRACE_ENTRY_REG(print, print_entry,
 
 	F_STRUCT(
 		__field(	unsigned long,	ip	)
-		__dynamic_array(	char,	buf	)
+		__dynamic_field(	char,	buf	)
 	),
 
 	F_printk("%ps: %s",
@@ -288,7 +288,7 @@ FTRACE_ENTRY(raw_data, raw_data_entry,
 
 	F_STRUCT(
 		__field(	unsigned int,	id	)
-		__dynamic_array(	char,	buf	)
+		__dynamic_field(	char,	buf	)
 	),
 
 	F_printk("id:%04x %08x",
diff --git a/kernel/trace/trace_export.c b/kernel/trace/trace_export.c
index 32a42ef31855..f0060bea2dad 100644
--- a/kernel/trace/trace_export.c
+++ b/kernel/trace/trace_export.c
@@ -60,8 +60,8 @@ static int ftrace_event_register(struct trace_event_call *call,
 #undef __array_desc
 #define __array_desc(type, container, item, size)	type item[size];
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)			type item[];
+#undef __dynamic_field
+#define __dynamic_field(type, item)			type item[];
 
 #undef F_STRUCT
 #define F_STRUCT(args...)				args
@@ -129,8 +129,8 @@ static void __always_unused ____ftrace_check_##name(void)		\
 #undef __array_desc
 #define __array_desc(_type, _container, _item, _len) __array(_type, _item, _len)
 
-#undef __dynamic_array
-#define __dynamic_array(_type, _item) {					\
+#undef __dynamic_field
+#define __dynamic_field(_type, _item) {					\
 	.type = #_type "[]", .name = #_item,				\
 	.size = 0, .align = __alignof__(_type),				\
 	is_signed_type(_type), .filter_type = FILTER_OTHER },
@@ -170,8 +170,8 @@ static struct trace_event_fields ftrace_event_fields_##name[] = {	\
 #undef __array_desc
 #define __array_desc(type, container, item, len)
 
-#undef __dynamic_array
-#define __dynamic_array(type, item)
+#undef __dynamic_field
+#define __dynamic_field(type, item)
 
 #undef F_printk
 #define F_printk(fmt, args...) __stringify(fmt) ", "  __stringify(args)
-- 
2.53.0

