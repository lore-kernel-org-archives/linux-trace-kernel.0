Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343996;
	b=IQ8peUQ5A2sTb71y8S8l7//bvx47B9zLg8QLDa81kYhY6b6ZfbqPlLbIRzElkDoVJstD
	 y6sJf8Qj9ypuMej/4V76/uqfhF048FAfeS2NO89ljJ6fwn3qyUlFr68sTVmDmv0wfqwmf
	 7xokEpY7Vjgbo7cbiPb719V7LM4Sr4FyFnO9GBPA8IU2M8GHvSVZPpdX60OG3xMO5uNE8
	 ZAkhPn8b4aNhSXF6b5L/6RgJci4o/VsleF/1kB2S+P4XsW7tMhSYHM55M+z4dvJj6O2CQ
	 JKiVupEPMtt9EWeYCwJKM7jMrf2WaZMwmIig5TnUE9aMDzj55HA/s9gObk4cyjqzqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343996;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HsOcP+ZMskrpRO7YvOknJ7VAHMgDVV6ifXWiorREXLA=;
	b=rt2VR+Jho4R4YP2RhVGtjzD6mpsmp9f1oh0iNjAHpDu+Mwr3vH1FNMnc2bpxWOCa6lgp
	 o2tyBpXWv8aGjOkT8QPhVOI46F/zHyLowvsFz+lqRUDbNPpR3Pi0rom0FYceq+mxB5Yop
	 EIq7BsmP+e42A5lK1lr8vWs4FT38Uxc4WFIXYPRvdVFWLouZsWiiIV6Xx9EPNDTn3a66t
	 3ZltsoVFiFnF16MiEtqvyih8Y1IdCJp5kme59+kMTPCGXnkIn1VdoWFG07HZHCKxTaZVB
	 VXMZUwXdTN9T/d7RCYQoVi2oRlVbKGdKgz71HG66P+Brly/lBrQsXrGfXo3kxkxquXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VacsB31l;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 495BE606A327;
	Tue, 15 Dec 2026 14:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 495BE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VacsB31l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=HsOcP+ZMskrpRO7YvOknJ7VAHMgDVV6ifXWiorREXLA=;
	b=VacsB31lE9ABooykNfr6eysy4UhIDrMAc6nQmtQ9MBvWJuNl26ZQXBXpowycR0
	4NbTgp8XagQGIE4uNoGO3N77lVCciG+O5+Z3WBM9PkePG0aXFq+xzVWQ7kypBh21
	KWpuZZUDadSMr5lNuSLIqjpdv8GuVfxzYbmu27XQF0B10=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: show tracepoint_string() strings from modules in printk_formats
Date: Tue, 15 Dec 2026 22:12:17 +0800
Message-ID: <1797343937.113119.213280381830014@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgC3EGPZSiFrioIQMA--.61110S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4ruryDXrW5Zr1xZrW7CFg_yoWrKFWkpF
	13Ar9xtrs8JF4IgFWFg34qkrW3GrZ5CryUtFZ09r1fZwn0qryqg3W7t398ZryrC34UWrya
	kF1F9rnrGr48Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joApnUUUUU=
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC4xvrYWshStvNGwAA3-

tracepoint_string() stores the string pointer in the __tracepoint_str
section so that userspace can map the pointer in a trace event back to
the text.  For built-in code the section is walked when printk_formats
is generated, but a module's __tracepoint_str section is never recorded:
its tracepoint strings are missing from printk_formats, and
trace_is_tracepoint_string() does not recognise them either.

Record the module section in struct module and handle it the same way as
__trace_printk_fmt: copy the strings when the module is loaded so they
stay valid, add them to the format list and mark them as tracepoint
strings.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=217196
Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>
---
 include/linux/module.h      |  2 ++
 kernel/module/main.c        |  3 ++
 kernel/trace/trace_printk.c | 61 ++++++++++++++++++++++++++++++++++++-
 3 files changed, 65 insertions(+), 1 deletion(-)

diff --git a/include/linux/module.h b/include/linux/module.h
index 96cc98568eea..18a1c186e7a5 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -510,6 +510,8 @@ struct module {
 #ifdef CONFIG_TRACING
 	unsigned int num_trace_bprintk_fmt;
 	const char **trace_bprintk_fmt_start;
+	unsigned int num_tracepoint_str;
+	const char **tracepoint_str_start;
 #endif
 #ifdef CONFIG_EVENT_TRACING
 	struct trace_event_call **trace_events;
diff --git a/kernel/module/main.c b/kernel/module/main.c
index c1b34dc1e89a..481b719c2c82 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -2740,6 +2740,9 @@ static int find_module_sections(struct module *mod, struct load_info *info)
 	mod->trace_bprintk_fmt_start = section_objs(info, "__trace_printk_fmt",
 					 sizeof(*mod->trace_bprintk_fmt_start),
 					 &mod->num_trace_bprintk_fmt);
+	mod->tracepoint_str_start = section_objs(info, "__tracepoint_str",
+					 sizeof(*mod->tracepoint_str_start),
+					 &mod->num_tracepoint_str);
 #endif
 #ifdef CONFIG_DYNAMIC_FTRACE
 	/* sechdrs[0].sh_size is always zero */
diff --git a/kernel/trace/trace_printk.c b/kernel/trace/trace_printk.c
index 98171a2398e4..76fb7d0bdf00 100644
--- a/kernel/trace/trace_printk.c
+++ b/kernel/trace/trace_printk.c
@@ -33,6 +33,7 @@ static DEFINE_MUTEX(btrace_mutex);
 struct trace_bprintk_fmt {
 	struct list_head list;
 	const char *fmt;
+	bool tracepoint_str;
 };
 
 static inline struct trace_bprintk_fmt *lookup_format(const char *fmt)
@@ -73,8 +74,9 @@ void hold_module_trace_bprintk_format(const char **start, const char **end)
 		if (tb_fmt) {
 			fmt = kstrdup(*iter, GFP_KERNEL);
 			if (fmt) {
-				list_add_tail(&tb_fmt->list, &trace_bprintk_fmt_list);
 				tb_fmt->fmt = fmt;
+				tb_fmt->tracepoint_str = false;
+				list_add_tail(&tb_fmt->list, &trace_bprintk_fmt_list);
 			} else
 				kfree(tb_fmt);
 		}
@@ -84,6 +86,39 @@ void hold_module_trace_bprintk_format(const char **start, const char **end)
 	mutex_unlock(&btrace_mutex);
 }
 
+static void hold_module_tracepoint_str(const char **start, const char **end)
+{
+	const char **iter;
+	char *str;
+
+	mutex_lock(&btrace_mutex);
+	for (iter = start; iter < end; iter++) {
+		struct trace_bprintk_fmt *tb_fmt = lookup_format(*iter);
+
+		if (tb_fmt) {
+			if (!IS_ERR(tb_fmt)) {
+				tb_fmt->tracepoint_str = true;
+				*iter = tb_fmt->fmt;
+			}
+			continue;
+		}
+
+		str = NULL;
+		tb_fmt = kmalloc_obj(*tb_fmt);
+		if (tb_fmt) {
+			str = kstrdup(*iter, GFP_KERNEL);
+			if (str) {
+				tb_fmt->fmt = str;
+				tb_fmt->tracepoint_str = true;
+				list_add_tail(&tb_fmt->list, &trace_bprintk_fmt_list);
+			} else
+				kfree(tb_fmt);
+		}
+		*iter = str;
+	}
+	mutex_unlock(&btrace_mutex);
+}
+
 static int module_trace_bprintk_format_notify(struct notifier_block *self,
 		unsigned long val, void *data)
 {
@@ -95,6 +130,13 @@ static int module_trace_bprintk_format_notify(struct notifier_block *self,
 		if (val == MODULE_STATE_COMING)
 			hold_module_trace_bprintk_format(start, end);
 	}
+	if (mod->num_tracepoint_str) {
+		const char **start = mod->tracepoint_str_start;
+		const char **end = start + mod->num_tracepoint_str;
+
+		if (val == MODULE_STATE_COMING)
+			hold_module_tracepoint_str(start, end);
+	}
 	return NOTIFY_OK;
 }
 
@@ -259,7 +301,24 @@ bool trace_is_tracepoint_string(const char *str)
 		if (str == *ptr)
 			return true;
 	}
+#ifdef CONFIG_MODULES
+	{
+		struct trace_bprintk_fmt *p;
+		bool found = false;
+
+		mutex_lock(&btrace_mutex);
+		list_for_each_entry(p, &trace_bprintk_fmt_list, list) {
+			if (p->tracepoint_str && str == p->fmt) {
+				found = true;
+				break;
+			}
+		}
+		mutex_unlock(&btrace_mutex);
+		return found;
+	}
+#else
 	return false;
+#endif
 }
 
 static const char **find_next(void *v, loff_t *pos)
-- 
2.43.0


