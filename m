Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518518;
	b=YFeoMyN72/mWW3jX7AgjTv8riPay0ug+OuthshQLoF3UYm7Q+FTR7eCxQll0vOvNxK07
	 JCnqwBZKBvoFJfwP7Pn+35Bzt7rlq+tpsBjrHU28U5Lr3BF3ifsaC0+yJQSZkr5Dkq9lq
	 5Wz/I5kuZ9LnFH+Iyfjk7BXeiyqro69s9eX3tBBIjDN0wv2TJ6jMxiW4JLLe+LADyLdZS
	 RoN5TXmh2YPOgdBgU8pREN1Do+bQSZ34DVyafLkYcxA7ZZq1wpru/tO7/t3qmSisf/aZm
	 L1SQ3XZ0m/vwNOgxyG1QtvbBNy1gbHAgvOp0jEOZWOagKAXUIr5fBXmr0yw8FCh38KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518518;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:X-Rspamd-Server:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=lFzBS3hCMGk+YFj6oqJ7CDIe9aDmQV73Iz0JS1OWBL0=;
	b=sCKctjFWuourvFmv3n6BqC0VAPoZkBbQvCm8XMOVoMuT7n7P9g1rCxA0quDQ0zpeGir2
	 mw+peIO4NwJQuSQiGrx3YdDcMsFiQwjpwAvafMtGM8aucshUFIN0YshiRLALDbQ6pZaXM
	 KW13r+duDZt/1jutr2jOv1dwRPn+jeR9laBH87kARInH7MKMHNX6l7m/CnsOQZOt1byHb
	 zMdfaGwRAtbGDagbArZEpX8QRXRTy9uhynW9t4ax0nAPsN6uK43PosA4c/SsOdhUfMC1B
	 PnEEHacHxHlzRZH3G9MHx+ypbGJVxBEMH3swj4jA4FPmMVhSXb7h5UH8yEDUwxcQBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iCM+5Y5O;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA60606A31D;
	Thu, 17 Dec 2026 14:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA60606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=iCM+5Y5O
Received: from omf06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A43381A02D6;
	Thu, 17 Dec 2026 14:41:55 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf06.hostedemail.com (Postfix) with ESMTPA id D335120010;
	Thu, 17 Dec 2026 14:41:53 +0000 (UTC)
Date: Thu, 17 Dec 2026 09:41:52 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: LKML <linux-kernel@vger.kernel.org>, Linux Trace Kernel
 <linux-trace-kernel@vger.kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, David Laight
 <david.laight.linux@gmail.com>, Liu Zhenlong <dragonliu2018@gmail.com>
Subject: [PATCH] tracing: Fix comment and code about the filter prog_entry
 protection
Message-ID: <20261217094152.2145c5a3@gandalf.local.home>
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
X-Rspamd-Queue-Id: D335120010
X-Stat-Signature: 9tnapr44sjzfihm46w3nnqraz3a7a97m
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX186+RFCRN55ffNEPuShxlY5AcFNLw9K1g0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=lFzBS3hCMGk+YFj6oqJ7CDIe9aDmQV73Iz0JS1OWBL0=; b=iCM+5Y5ONJUSItNKTVhdneBYJ15qEPaC8a+Hw9FMO8TrkR1/Cu+HvwlJY+VbpVrsSFOs2kWccYuwjqCJtmowF7kCHdxD1ns0he0d0j/8yTU8KV/F8JcqRr3YTtzgVe0yZ8JFLGQTot1k0DapQ4bwSR6Q5URpYiVQTmFk0xQ8kkY=
X-HE-Tag: 1797518513-366319
X-HE-Meta: U2FsdGVkX19yFcXBrsCsY/SyqjBpp24aOfhnoHW9dRIje7EVcJevc2xMS3BrqoFfhF7Z1wH3wdVspzoWxJWOZe0iE5utEFg+dB1W6hlQn+WWDqXFniVEjgqvOHjVw1qxK8dB35LRPhX8Fnt9xB+/Nz1aaqrZF2JxsHgh8Y9AH0Jgb2Y0JWifhVUwCX7jGOFex/hACGpOavLhHpDX9eOan7hP90vAOYTOxS+YQ6Tg0vfNZb695IeakkkIyHHz/Pw3j/mAKf2YTuTT1jiO9L6Ge5Qbyx26VClPd1kNMifEauY0sX2z3xXnj+jJNLloBy6HBiJ+wI3fYz7ctkxx2cgfzOR9F285c2D0+rmESly0Pinh1gwomv52yS/L+Pri3DQvGZbakYAZksBfFxn/ZhcSUAUDtfYS/l4ad0aY676JDeA=

From: Steven Rostedt <rostedt@goodmis.org>

When tracepoints callbacks became preemptable and protected via the
tracepoint_srcu SRCU variable, changes were made to the tracing system to
reflect that change. One of those changes was to change the reading of the
prog_entry for the filter logic from using rcu_dereference_sched() to
rcu_dereference_raw() with an added comment about it being protected by
preempt_disable or the tracepoint SRCU. This is incorrect as all accesses
to the event that it is filtering still requires preempt disabling.

This is confusing, so revert that part of the change that added the
comment and switched to using rcu_dereference_raw().

Fixes: e0a568dcd18bd ("tracing: Fix synchronizing to event changes with tracepoint_synchronize_unregister()")
Reported-by: David Laight <david.laight.linux@gmail.com>
Closes: https://lore.kernel.org/all/20261217105918.08bd82eb@pumpkin/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_filter.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 588215f7252f..03aae608c185 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1233,8 +1233,7 @@ int filter_match_preds(struct event_filter *filter, void *rec)
 	if (!filter)
 		return 1;
 
-	/* Protected by either SRCU(tracepoint_srcu) or preempt_disable */
-	prog = rcu_dereference_raw(filter->prog);
+	prog = rcu_dereference_sched(filter->prog);
 	if (!prog)
 		return 1;
 
-- 
2.53.0

