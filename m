Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645385;
	b=GtEj8VyMZxgspW6CMFZUKikRg+vG0Gv+7+TCfmWN7QvmIbTHGVLaMLGRNZxeOeDsH86i
	 kIqQZp84xobenwVn1jsIE4qsiZOxChOVZ9R+n81O0gtwNn+dj9E/Ejqn0Fu0lYDUhL1ik
	 h5IPKnjGrR78CcxwKtWvEe7Y6DG/2pGOygHErqpfr+aI9IDY6eavYhEfzjDaTlZGgJBaU
	 0zqu5By5M/sEJfHdlSVi38DGzrHpkwQ3xXmmxt+olK6yLksUmOYF5txYeMOlCwJqqaEQu
	 APfAn56LdjKSwnJ+454yPSrk+pdIh2syyyZHR2451+ATJlYXD/zFGy2BzkHlUUI5PVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645385;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=RNGv8qMKM5ut4axKtRhvuG7qS5ZxUWdElDEr3shPEfo=;
	b=2zU9M7PwLL4M+wKdYGY27Cw+nlBDMfYyQ/KoJWZ2xGlZ06Fcw9G8XOqFIH665VrwdZs/
	 zVk1PCnyF+PJCc0oHAbfPYIzVXQrPKwh2CVAAoGdP50W9OGDYHXfZDP/YkU7bOxcZFq7L
	 1p6b08gsBWicUobTZGYNG8Jg6gp/x1h1A4EahEb/G7TMYIO7xkHz+5dPKn+3FB2CZg141
	 BReOVYStU7HAbgI5G7I6T/JBagMSpFj0/u+iQKzonKEiXZW75azVPHDZNS/BpOclt7bJk
	 7D+j768x6A6Ymi5ZS8gan1O1TfyfX0jTS5RKjk/RONoahnY1lL2PgvH8n3OrUTPNQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CADStTvR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="1Vpk/TW5";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A087606A31F;
	Mon,  7 Dec 2026 12:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A087606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CADStTvR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1Vpk/TW5
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796645383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RNGv8qMKM5ut4axKtRhvuG7qS5ZxUWdElDEr3shPEfo=;
	b=CADStTvRJFmJZsNFFt8pZubl+zyk9RStnMqVz7jORRXoyN/rws8djniQTWt5tYCcUVmZL7
	QSWdQ33dOOiulyrzCBRsv8MspjXQBelyTlPGo/DjF+YhhGJh/icbTv78nNVqjIJAc85/HI
	3VkX2JIRMsrJ8/Ibe9X6UDN41/vG+LcSXwUyBaH1OgI9biCIuoggB8yYeMKG/v4j9z+zSx
	9KKs8uQxPs64JHGJ2h1QoqlQwwgdu5FQIfhNRiU9CNgpj82i3JZ2jyCjSYGfZSPuqCbdrR
	Olf3HTCcNAcTL+M15l73Jss+hO/5UeGTAuqnAyc6tGz5CRsiN42HXFXxA8QUmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796645383;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=RNGv8qMKM5ut4axKtRhvuG7qS5ZxUWdElDEr3shPEfo=;
	b=1Vpk/TW57mTvMqhQoDgSQDE52dh3JDpvP7vLzvmEWCHN2cjDS9OGLtRVEBAe+zvkssYn0N
	OvFhKjQcvEOj6VDg==
To: Gabriele Monaco <gmonaco@redhat.com>, Karl Mehltretter
 <kmehltretter@gmail.com>, Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: Normalize opid IRQ state to a boolean
In-Reply-To: <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
References: <20261020035158.90190-1-kmehltretter@gmail.com>
 <87zeuixj7t.fsf@yellow.woof>
 <2ba80e37f3e5c025e5c0fb61a1a8d59c2859e741.camel@redhat.com>
Date: Mon, 07 Dec 2026 13:09:41 +0100
Message-ID: <87y0a1s35m.fsf@yellow.woof>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Gabriele Monaco <gmonaco@redhat.com> writes:
> I think I would still send this patch in the next pull request, probably in the
> next couple of days after a few public holidays.
>
> Do you believe this should be dropped for now until there's a clear Ack/Nack to
> your change to bool?

No, go for this one. Waiting for that will probably take a while.

Although thinking about this again, I think perhaps we should do the
"usual" bool evaluation and not compare to 1, see the diff below. But
I'm okay with taking this patch for now, I will think about this later.

diff --git a/Documentation/trace/rv/monitor_sched.rst b/Documentation/trace/rv/monitor_sched.rst
index d3ba7edc202f..27b5784d9613 100644
--- a/Documentation/trace/rv/monitor_sched.rst
+++ b/Documentation/trace/rv/monitor_sched.rst
@@ -355,8 +355,8 @@ constraints when processing the events::
    |
    |
    v
- #=========#   sched_need_resched;irq_off == 1
- H         H   sched_waking;irq_off == 1 && preempt_off == 1
+ #=========#   sched_need_resched;irq_off
+ H         H   sched_waking;irq_off && preempt_off
  H   any   H ------------------------------------------------+
  H         H                                                 |
  H         H <-----------------------------------------------+
diff --git a/tools/verification/models/sched/opid.dot b/tools/verification/models/sched/opid.dot
index 511051fce430..04192f709403 100644
--- a/tools/verification/models/sched/opid.dot
+++ b/tools/verification/models/sched/opid.dot
@@ -5,7 +5,7 @@ digraph state_automaton {
 	{node [shape = doublecircle] "any"};
 	"__init_any" -> "any";
 	"any" [label = "any", color = green3];
-	"any" -> "any" [ label = "sched_need_resched;irq_off == 1\nsched_waking;irq_off == 1 && preempt_off == 1" ];
+	"any" -> "any" [ label = "sched_need_resched;irq_off\nsched_waking;irq_off && preempt_off" ];
 	{ rank = min ;
 		"__init_any";
 		"any";
diff --git a/tools/verification/rvgen/rvgen/automata.py b/tools/verification/rvgen/rvgen/automata.py
index fd37ce304276..7d7a42329ba4 100644
--- a/tools/verification/rvgen/rvgen/automata.py
+++ b/tools/verification/rvgen/rvgen/automata.py
@@ -215,7 +215,7 @@ class ConstraintRule:
 
         OP: "&&" | "||"
 
-        condition: ENV CMP_OP VAL UNIT?
+        condition: ENV (CMP_OP VAL UNIT?)?
 
         ENV: CNAME
 
