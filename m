Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820525;
	b=pgpq0cyWJeYdysIjQ+6K4YFAM8KNlW4cUeDbmkEwVd3BEeppfX4NqCJlLiFBaUjvRcEC
	 jV6lg+B12AeRWPaqh2Tu56gHFLkRoMbk90pKPGfKYD8SAQpUzoUn1Bdh/dkMl/NuipNLE
	 tYWXJ6GvsU07AN1u/s9VfjoquoX8Zyx4gWtXGVmgR0EwabjQKLhm5bf/+kXOHAOR8Hc+W
	 3MHBLgxBUtFij2S5y/B+vZv90ddbjt4r5A9BYGA2AzIeQnrErP1FknUYhd2C7+Fdy5tqj
	 f3p0DEr5KjKLbM59SusfU9gKvXD0jgoKkDcxkFHp4y2JxVHajosPEgZwcZlpCgt12Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820525;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:
	 X-Mailer;
	bh=oO8InRZ4ubLnTUCpgpqwJSTG7T855Dn/y6Rtkpc5btk=;
	b=352VWQeSMv+bhE8mzWCsXbaWVuOUjQWLdLe9EhcIA8BMCVn+7ORWEjKQtLOff3b1rkGI
	 fJY+dNgOcDNgMssRUBypUgyhOn3ajtJBA2xOQDExUZ/rtsUhSOZJ67CXGiInxKhiSL98x
	 d7OuzagcIP/Z8iRFUBWjvxyEyuQru9VsIUjUWHIb3UZmhyCJelTGpHZhyQNkfm0xfX+v3
	 AknhSp3OCZ842Gjsr1aClbuj6k2hpg0q91b78czr+sbGNO46F8NfwnOVyKoxHoW60+KIx
	 x/IDbNFEwKBugnN3u19QWBhiSDfoKT1j/6yjUm6JjFV8s5qqA5BGbNjrGJLQZxIsQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sggmaiFk;
	arc=none smtp.remote-ip=95.215.58.228
Received: from mta1.migadu.com (out-228.mta1.migadu.com [95.215.58.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F30606A31A
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sggmaiFk
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IVinZR3gAdWr9wk3TzFq2OKc/wj6KEa326fTbxvyP8Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797820521; v=1; x=1798425321;
 b=sggmaiFkAJ4l1xvWJekBbxhwP3wb6x4W9u1/hKr1d/L9K4VzK5hhxIzklqs/i2vMejKKjUB0
 irYYmX4hJ3I8hwk4aY+qw3M1xRmoJYV6aYrLOw0MDkgtO4WZ8grXLZja2MjeB+rJCsnuVfsipGi
 FK78Vwn0Gfk4Va++HH6dFix8=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d56f10cb67c8bac4;
	Mon, 21 Dec 2026 02:35:20 +0000
X-Mizu-Trace-ID: d56f10cb67c8bac4
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sun, 20 Dec 2026 21:35:15 -0500
Subject: [PATCH] tracing: Drop the grace period before resetting a ring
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
Message-Id: <20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev>
X-B4-Tracking: v=1; b=H4sIAGKQKGsC/x3MQQqDMBBG4avIrB2IsU3Rq4iLGP+ks1GZhFIQ7
 25w+S3eOylDBZnG5iTFT7LsW0XXNhS+fktgWavJGus6aw1H+MJFfQArMgqng4cY8Oo/b7O4lWp
 5KKL8n+s0X9cN1/KZHGUAAAA=
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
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
for the snapshot buffer.

Drop the outer synchronize_rcu(). The grace period in the ring buffer
helper comes after recording is disabled on every per-CPU buffer
being reset, so it already covers the writers the outer one waited
for.

On a 32-vCPU guest, tracefs writes take (median of three boots of
twenty runs each, range of the boot medians in parentheses; trace_clock
x2 switches the clock twice, the kprobe event cycle adds, enables,
disables and removes one event):

  operation                     before (ms)           after (ms)  change
  clear trace           16.92 (16.82-17.91)    9.93 (9.15-10.25)  -41.3%
  clear instance trace  16.94 (16.48-19.57)    9.98 (8.79-10.23)  -41.1%
  trace_clock x2        47.35 (47.02-47.62)  31.21 (30.47-31.37)  -34.1%
  kprobe event cycle    58.65 (53.78-60.76)  49.16 (48.94-50.14)  -16.2%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 kernel/trace/trace.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f3d603b80a6e2..c7906943d382d 100644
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
@@ -1570,9 +1567,6 @@ void tracing_reset_online_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
 	ring_buffer_reset_online_cpus(buffer);
@@ -1589,9 +1583,6 @@ static void tracing_reset_all_cpus(struct array_buffer *buf)
 
 	ring_buffer_record_disable(buffer);
 
-	/* Make sure all commits have finished */
-	synchronize_rcu();
-
 	buf->time_start = buffer_ftrace_now(buf, buf->cpu);
 
 	ring_buffer_reset(buffer);

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-trace-reset-gp-9fce43750b6d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

