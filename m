Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906936;
	b=poz8tMDeqBP9ZE/dU6KlifWtVVdW9vGhz+bq3gg+OqSVR0UMXIL94TXh2BzB3KPYcNHt
	 1gD6j7TWhe4foPUgDbochpTZuFXu20WCF2EB+A0i6rAq0nwVljRLOLijnYwKgHjGm0XQW
	 j7vAvEa3DShhzmxB3d9jp5AAOOcXjR5ZRuNUKnojzoOnIUqThK7kOlvzvWUsTgAViH9Zu
	 IRtmQqmajHQ3kokaxyBHel1aLg5lljdO3rd34+Ey+EKvAKvmTcFAbpviJ10jEZVrT8s0m
	 9EJNC/ONK9a7rS3sb4y3YtJkdbPRSWMErvyR8DbjOpTkp7J7iDgZmSxRqHSe3VoFNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906936;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=DI2UixZ9QQwi5NW1bNe4V79ZVx99ckgtdji5mRTdmdk=;
	b=u6bcB8Dz/ERYVtqdv6i57OFU4NcW+lPqN5mpCEkfO7tsjE/+6d3x0ZOVdYujRzuTUYqi
	 G8In4C57WkgYwblEky2eG3GIRL9Rl7sBQM93eeRFD2K6DA+T2dzWB9NvE7InYrhLrkO2l
	 S6/PvdMJM9nZg3rF/3qK1gBjK2cJmNDnNWmUA1f7PfQP/rzAnwMKINkMVF/ssZBG/nIW4
	 ovPg3g5zg4GZsYsFLSKypByfDSu8bxj9VAxH8EeEO3oFgG0SfF7mA3SJbS3zpiQuCk4pV
	 Lj0+mVNPrUb9Db6ZhxEW0MvVsrdnerhZ+WfT4YE91+UtplMyIYn+XwLrFENAEB5B5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J+FJfTQX;
	arc=none smtp.remote-ip=91.218.175.183
Received: from mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C363F606A31A
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C363F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=J+FJfTQX
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uaAEX3WdxU0aQxmlXCocKk8ioU0HfujKveVeslPGmMM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797906932; v=1; x=1798511732;
 b=J+FJfTQXRq1JG7LtjnO/XEVKKL8sP2QIjCPkYlI08f4u8WGOg4PJ82oLUhOVsgDBechjmnJY
 DwYtPxtzo6++eWjoVnlIOYy6uguwsfGS4THUXBhoQOmfcsjsFZIn88vJax+sa5X+ldRMLAOTHNi
 X3XInIsmHKOQ89e17OzK6458=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2617c108c3129519;
	Tue, 22 Dec 2026 02:35:32 +0000
X-Mizu-Trace-ID: 2617c108c3129519
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 21 Dec 2026 21:35:27 -0500
Subject: [PATCH v2] tracing: Drop the grace period before resetting a ring
 buffer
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev>
X-B4-Tracking: v=1; b=H4sIAO7hKWsC/32NTQ6CMBBGr0Jm7RhafqqsvIdhUcoUJjGFtLXBE
 O5u5QAu30u+9+0QyDMF6IodPCUOvLgM8lKAmbWbCHnMDLKUrZCyREs6YvTaEHoKFHFa8W4N1ZV
 qyqEdIS9XT5a3s/rsM88c4uI/50kSP/u/lwQKbAZ1q0mJShn5eLF7b9eREvTHcXwBvPlUJrYAA
 AA=
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

tracing_reset_cpu(), tracing_reset_online_cpus() and
tracing_reset_all_cpus() disable recording on the buffer and call
synchronize_rcu() before handing it to the ring buffer reset helpers.
Those helpers disable recording on each per-CPU buffer they reset and
call synchronize_rcu() themselves, so that in-flight commits finish
before the pages are reset.

Every reset therefore waits for two grace periods back to back. An
off-CPU profile of tracefs operations showed the time in both of
them, and clearing the trace file, switching trace_clock, changing
the tracer or removing a dynamic event that has been enabled all go
through these resets, some of them once for the main buffer and once
for the snapshot buffer. Tracing tools go through them on every
session: Perfetto and atrace truncate the trace file when a session
starts and again when it ends, and trace-cmd record clears the trace
file of every instance it uses.

Drop the outer synchronize_rcu(). The grace period in the ring buffer
helper comes after recording is disabled on every per-CPU buffer
being reset, so it already covers the writers the outer one waited
for. Read time_start after the reset instead of before it, so that an
event committed during that grace period on a CPU that went offline,
and thus was not reset, still predates it.

On a 32-vCPU guest, tracefs writes take (median of three boots of
twenty runs each, range of the boot medians in parentheses; trace_clock
x2 switches the clock twice, the kprobe event cycle adds, enables,
disables and removes one event):

  operation                     before (ms)           after (ms)  change
  clear trace           14.94 (14.56-16.72)   10.09 (9.63-10.29)  -32.5%
  clear instance trace  14.91 (14.84-16.77)    9.24 (8.97-10.85)  -38.0%
  trace_clock x2        46.62 (46.41-47.64)  30.45 (30.00-31.86)  -34.7%
  kprobe event cycle    51.68 (51.22-51.82)  45.66 (45.45-45.72)  -11.6%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V1 -> V2:
- Read time_start after the reset so events left on a CPU that went
  offline mid-reset stay filtered (Vincent Donnefort, Sashiko review)
- Name the tracing tools that reset the buffer on every session
  (Vincent Donnefort)

v1: https://lore.kernel.org/r/20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev
---
 kernel/trace/trace.c | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e2..cb66edbe3d2f8 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -1553,9 +1553,6 @@ void tracing_reset_cpu(struct array_buffer *buf, int cpu)
 		return;
 
 	ring_buffer_record_disable(buffer);
-
-	/* Make sure all commits have finished */
-	synchronize_rcu();
 	ring_buffer_reset_cpu(buffer, cpu);
 
 	ring_buffer_record_enable(buffer);
@@ -1570,13 +1567,10 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
+	ring_buffer_reset_online_cpus(buffer);
 
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
-	ring_buffer_reset_online_cpus(buffer);
-
 	ring_buffer_record_enable(buffer);
 }
 
@@ -1589,13 +1583,10 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
+	ring_buffer_reset(buffer);
 
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
-	ring_buffer_reset(buffer);
-
 	ring_buffer_record_enable(buffer);
 }
 

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-trace-reset-gp-9fce43750b6d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

