Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357600;
	b=085cN8luly/AxsXUtyPKU4QcW1Lpj9vD79H4+PnxByWS5WEzn4WlDZC6XNc1T71cZ+hV
	 BY7DS6ncrnGpF6gHRQ6Y1WFMm3f1L5hasWyDwZK1CwQ3n6ddD9fwUMa++f7lvwop2sj+O
	 q/laYlLI91Rys64AwjkmoyiNREHGg1PcGIVM7dx4eIAyeyaj0c62NaunlfGxj5EU/EnhM
	 gf9sqaOmzTPN46pv1IXGsiBwmSsaposGuIQyliAcGE0FDrExQW2XuvSJGzXB4lGPa9pG0
	 kyI3hyPrqzMy/W0ZIIpXxqFQeWsO/HofL+Y3dev+EmFSSbm+qBg2OJkcSYDLJhHN09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
	b=0FdjvMP7P2AhRTe+X1NZu/f4tKMsrkO2SyOhS7Oab/jqXagofhbH3K1kkKz3p8TUCiF2
	 4AW1sNiVKUlEd9SMU9jD2VxIMQDkksbydGjNUxABszktSqniJsTSR+AzqbFsbyDHdOT0v
	 vjCcAnFvYWCgHDfaEEP67yRE6COmsaVDynOQc/tArbBw7ISp2k/BjwNGUZ0dTRmRtrItN
	 b4fbDg8F745lcbBAi6tkGhZU4iqr6JytvN4PaZbLbdxo2BWq8H3vgDzBRpxopO4ujz5qO
	 +nwQ27SsC1UCDstjvyRbHMmLqSqiOgoEliaxflpSkrc7dl/Q9Derib9h3DHBCXWU1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFED6606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFED6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so3671405ad.2
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357599; x=1796962399; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=NLlrBV6bMjMuuwfqYwX2+aa7wpE1C8Kl9Qe6joNosDnIVdDsAAGzxKblMhOq0alFVg
         98AvHxu3vKrxJhBSmbmZS7h2cWrw65krvmY69OmbKsYUJYW1N47wwTjfEy/D5oa56bLv
         pb6100LI8N6ZZG66g3txUtmcBKh5Z848Ca5+YxIi3WGzFg+LS03A/5r8NlEtby6QSjoC
         02yTg0qgKL3F2Btdr1bLps3NkvEdwiqLJsI+Qo7XdthbaqRP17MCOuTeYNgoz+upWJ6k
         QokM3LNe0S18sIwXwYG3iWcsIgkjHxFAqNY38mRcw3YEy9USl5PoWL1SFhChn5pKAWQc
         UEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357599; x=1796962399;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=kHzAPLKiUlh8ox4YvY/9+0RUrQP9w3tahV2lwTyH7WoH1PYVnYr0wCed54QxxbaNQB
         Vf99giJvrjuypEHKSCILao0RiG0LCBU1/OY1rjYiU8ptC5jv23EX2V9kEQ4oJkqLLtHZ
         R2MHAmpP1wKgemTHdM9AwrjmnxPCUpKze+GdeeRmT39ZPFlQWdHY+0tJ00iBtNcHqZJ7
         +uyYxQFDbrQLbaZDPahjEzWYEz5l4pGlQvB62IBfWOJUQS5lLLfeYvXBMaaUMlkjKm5V
         QaMTMNpSWH4UPVapqS4j3uTjzjM+BSFCHIBzfHiFfQdJXN6+KqKcnRGps5PyEiVh26az
         2+AQ==
X-Forwarded-Encrypted: i=1; AL+hErHqx2WNsYSmNTwBxf8RRSY9jnUozi7T0tYTHhBqbrASJgjDXSOU3q7A2rdOw+XQdrkncLYTghHl2gplNxj2yZDSG10=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aV+DbgVkb641vWxWLaZsAPDCDpzniUBinALIVasEXhT8GGD70
	ofkGr26DHd0NDLlDvpTKaUPXv071bOOjjmJbVuyB/j4lc6WU+kkgkn4n
X-Gm-Gg: AZFdTZfCtlXKI6ja4yd7mAV+jPgg5uCkSNrcc0qICmfhH8OsJabR++20atycWWmn1Zx
	tEIbyOOnQHqlPNcAPKYKs8j8Y5b5ssj1n6Mynko1jFgsqSOBAtAvPToRNpsUjlLmSQw9QvJ5Xdk
	ZjGuQW/CnhkcjcwakblNDu0T6sERQuYLU18gJWfG2+5tny/ULYFJmIhaXXCv4f8vAzBHC3p68Pb
	R+SLWobeky5aD7qQT/wnCkZhebAtjTWOu4TFitR5O/EHhh5rxikqAJ5DvAc7VTrH9RTSq9GWPdK
	j6mnPNDtFU1lgUjsexfeQ7Kmr/YB7TJuQH06mHHV256fhglSdZARgn5+3ELlQIw5na0c9lopmu2
	XSs5HBc6z31bFVb7cUKj+1cWzta2W1WAljXOQw7vWkMS1mzEb4ov26CWH/3E9SACgrkeDk48iH8
	EVwQRigumyNuvx/fnnNl/hJFyGu+Vy2BtkJ5HLTXKdeNN/pp4faPYRkdrFNmy25eXA3UIO64J7J
	vlr9IweE5yT6HBMp2ZjYUlDnkIcMLGLIruBXlk4lpeIBXs6qVzUGhpUjKL1V7hO4Uv2EK0DDiHZ
	28fkNj9RkmUQDuGxLQtXeJoyqa5eXt6FEGIDKUTtXZFoq/8lkatsx9si5D0qM/YoDnZrhvWpZ5W
	Zn1FdivJVkLzHNuQLFy6Xq0gq3qaPwGXjFoE=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr6466795ad.31.1796357598724;
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm642969b3a.19.2026.12.03.20.13.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:13:17 +0000
Message-Id: <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
Subject: Re: [PATCH v2 15/16] selftests/membarrier: Check the memory
 barriers of each thread
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter Zijlstra"
 <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Aniket Gattani"
 <aniketgattani@google.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 <bpf@vger.kernel.org>, "Naveen N Rao" <naveen@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com> <20261127185822.158216-16-mathieu.desnoyers@efficios.com> <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com> <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:44 AM Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:
> Is this split acceptable to you? Or do you see a way to observe the
> scheduler barrier without kprobes on instructions?

Split is fine. I don't insist, but try get rid of kprobes...
sched_switch sets OWES_BARRIER in two cases. On x86-64:

  prev->mm    barrier after the store to rq->curr    hook
  ----------  -------------------------------------  ----------------
  another mm  write_cr3() in switch_mm_irqs_off()    tp_btf/tlb_flush
  NULL        mmdrop_lazy_tlb_sched() in             none
              finish_task_switch()

Another mm: loaded_mm != next.

NULL: I don't see a hook, but it's one branch.

Then read_kernel(), scan_function(), probe_sites(), sites[], the
cookies and the "probe hits were lost" warning can go away.
What is lost is the sync_core() check of patch 16 after a kernel thread.

tlb_flush is defined on x86 only. Hence the "?" in SEC(). Turn autoload
on for x86.

/* switch_mm_irqs_off() wrote CR3. */
SEC("?tp_btf/tlb_flush")
int BPF_PROG(tlb_flush, int reason)
{
	struct cpu_state *state;
	__u32 zero = 0;

	if (reason != TLB_FLUSH_ON_TASK_SWITCH)
		return 0;
	state = bpf_map_lookup_elem(&cpu_state, &zero);
	if (state)
		state->owed = 0;
	return 0;
}
