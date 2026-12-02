Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221098;
	b=guSUvi53lG3vRqVKKsHtDxtO9s9qJe3r3Xno0k+/dDY03yvjUVTsZOCV5oonOM3Buhra
	 cbbduAfs5ylszUagoB7wYd7A1WidSiN9DJrK4JAz0bgyg9e7rVMZNq3AZoGwpd+9rXFVP
	 favwQBCXv8Vvm1rF8oTr/NN6hV1sebOPSoR7b/UPeMY55vsEHs39sfmemzqur/sS6w+rN
	 EsSILySK5deRudd+wIZ5SxJBdH7zIans51oYoUAsqrmfN85CQbE/pWEwoO0hLHTIqEweN
	 77OPXzeBwSNOjVnh1XVzOaWaCaiw8GhiIXpVUG9UJ9UbnnAC0+IaF7u5zZiLbxGZkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221098;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=8xKtRs6j6pKnn9za5KaVL5L8MnigKmbEXKwMjmx0/Is=;
	b=zaSG1+EYqRVYQEsqamH8nfKUapqINnk84rAREjGno2EiJds3VM7aDZk2FSWcxcVzJHKO
	 SxycEwDQwKPake4auuYUFZkfLFHwgHZeF34vY/ozrySpAJjYprI9pPBlLHpCGYLqr3PS4
	 AiJDkUsC+yyYbIfSiM6Ri2a9OMpz87ufRKDz2WRWWjaYI15LqznIZE/25EkVl/9wP7txL
	 VTRTuvJgrXOryCJ0+jZKXdO6o3i8e7AmC4huMG4Aiu/4MxiJTIU5hz6ks+VSCp9LFjqKV
	 TAXYsII1IAXPVMNtMl85bN5ZP4VZOtJ8P638UCulPrHTabybIXGY9kJUWcZPHBgpJaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BNnDKyp5;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18AB606A31A;
	Wed,  2 Dec 2026 14:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BNnDKyp5
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3D5861A0343;
	Wed,  2 Dec 2026 14:18:15 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id B33A832;
	Wed,  2 Dec 2026 14:18:12 +0000 (UTC)
Date: Wed, 2 Dec 2026 09:18:11 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra
 <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind
 a rethook
Message-ID: <20261202091811.47c419ff@gandalf.local.home>
In-Reply-To: <20261202001852.71375-1-evanfengff@gmail.com>
References: <20261202001852.71375-1-evanfengff@gmail.com>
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
X-Stat-Signature: bm9boy8w3wsbfpakbj5sgs8mc5yjzkwc
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: B33A832
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/g9/QTwxJMFISENR1oqF/CjyY6WTJqalI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=8xKtRs6j6pKnn9za5KaVL5L8MnigKmbEXKwMjmx0/Is=; b=BNnDKyp5c9Smlmp6+opR/89/lo1ob7rOXvHrb8KfloAN4AQVEZdU8AMwYo6wq0wXiV/fiIAiCm/xZ8DK+9Mlt5wuZ5tCYhze2vbbH1W+qOWhE5ApmLpRW4+wJn5VjNZFXXak+89bc2coAIsBHrVdg2Y8NZAFFOGUzfJvTTleC7Q=
X-HE-Tag: 1796221092-487466
X-HE-Meta: U2FsdGVkX1+wcIQDPjyu0nisAuNyMeZjxfcVsT8U9cHed1TOMgRHShPATfPpRilkCnIZ1F0CJG1tNwYxjilN+wcBOBzGUDTNr8i2EMVhKW8qn/U6dbXa6jTvwE9B19YkqrGgsYeB3ev9vTLxcxuvzqNzr3nlOcvz5cDUM4tkcbD/ZA6MWtN16YIb5AQqoTSz6OqQBXW2E7ww7r2xArmtXMMF8uKz6Eygk0RWhkrMmNdfbCz05hNu/09CPNu4HVgSfLTVYSnleM+p3wgPtRAylewa52HE8NaWYVdnVDEiAf5uV53VdS4wUPgRN+DfVT9mdftYKEvB24QKL9A1GsrdB+YK8fGlGxNPlIr6StGy0+KaTB/H/W+il9bY66lgv1zZ+E/Me8i0SmcEBukVTkM0EQUKLl5tX/Kb09kdBBm/rN0=

On Tue,  1 Dec 2026 16:18:52 -0800
Yifan Feng <evanfengff@gmail.com> wrote:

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

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

This should go via the x86 tree.

Thanks,

-- Steve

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
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f

