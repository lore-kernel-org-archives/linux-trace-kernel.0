Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638340;
	b=URjSBeKfETTZ8Wn6eXwBe4pJktHx5YXV/jgZ56YbZL9i2JcqxogwXgHT3IS2F9z5O9CC
	 UpoYajU3RBZqMyQ1UQTQC1+A0XMZJOE5e5run0S815wmzcekuT/CGFTO7XGciL1iZd1Jx
	 TKM2+uJYdPDqFB8WrXjnlVIxtBIPB0yZrw+AOTaQG7JU3/jb9kzEDCaoxyGWWkqBRn39q
	 h+jKsJfkUrZ/xcgQq3brXD8Jdm2h2yGol7jPyMrvB37qvB0Otqb6zb+unXZqV2rHXek5S
	 Yw9+UreU/cTKkKWyrgVATyk20Pe3PLBQUrn/4ixg/bwf9ZPosLsWzb5uC/iRwwSXozQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638340;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SE86EP/fLysL059kyLzyeW9kTDOf+fqSA8e0Mwoftaw=;
	b=iwpfwKV/zF/eiOhdYYSLF0imDfImOs4NgTeqV73Gv4hyseNONI5OdjCB6IKAed8OzaqD
	 VEEsHzK+Sv4WjBme6VbH1D035QUlUCyx9Crz72PjAMn1u91+0JKBNB8t/RsPZcjXDjjLS
	 dESwVH2+/dGjkw0mwPetdH3RmR004ehJV2LT0IDVzOh2QOCJxDSZr6sLkVa/LWjIz5MvW
	 XdfrLuBKk/9dEK2E3JS/SPKvnXjBJmNrX9fkoa+R2vLf8NRR/SoyfdLMTTdckgGCvWxIa
	 m2aJDo+qfSsqUbuptRqOEK1M29buMxvE/3NUMd6zZOIqnSOFucqlXZ8E0kfwGN9/Q9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T4Ps0V6+;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED02B606A31D;
	Mon,  7 Dec 2026 10:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED02B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T4Ps0V6+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=SE86EP/fLysL059kyLzyeW9kTDOf+fqSA8e0Mwoftaw=; b=T4Ps0V6+qKQqFLQiymteqwadft
	CK9fRJrniWn0sImRoyild2sWdk8DLLUYD8ZV9mFTZ+u9LF3Ylxu0vcC3VCHMD1Zvjt27Biy7+Mavt
	2Dc0KcdHjum3RdhGG46p+yJZyWnsYhBZTWiP34hjXclvP4A/3XKWNY3l4jAW4DTlFdy11qE0DqaHA
	fjQQMEs/rJjjMKwJ8Iotmz8L+ZTNJZ7YYk1L26FiL69gwMo66YTPZ6BtNnyuz+0ojFgq5o6HpOy5d
	QJ9io81ANQTmouum0qUwaBi1KpSvhVETbVB2LwzE421cGpP9P5MgHMsqMR2oxK55Yl1fuad7YrVsa
	WC5djW7Q==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVhf-00000006kGe-0bWV;
	Mon, 07 Dec 2026 10:12:15 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A67D6300323; Mon, 07 Dec 2026 11:12:14 +0100 (CET)
Date: Mon, 7 Dec 2026 11:12:14 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind
 a rethook
Message-ID: <20261207101214.GJ2668564@noisy.programming.kicks-ass.net>
References: <20261202001852.71375-1-evanfengff@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202001852.71375-1-evanfengff@gmail.com>

On Tue, Dec 01, 2026 at 04:18:52PM -0800, Yifan Feng wrote:
> unwind_recover_ret_addr() asks ftrace_graph_ret_addr() and then
> unwind_recover_rethook() for the original return address. That works
> when the function graph tracer hooks the return of a function after a
> kretprobe did: the stack has return_to_handler(), the shadow stack of
> fgraph has arch_rethook_trampoline() and the rethook node has the
> original address.
> 
> When the kretprobe hooks the return last, the stack has
> arch_rethook_trampoline() and the rethook node has return_to_handler().
> Nothing translates that address, so the stack trace ends there:
> 
>   => rw_verify_area
>   => vfs_read
>   => return_to_handler
> 
> This happens when the kretprobe is registered before the function_graph
> tracer or an fprobe exit handler is enabled for the same function. It
> also happens in the other order when the function is reached by a tail
> call from a traced function, like ksys_read(): the rethook node then
> has the return_to_handler() of the caller.
> 
> Translate the address found in the rethook node with
> ftrace_graph_ret_addr(), and repeat, at most 10 times, while that
> gives the rethook trampoline again. Do it in unwind_recover_rethook(),
> so that the unwinding from pt_regs gets it, too.
> 
> Fixes: 19138af1bd88 ("x86/unwind: Recover kretprobe trampoline entry")
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> v2: the loop stops after 10 rounds, as asked by Steven Rostedt.
> v1: https://lore.kernel.org/r/20261125210905.33319-1-evanfengff@gmail.com
> 
> QEMU: function_graph, fprobe exit and kretprobes on vfs_read()/ksys_read() in 6 orders, stacktrace trigger in rw_verify_area(): complete in 0 of 6 before, 6 of 6 after. kprobes kunit and ftrace selftests (kprobe, dynevent, ftrace) give the same results.
> Found and written with the help of an AI coding assistant.
> 
>  arch/x86/include/asm/unwind.h | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/include/asm/unwind.h b/arch/x86/include/asm/unwind.h
> index 7cede4dc21f0..b12e1556085c 100644
> --- a/arch/x86/include/asm/unwind.h
> +++ b/arch/x86/include/asm/unwind.h
> @@ -108,9 +108,17 @@ unsigned long unwind_recover_rethook(struct unwind_state *state,
>  				     unsigned long addr, unsigned long *addr_p)
>  {
>  #ifdef CONFIG_RETHOOK
> -	if (is_rethook_trampoline(addr))
> -		return rethook_find_ret_addr(state->task, (unsigned long)addr_p,
> +	/*
> +	 * The rethook and the hook of ftrace_graph can sit on top of each
> +	 * other in any order, and more than once after a tail call. Stop
> +	 * after 10 rounds in case a lookup keeps giving the trampoline.
> +	 */
> +	for (int i = 0; i < 10 && is_rethook_trampoline(addr); i++) {
> +		addr = rethook_find_ret_addr(state->task, (unsigned long)addr_p,
>  					     &state->kr_cur);
> +		addr = ftrace_graph_ret_addr(state->task, &state->graph_idx,
> +					     addr, addr_p);
> +	}
>  #endif
>  	return addr;
>  }

So what is the point of unwind_recover_ret_addr() at this point?

And if the unwinder is supposed to handle all this, why is there a
'naked' ftrace_graph_ret_addr() in dumpstack.c ?

Thirdly, since this is all conditional on is_rethook_trampoline(), I
find it very odd we need to go call ftrace_graph_ret_addr(), rather than
rethook_find_ret_addr() doing it all.

IOW, its a sodding mess, please clean up.
