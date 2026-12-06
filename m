Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567508;
	b=TtgKdQB95UjXRQyM5sW4pV3Z4wGVnP11lAVYf7mRL/b5R9kcpyS1xEytOzgH28Jq5gyG
	 ybMX/ZmbWEGEWh2SwP7azg+yyMZgtzbFXMqc1F2cHUDElinTCr3Ldu/k2FUhckBb/SGF6
	 XHG/BOxXRhqKGHL5ZwPUaoZwIp8SSiX4Nr1S0SR524fmOGueycBNhUklyblPb4da0Lj+j
	 2zbmPNAH+G4UbdBWv1iKp1ycAwSJdy3L+fU/JLBK4VY+pg7gNnzqSf0s9RpXlH0dYSYch
	 LIMaEi14YwS/nN25XNb+UnhSWDOSDx6ek28PZC+4SphVbriJOuoQP46VDM8zZgCLhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zQPSiaO26s/EzfSbLrPL2AH7BDQXC59KVNqvCII8ZIc=;
	b=EFcSDVLNINVQXhoPpmC9RkL618TjDQvvOIHS7CD1asoyJ/yiXgNo+TA6d2YLD3E5iqEC
	 S6tl0+UJ0BLxn5sB5CMVQ7MHH3FK7x3YIi6x2h02AzIaQpuyLVnE13NH9yCRB4unZrNKc
	 T0nodlbG2Qu2jtapi/ln3QOHhiQJiZWELAOcgm0MkAe+aPW25Vcw7WXYCHOJRWzJMon06
	 ADb6mFGdpITEDbcKfMSyp/GZsISkO9t6b17x9pcK7Up/F86V6HwTzlMVLxyJbYSfBfpcJ
	 +S50PO0QOk3SfWXsGAkEdKQNGsUyKVLQOKml0aQqc2xs2OolI8zCltZXKGXjRWzZR6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuJeR4vA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6535B606A324;
	Sun,  6 Dec 2026 14:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuJeR4vA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7795E1F0093B;
	Sun,  6 Dec 2026 14:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567508;
	bh=zQPSiaO26s/EzfSbLrPL2AH7BDQXC59KVNqvCII8ZIc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WuJeR4vADVe9h6x+yqFnFtHuGN7/wWKI442z/BaQliVWxSkhv+GVdp8A7iEWzaHs1
	 bD7SSddED6ZBgDZTOAAC3jTyTzyKDFeRJkQSTtRr9qzk9RaJOTNu0X3xivKWAdENbr
	 Dzgu9jbRiH3aQpmMgyzewNVuAbvrgx2iGUpkW8ynATy2cINKh+h1aZv7mlKzhdM4b2
	 qx8L28D2i4XxKzkMjt3T+SkyyFYDtgq2XWCstfLGW2oaWL79nBd8f1u14gWf+GJReE
	 kaaJBQZxPtoN1r+lG4cpbgv7A8D5/UPUzefsiX6MgWAsakuYBtWxi5nqyRrpWJE8WB
	 3ws8a6PN//xtw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <zanussi@kernel.org>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Sun, 06 Dec 2026 23:31:45 +0900
Message-ID: <20261206142805.70891-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206142805.70891-1-mhiramat@kernel.org>
References: <20261206142805.70891-1-mhiramat@kernel.org>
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

enable_eprobe() links the new eprobe trigger onto the target event's
file->triggers list and ignores the return value of
trace_event_trigger_enable_disable(file, 1). If registering the target
event fails (for example with -ENOMEM, -EBUSY, or -ENOENT), enable_eprobe()
still returns 0 and leaves the eprobe enabled while the target event is not
registered.

Because trace_event_trigger_enable_disable(file, 1) leaves tm_ref, sm_ref,
and trace_buffered_event_ref incremented on failure, unlinking the trigger
without calling trace_event_trigger_enable_disable(file, 0) would leak
those references and leave a stale sm_ref that causes a use-after-free on
instance teardown.

Reproducer (with CONFIG_FAULT_INJECTION=y, CONFIG_FAILSLAB=y,
CONFIG_FAULT_INJECTION_DEBUG_FS=y, and
CONFIG_FAULT_INJECTION_STACKTRACE_FILTER=y):

  read start end <<EOF
  $(awk '$2 ~ /^[tT]$/' /proc/kallsyms | sort | awk '
    $3 == "trace_event_trigger_enable_disable" { s = $1; next }
    s && $1 != s { print "0x" s, "0x" $1; exit }
  ')
  EOF
  echo $start > /sys/kernel/debug/failslab/require-start
  echo $end   > /sys/kernel/debug/failslab/require-end
  echo N      > /sys/kernel/debug/failslab/ignore-gfp-wait
  cd /sys/kernel/tracing
  echo 'e:eprobes/ep_open syscalls.sys_enter_openat' >> dynamic_events
  (echo 1 > /proc/self/fail-nth; echo 1 > events/eprobes/ep_open/enable)
  echo "rc=$? ep=$(cat events/eprobes/ep_open/enable) \
    tp=$(cat events/syscalls/sys_enter_openat/enable)"

Before:
  dmesg logs "event trace: Could not enable event sys_enter_openat",
  yet `echo 1 > events/eprobes/ep_open/enable` returns 0 and prints:
    rc=0 ep=1 tp=0*

Expected:
  `echo 1 > events/eprobes/ep_open/enable` fails with -ENOMEM, dmesg
  logs "event trace: Could not enable event ep_open", and it prints:
    rc=1 ep=0 tp=0

Check the return value of trace_event_trigger_enable_disable() in
enable_eprobe(), and on error unlink the trigger, call
trace_event_trigger_enable_disable(file, 0), and free the trigger so
enable_trace_eprobe() rolls back cleanly.

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v2:
 - Call trace_event_trigger_enable_disable(file, 0) in enable_eprobe()
   on error so this commit does not leak tm_ref/sm_ref when bisected
   or backported independently.

 kernel/trace/trace_eprobe.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..61733cefc4d6 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -581,6 +581,7 @@ static int enable_eprobe(struct trace_eprobe *ep,
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +592,19 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		struct event_filter *filter = rcu_access_pointer(trigger->filter);
+
+		list_del_rcu(&trigger->list);
+		trace_event_trigger_enable_disable(file, 0);
+		tracepoint_synchronize_unregister();
+		if (filter)
+			free_event_filter(filter);
+		kfree(trigger->private_data);
+		kfree(trigger);
+		return ret;
+	}
 	update_cond_flag(file);
 
 	return 0;
-- 
2.43.0

