Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352272;
	b=3BWFAYR8iKlwG0ZlVcRiJlhl2rsvbItmOlXVSSoKoxPjmTQktoA6gTaPHFDkr+NATuiN
	 D6F0LnR6cIurscfqxjW2Ijyi/Po9go0Ld5KWSmZM9z6lJybjq7XaHD3upu7MixYeQ82D5
	 1Y6slh6PIT4+X7XJtlZ40qEcsdz8C2yPGW9YyiNEZGWo3+uQmLtFXuCa5AGkDl0gDhAZP
	 5EJYvat24uO2c2xXdOFF78wGm0YThcLqgi0AWLj4pQRWibfbdyR736PvYFX83XZJ5ADZC
	 ygYZ2+Ca/rb2epdGax3Jo/HGE6RbIrv/fI2gEU5ZXfNeQr4SOUuWZwuCs6sLr1rXWuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=URSupf7tCkP205ejd9zWYQK8tasKLrGV1eB+1WBdumo=;
	b=BtY4r+7fah2ctuZVxjWPRyyhozGATt5b9bEbmpkCR1drJQyU01vWleNsp4ySYHswSgOq
	 /AXjVPuxYLC84iWpAXq4XTWhirG19wXUulLSI4AWY/YPhBEoVxu53rGYG7VSiZykPH764
	 rLLn3L1HxPtWw9pgCXTO79Ge0dSlpibcri5/UkgghLRWH0WTrrVaH+5Oy5UgFHdy3i2ku
	 eURdJqX65dxSPp71+V/LXHeZnsGS9/aU3mQriHqH+EZunpyPVPqYqCaIYyv+HA7ri14k4
	 GBHMumHoYzO8PhvUA9gil0e0UmKroMbqfqElfo8DxEwKrSFFpaaXYKO9335PTVion8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjiCvjxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C2C606A322;
	Fri,  4 Dec 2026 02:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjiCvjxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C3701F00897;
	Fri,  4 Dec 2026 02:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352272;
	bh=URSupf7tCkP205ejd9zWYQK8tasKLrGV1eB+1WBdumo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GjiCvjxjC/vib4R9Yphg9fnpx6+DFJ8b3gkUHWSTDqWhCYalDIxORQMllhLPCqpk3
	 +UoR/pdUqqozSKmuTBdY08SKuLvikXRuNJ4CQn6ABRQZM/JMd4onJXSbw1BAwXt3m+
	 +6Vc/8qrRftJDZicB8c7ilcu83GP1jYuYA8YjMxNSRQLe6EBNt1XbJhqJGEuelUPCZ
	 CbmpqaPCPXhN6FwgWqkOeysrCf3aJlwRvkudkYZFC1n9NgiFaURRxAg59bmI98OPnv
	 rtqQMJ77aMlK5usLY7awEb5U7eTn5mBIGZhuhyTSOmxz3uNdGBwCVTKrPsawNRrmhN
	 91m0SjLMd+kOg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: oleg@redhat.com
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Fri, 04 Dec 2026 11:44:26 +0900
Message-ID: <undine-1796352266744387964-ab766a782feebc1f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <axFQUZnsv6VDEjBJ@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com> <179629193610.2709886.11297976479121076597.stgit@mhiramat.c.googlers.com> <axFQUZnsv6VDEjBJ@redhat.com>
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

On Thu, 3 Dec 2026 12:19:45 +0100, Oleg Nesterov <oleg@redhat.com> wrote:
> On 12/03, Masami Hiramatsu (Google) wrote:
> >
> > --- a/kernel/events/uprobes.c
> > +++ b/kernel/events/uprobes.c
[...]
> > -	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
> > +	/* Pairs with the smp_rmb() in prepare_uprobe() and handle_swbp() */
> > +	smp_wmb();
> >  	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
> 
> Acked-by: Oleg Nesterov <oleg@redhat.com>

Thanks for the Ack!

> 
> But I guess we could use test_bit_acquire(UPROBE_COPY_INSN) and
> smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN) ?

Yes, that makes this much cleaner. It avoids an explicit smp_rmb() on the
fast path (and on x86 smp_mb__before_atomic() compiles away since set_bit()
is already ordered).

I'll update prepare_uprobe() and handle_swbp() to use test_bit_acquire()
paired with smp_mb__before_atomic() in v2.

Thank you,

Masami Hiramatsu (Google) <mhiramat@kernel.org>


