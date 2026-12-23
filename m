Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993355;
	b=cY8qEdm2J1UPp9YwYWXQxPzFssU+MqQ5byI/vmaWmMEPprz2e1o+Fw0vl9CNpefHZXJj
	 u4/Gbuean/op1q7NRhsNoNQhg+rUPS9WL3fwKjtKgR2zbQz1SEx5TwMeAq0mWaqKOIGk9
	 6pEjmAjUbhrvBnntVPNzaEGz3sygrhVz93zvxSDPYhdC7YVFZKAPTiqLNERercwOdB3gF
	 SjcqGCYGnKGK4xk8zn3tRyzmi7rfRCNrOpWCoSRyPEOh4HViCf8iYLZ0o1LOC5CMMXGr9
	 0cdIUWZuK5kzkFFgki+x5Cbl6CAYCKWH8K9dZ8Vt9JkCU5f7u22QAOb3yNkwHJAO6OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993355;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=zrzzmTGYxduUnOfv4dQdlmX+DNpwzQ9ZDsz9lVdQNyE=;
	b=bdm6vf8x00dhUCsosqO0DFWuW3HvPQV4GJhXo6+P5MgqeRoYxvXf5Yr7XuhtpgYaeyEO
	 NF8UqHJ6qV0nKfX7Qxnhi77BO1m8tAgM+XIUF8MBbJC616i5JEW/ElA2md0lLrcttsnb9
	 4TV9tWTraPUig/mlddtO2Y8mBNcXhAVe4XIWA1g9jBp78tFBOc38L9AkiR4FecEptWd/q
	 1oWfrI0fo7rtxbznvuDeoYX/V/N1L+vK73VTH4KZ4i8X2QM3WKMnT3RpTHWBrp6xRZOm0
	 2fiuJT27bxl7bhlCPzvNctMt9l2mIPZbqV6x2h6J+eyXlTdmzQI78HL0NF9odp4eKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kg3uSw7y;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5112606A334
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5112606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Kg3uSw7y
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GY+wJbYXGnYVp9526P7tL9as5PFHW3czt+h8qRc9XaY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797993352; v=1; x=1798598152;
 b=Kg3uSw7yQvJHjDhgvgPV+CAo4G/wtm2RY6D4KDHTZerIcf0TxhirzAiXYW0VbxKkakWkrDPe
 B2qRDsxfN8OSqVaAxudszvLQbUnJOVBGchrAzygFqhxhnu871MNCIXqpw9ux+CNdwdEA7wux+Bo
 pDFGFHrg0N3k9j6pCOqInT1E=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 528608a471aac920;
	Wed, 23 Dec 2026 02:35:52 +0000
X-Mizu-Trace-ID: 528608a471aac920
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v3 0/2] tracing: Reset ring buffers with a single grace
 period
Date: Tue, 22 Dec 2026 21:35:43 -0500
Message-Id: <20261222-feat-trace-reset-gp-v3-0-c9d213a6d8af@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAH8zK2sC/33NQQ6CMBCF4auQrh3DtEDRlfcwLkoZYBKDpK0Nh
 nB3CysWxuX/kvlmEZ4ckxfXbBGOInt+jSnUKRN2MGNPwG1qIXNZoZQ5dGQCBGcsgSNPAfoJLp2
 lQukyb6pWpMvJUcfzrt4fqQf24eU++5OI2/rfiwgIZaPrgjQqbeXtyeN7PrcUxeZFeTTwtyGTg
 WRLo2tl0DRHY13XL7Z0QRb6AAAA
To: Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Vincent Donnefort <vdonnefort@google.com>, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

Resetting a trace buffer waits for two grace periods back to back, one in
trace.c and one in the ring buffer reset helpers.

The outer one also waits for a ring_buffer_swap_cpu() that has already
passed its checks, which the helpers do not handle on their own. Patch 1
makes the helpers safe against such a swap, and patch 2 drops the outer
grace period.

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V2 -> V3:
- Add patch 1: without the outer grace period, a concurrent
  ring_buffer_swap_cpu() could leave a per-CPU buffer with recording and
  resizing disabled, or get the wrong buffer reset (Sashiko review)

V1 -> V2:
- Read time_start after the reset so events left on a CPU that went
  offline mid-reset stay filtered (Vincent Donnefort, Sashiko review)
- Name the tracing tools that reset the buffer on every session
  (Vincent Donnefort)

v2: https://lore.kernel.org/r/20261221-feat-trace-reset-gp-v2-1-1ec5a783a1ab@linux.dev
v1: https://lore.kernel.org/r/20261220-feat-trace-reset-gp-v1-1-5b784e7137c2@linux.dev

---
Qiliang Yuan (2):
      ring-buffer: Look up per-CPU buffers after the reset grace period
      tracing: Drop the grace period before resetting a ring buffer

 kernel/trace/ring_buffer.c | 104 ++++++++++++++-------------------------------
 kernel/trace/trace.c       |  13 +-----
 2 files changed, 34 insertions(+), 83 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261220-feat-trace-reset-gp-9fce43750b6d

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

