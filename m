Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559749;
	b=lC0r79nYg4uXlUoHkPALTaxsHENazU6x3R+wrhstE4p1ZOaXFPQ+aVN8NlayAe6kCYzv
	 sRFFyfi9tSKGna4lnkUj4iOCbkwFyjfQVoijM3lqFtlMYE6zuTYaYEzjJReQoHoYrrxDf
	 6oH622OOqW2p1IL/Xg5AEvqUHWrXvaHSryTpxRZ+EKa9fbLsHOSiJyEm2LQ/QoPioElxz
	 pBMECFAqA154x+YXagZivyYBZpYPAC4VWl5xfy67PCqQPYwyp+OYyNnNfEIpV/NfPtCTP
	 qkpQnT5UU3PN+TGtPvCyzavu0l4C3wAj3uZhvGJN4myEApHqG8mH9HJG7tMcInprcew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BlvF8sep7GFprjHMdFkfCUHSCFwTNGOlX2VAmtQtVQI=;
	b=qhQi7FR5a8Ulu6PYGEcVSHJVovJB0cjglAB4Bvyi2JftBPLNRRIKYMBcigiylEheOJ4r
	 TsUU/CK8XpemIJYrs4c5L8xWCvCiV1UCzO/LpkCmoCXy2jQoH0YJfFumGyfYLQt+8x/TW
	 USnEWIVTDd1FSlxo4XpC2fWIlaMTYk8sWmgsV4u7AzaN4D5QY6+So/M2v9SyAgPKOvF3b
	 GEnBtyVTCtV+ez/HdVZnCzhHLrjMEUzM8S4fr5xkhUtFBI2CY+3fbGMcRgwMw8POC5kd2
	 rXcB4UgP60nWYGVZ2jEeXFB1DFByFghnfePHMcQU9GvkYRQcqJSAxNOsueKE720aZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CAzVoAQ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD35D606A322;
	Sun,  6 Dec 2026 12:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAzVoAQ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 256F21F00A10;
	Sun,  6 Dec 2026 12:22:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559749;
	bh=BlvF8sep7GFprjHMdFkfCUHSCFwTNGOlX2VAmtQtVQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CAzVoAQ/aUEblpCwSbq0j1vsJwzBihxNs8cx0YXvkIo8PrFvYaQqgPTGbeeVnfTQE
	 R6Wq/kl5JxbbYp/v4NJO4nP7chwVzADjL/DjnOEImCRMCE2xsR4K6M+CRuh6MD3kl2
	 C+cVDL0lRrOmtkHoCeIAYPsToFXGgxu/+QGdl2Jzs9dn4loNLVGE77F5X8cia3B17W
	 /e828VLhVGdQHg1LSCmuQlCaTDqzFqzlZ0cPAXQrN8rs6QrT4wRqxgUw1Byo/U/kiW
	 41knxb7bHcPN1C02fZE5AS/6nrWN0pyD3q6utKyKPiGTPxN8Mcrnm4aXb7VL6AT8Al
	 8Ig9lUy2lsZWw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Tom Zanussi <tom.zanussi@linux.intel.com>, "Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>, Donggeun Yoo <donggeunyoo.kernel@gmail.com>, linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] tracing/eprobe: Handle trace_event_trigger_enable_disable() failure in enable_eprobe()
Date: Sun, 06 Dec 2026 21:22:26 +0900
Message-ID: <20261206115150.61594-3-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
In-Reply-To: <20261206115150.61594-1-mhiramat@kernel.org>
References: <20261206115150.61594-1-mhiramat@kernel.org>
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

Once trace_event_trigger_enable_disable() rolls back its refcounts on
registration failure, leaving the trigger attached would also cause
disable_eprobe() or clear_event_triggers() to underflow tm_ref, sm_ref,
and trace_buffered_event_ref on teardown.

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
  (or `ep=1 tp=0` after soft-mode rollback, causing teardown underflow).

Expected:
  `echo 1 > events/eprobes/ep_open/enable` fails with -ENOMEM, dmesg
  logs "event trace: Could not enable event ep_open", and it prints:
    rc=1 ep=0 tp=0

Check the return value of trace_event_trigger_enable_disable() in
enable_eprobe(), and unlink and free the trigger on error so
enable_trace_eprobe() rolls back cleanly.

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace_eprobe.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..88ea0ca3083d 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -581,6 +581,7 @@ static int enable_eprobe(struct trace_eprobe *ep,
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +592,18 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret < 0) {
+		struct event_filter *filter = rcu_access_pointer(trigger->filter);
+
+		list_del_rcu(&trigger->list);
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

