Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352902;
	b=HTtdcg5x2neMcxopmBm0OdhBkkoQXSO/+txF4TbNvqTWSss2VN9IDBs7zZ2bmFrvjfVA
	 H6t4H+tZ+o/YnXFFJszBFcgdPvPy029d9/ATmMUlo8J6whLZQFIhgxjPzA61uqYuJp1zi
	 YM7qhXBhL4oNHu7dbRkwif79ysXZBqsjkTFNTHzwiWVC18My42Xx1hDPNSwSwZEcZDB6B
	 KpZjR0BracPvaoJlolRjtjDY+o01sl16nyNrJq/kMHmey093SRHJwGSDGLo8WiXhPc2r9
	 Ileem6LehLEdJPg98wejQYbIs7WSXPl2IrP72Ukil6y9iQ/2OUJ+IKIpdc16sTZYe3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nmxy6s5/s+vN0a8UGvV4+CHg3qilvjxueYuHrk6i28k=;
	b=CSaJOoVcfJjgZRueuKw77xO2/xmpT16XCPOBjgzByAuxWfNxyZKUzmTDieqN4LasW4MQ
	 0jwH3QiFFpiCb4fJrDDniuBKlNUCBAqYncXHMdMYS/WNV9jjGg4phIgg3PEiW6s3aHjg4
	 +7O7wunUY0ykN0+7179NLG+SIyZi4WPDx3kd32Wx8bWsBMkh1gS5OnrjWTS2k1RBZ9KeC
	 fQviQanJ5xqEcACXFbpIyabg0u/upIKDAGs9pixb0bVnxiSaKlv5B6aupmClV6+kQOFEK
	 Aumk+2FCiJTI433tyuJxlRM/tvcpmBsU428emrhcPPSAEND09yJpQQ+pDLdsCejx8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNgHZWb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662F2606A322;
	Fri,  4 Dec 2026 02:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNgHZWb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE061F00935;
	Fri,  4 Dec 2026 02:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352901;
	bh=nmxy6s5/s+vN0a8UGvV4+CHg3qilvjxueYuHrk6i28k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DNgHZWb0ugQDP8U7/46te7RlwVOZp96rWooVA8wtJYKrIUsUrE1Ep04r4LgIOU+Yh
	 VNqh48cGfrRkleDV4FfFAeSSAUllEacppkPhjOq/Vzy/rmoCVHqV0GcgJNcLWg7mOu
	 o04kloD6NMI4ap5cK9jhW4dI2xKwJXewxAQivUn743l9xXH3vgB5DL868W7dBtGoT5
	 bqLlXHZlhprsfwcBVwPIdWX9cxk0Ma8p9MThV6AkTqqnKcNvGAMs/Prxxp25d1S+VU
	 6BNVWvxPxtOUIBvYk8xWmdw06eyE64u91ByBdVP/26Zf+433h0lGcUNOC1eA+8cLbx
	 2QuY1vW9AxXzw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: oleg@redhat.com
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 2/2] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
Date: Fri, 04 Dec 2026 11:54:57 +0900
Message-ID: <undine-1796352897212403480-a86812975f777e70@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <axFZeslQUWCfJ1Ac@redhat.com>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com> <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com> <axFZeslQUWCfJ1Ac@redhat.com>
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

On Thu, 3 Dec 2026 12:58:50 +0100, Oleg Nesterov <oleg@redhat.com> wrote:
> On 12/03, Masami Hiramatsu (Google) wrote:
> >
> > @@ -1194,6 +1197,19 @@ static int remove_breakpoint(struct uprobe *uprobe, struct vm_area_struct *vma,
> >  {
> >  	struct mm_struct *mm = vma->vm_mm;
> >  
> > +	/* No breakpoint was ever installed if prepare_uprobe() never succeeded */
> > +	if (!test_bit(UPROBE_COPY_INSN, &uprobe->flags))
> > +		return 0;
> > +
> > +	/*
> > +	 * Pairs with the smp_wmb() in prepare_uprobe().
> > +	 *
> > +	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
> > +	 * we must also see the stores to &uprobe->arch before
> > +	 * set_orig_insn() reads them.
> > +	 */
> > +	smp_rmb();
> 
> Acked-by: Oleg Nesterov <oleg@redhat.com>
> 

Thanks!

> But again, it can use test_bit_acquire() unless I am confused.

Ah, indeed. I'll switch this to test_bit_acquire() in v2 too.

> 
> And perhaps it would be better to change uprobe_unregister_nosync()
> to check UPROBE_COPY_INSN once?

Hm, I think keeping the check in remove_breakpoint() is safer for 3
reasons:
 - It can race with uprobe_mmap() and then makes an orphaned
   breakpoint. (uprobe_mmap() does not take register_rwsem.)
   Since remove_breakpoint() is called under mmap_write_lock(mm),
   it can avoid such race.
 - uprobe_apply(uprobe, uc, false) also calls register_for_each_vma() ->
   remove_breakpoint().
 - As Sashiko pointed out on this patch, if MMF_HAS_UPROBES is still set on
   an mm, remove_breakpoint() still needs to set MMF_RECALC_UPROBES before
   skipping set_orig_insn().

> 
> In any case UPROBE_COPY_INSN must die ;) see the TODO comment in
> prepare_uprobe().

Agreed. Since this may involve bigger refactoring across arch dependent
code, that should be done later.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

