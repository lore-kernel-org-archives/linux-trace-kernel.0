Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650416;
	b=bKGEJHXczhIVZhJoe2xpP6MK5FPf116dkTSUWGlzJ7PkWbwi1lt8+OzAsZ4aFMImrVts
	 mVTBMhkw5GNhwgqUu4C17pexX4YzqLEyxUB9yim6B/kc8GHuImjpYWHDsCc77bhN1J1dZ
	 +a8WjWPooL+XBK6Li42SfjBDEjpy/FxVuqvx5ZajqT79tO+A8kMgETPR5DtEdJ6V2rIl3
	 7VQaWV7mutoT1Eq9+LbbttVRK3E+u+uvRJQAAs4xzuUWavqKjfmdq+7VFCBha1u4y78/n
	 CXsqVfjX1bNBPcDPVuN8hhZZbx9uVBaYSVctGoNouyI7lELy2+m7JG82wJDBYOx0fcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
	b=aMoVuaURPOfrd4QEWAd4800JSr11gnp+s+8pcxsT2QGS2JIdpILr9I575wBLsKk9XAXB
	 7cv3p04Qs1Q99IZ6NS8tMnTmKkQL4P6GkojRdCnZGZj8xpISsWT1IGp5qRqwjMq8avy17
	 dAv3YmaJDMHDVJ/tDAV0Hi8CYHeALCexePNHxSArUt82PEQvPlHPZ0pEdmq4hWjw39fLN
	 mFDNk3psch3g3ZnTgDa4567CrjbD4MJka6hHSmXH/t/0DI02v6udUdHSGNguUPyndpIzO
	 80FZXz2rAQ/UXGQb3bQV6YFGa2f7iDw+Q062cDLs5O7ULI+c98roYmOBITIbOrfybPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClllDAET;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F81606A339
	for <linux-trace-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F81606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClllDAET
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so15439595e9.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797650415; x=1798255215; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=ClllDAETJH7I8GiCYx/rJfOLWu2xGCN6Pk9cgOeuVbh888limRWPiX47QoAiZIFWpK
         EkqtEujgOxJeztC0gHKDFwmnVHcmzQ7cu/4luUq8qErY0JNTCnhue5vT7OLD1VXlQjQg
         h7+o1Uc5EbUYyzTkQLoSsVGCJiVzBFbQbIRQBRIgE/AamgJBGzxoe2lU6ozM5YKXLi5H
         LS4FrysajMS2CKL5J41reDQ7XbgwvdMhiGcFQNFv0qPCK9w8GkzomxJmcm0m/bpZ/mLP
         HsGzS8IttzYS9T8CqXJR3hMxizPMy1KNNP3Z6eWloHzwYCB73/UDIHOcO863vRNOMxPM
         StbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650415; x=1798255215;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WnLs2/y99z9XW6qnRAwKmnOdGTNOddUocB55/0zKQmo=;
        b=mUb8eCLuAJNNBlvwLat0AqAyUAQoYW/gEnf2tUWWmJW3HqUoyIFNLgw6QuRhq2cFhA
         lRRKyYUGIB7CsaPHGFnbwSuGkXmx0vp3N/Vc5TNWD4ej0YYdRdLprzcg3XzIj007KiA5
         C/el0dW4ZJDl9cw4YomXYHNMfN7Ks9sMwqVjeg2DYf3jtNyrAEb3W8oh0H5Q/DevtYJd
         spH5rFXi7GxJbIS884tLW40cbC1oGgaw7HJV56xeGc/18SQGbKoXma7vwKdvUN5/Zwq9
         Gsri8/7AaeRHuMEpkOKla+RWiGGN11QrP/DeZ6itP7MeP/7A6izviu1t5bL3qPCOqWU0
         RI1A==
X-Forwarded-Encrypted: i=1; AL+hErFMztkdEgcaaJCFS5OODN956aUv+Aa0Uc3juME5PDVrbFQ3saQCT+MUPjDGbdKQS8WGTNkpDfHbsRF23ivYW65nHtI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1EjmTHMCmZQdMpd48MGFJh7oqJ8ghsvmnJXNDJzs+O0s59TFU
	VmZJSu5Hr9GyMNCVJ3f0oKKZ7ZcbvvgWBg9qOrRg2OqgpkFlmdL7sDcd
X-Gm-Gg: AZFdTZfFBCBpAkZRe9yuu0vVuydAI7JOKDYel+K+/1vIOvV5b86wSeGpNi6CPO+0fyS
	z6F1XwMhL3JWCNU8pOU05sSkg3MBF5bIJoo6txts2+zlXRd8xI4g/0rsn/tF4gkQ8AsRxqy6bYe
	x4r8F7soTf/9W+lJaPc7YfKIuOTb5jI5WecUb0awkv/K5N/VMpkSdp0H/O6ZsXkeGEDK+XlLmve
	f3Jc/0SRHj4Yh64xiJr2D0R117r22VulOmODusNH+D5EChVZMDTGuu63M2w7bVXaSvzz5EEsiS8
	luRrnNx9qPzrX17UWpwHqBdqVaAunpWxuWOdU0v+1/+Oxf7WsYatgDHhBMpI3WCfP428YEI+6pz
	oddG++aZARClKMRXJRVKeGJpnyLm5xWUex/cXYDgszzbjTLb1Omv5l26tE4oFCeJpF9gdBey760
	YzxBu8hBCfH0xZHplCmHteYmODvWRINcuha4TEr2cK5AHgYr6i4qBz3vuTfXNLBXcvhBVKRHZI4
	4NVfQj2wy0F7KjXjcqA4gcj1Du9RDTQLF4aCs4cE8gEcxKqoOU/khAtiUHwCodGIiU8YJWZ+I15
	hOzuDvaanYoIF3AZDqvEnF1tFlSVd3UaI43NA6F7/dnRkzrRRZ2kN0DRIlSKlaZwmemGP5UkULv
	eQdEZIafx6ELf9gtHEqIK9fMluVLlQ5ZvS5wgVhd66HA49q/2gv/YpM9xQdfbeavh3YeWEEmuco
	uURGgwmXKgb1ActMMt1JPu+E0FQoCmjECDP+EM8T/WTNqRY+Ska9E/
X-Received: by 2002:a05:600c:34d6:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bdb24edcefmr4409445e9.3.1797650414768;
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Received: from MacBook-Pro-von-Karl (dynamic-2a02-3100-b03a-9601-5141-2186-82cc-84e3.310.pool.telefonica.de. [2a02:3100:b03a:9601:5141:2186:82cc:84e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm37711565e9.11.2026.12.18.19.20.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:20:14 -0800 (PST)
Date: Sat, 19 Dec 2026 04:20:11 +0100
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Thomas Gleixner <tglx@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Andy Lutomirski <luto@kernel.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Wen Yang <wen.yang@linux.dev>, 
	linux-trace-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/9] rv: Verify generic IRQ context transitions
Message-ID: <ayX2H42VSuCT45AQ@gmail.com>
References: <20261107171252.25090-1-kmehltretter@gmail.com>
 <9419fa94de8acc8f1ae445004b77d20d0be3e98e.camel@redhat.com>
 <awq_lh1x7P6NQrx8@gmail.com>
 <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <38172c3464dce707eba16c238d05aeb0c7a2655b.camel@redhat.com>

On Mon, Dec 14, 2026 at 09:59:07AM +0100, Gabriele Monaco wrote:
> > For irqstate, I injected faults on arm64 and x86_64, with and without
> > lockdep, and went through past IRQ context fixes:
> 
> How do you inject faults? Do you change the code to allow some unexpected event
> ordering? Or simply simulate events in the model?

I patched each fault into the kernel code and booted the modified
kernels in QEMU. The monitor saw the events the patched code emitted.

> So if we see something like this on a real run, do you see a potential kernel
> bug tied to it? Or only wrong tracepoint reporting?

On arm64 I paired irq_enter_rcu() with __irq_exit_raw() on every
1000th call to the exit wrapper per CPU. That balances the hardirq
count and annotation but skips the pending softirq check and
tick_irq_exit(). There was no generic exit to trace.

irqstate reported a new hardirq entry while still in hardirq context.
So a caller choosing the wrong helper is enough, without any broken
tracepoint. A missing exit hook would give the same report, though. I
haven't found a real instance of that pairing.

> > - A leaked PREEMPT_RT serving-softirq bit was reported first by RCU or
> >   lockdep, even with lockdep compiled out.
> 
> Do you mean even without lockdep, RCU would eventually report it?

Yes, in all four RT runs with lockdep compiled out, two with irqstate
enabled and two without. I skipped the decrement of
current->softirq_disable_cnt after the softirq exit event. That also
skipped migrate_enable() and rcu_read_unlock().

rcu_note_context_switch() warned on a voluntary switch inside the RCU
read-side section. In the two monitored runs irqstate later reported
softirq_suspend from idle.

> What bugs are you referring to? Can you think of what is the rule that is
> essentially violated? Would that fit an RV model (e.g. DA/HA or LTL)?
> 

In commit f1a83e652bed ("lockdep: Correctly annotate hardirq context
in irq_exit()") the rule is that locks taken in tick_irq_exit() still
need hardirq attribution. I moved lockdep_hardirq_exit() to the start
of __irq_exit_rcu(). v2 and lockdep's own checks stayed silent. An
added lockdep_assert_in_irq() caught it, but that needs lockdep.

So I tried one more arm64 RT build with IRQSOFF_TRACER=y and
LOCKDEP=n. An extra check in the exit probe found hardirq_context zero
with hardirq depth one. A local WARN_ON_ONCE() comparing the counts
after tick_irq_exit() also caught it with irqstate disabled.

For commit 0a0e0829f990 ("nohz: Fix missing tick reprogram when
interrupting an inline softirq"), an IRQ interrupting a softirq
started by local_bh_enable() can't rely on an outer IRQ exit to
reprogram the tick. We'd need to observe when the tick needs
reassessment and whether it gets one before return.

Overall, I haven't shown that v2 catches a bug taht otherwise needs
lockdep to find.

RV itself might have a use for the entry hook. On x86, sts and nrp
miss IRQ entry for vectors with neither an irq action nor a vector
tracepoint, for example the KVM posted-interrupt wakeup vector.

I forced that vector into the scheduler windows where this matters:

  sts/nrp subscribed to                false reports
  all existing x86 vector tracepoints  18 of 18
  entry hook + reschedule_entry         0 of 17

For nrp the extra entries also hide a second preemption without
need_resched (the nested preemption caveat in the docs), so it fits
sts better.

Lot more details:

https://github.com/kmehltretter82/linux-rv-lean/blob/766a3b52b6133469067fa68b25c03deafc29104f/formal/upstream-rv-audit/irq-observability/REPORT.md

Thanks,
Karl

