Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525243;
	b=Q0adUFtRfFunQsoOqa7JFj9UMNgMYw83+vtasMUbz/cVTkVLwDKpHby7SSXh+YpoYsSA
	 2bVq7W7umnbJ6TcP95CT4TMJOI/d4Uh04OE4qq+xd03nD2BCwCVfdooRJP8ObMLqePJl2
	 98egpsvaS5KbyxFYwYwrQH+C/Wjtux+luVYRny3zPOaUghVrrZp+Vut6k1sQWdcNWWNZ0
	 pn3cJjMQbyY0nBNT2bzOLOnOVtpYuObZndb+VTeI5c6GJy6xBOjFb6PoA+ucGZ/Vl5Pmp
	 GR3lzQext+nxLBPcVJAynbtfbmxYZYGDsOiWA/jd21d5a8xTtsyfOS67xp0QqwehJxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Djd21xHk80RCqkYK5Cdt/64l/LUckHdztPfZtb0+IiM=;
	b=IgjUrkv4wV1GL8TFppKMb7yJBJk4Tc3nYY0DpbytYfUyxSQs9/BRrNJZzU8ZyRkQmdYw
	 OWzdoRtmriTeHJjFFlWvY4Zva3OwQeKz4TZCRdgBkHYzc5YHTb8ARmrSycfH6sN6YgRN7
	 qmMNREgz2ICYiBjOqiZhNtd0NT+i6ri6cpRFeyxWDcgqz6qtSoqc1CB8mMhUDYbE1oE8s
	 Y8A7vONYOAXGsboKfrZvjVKkBBfRkrks0Em0MsHnLu+/zACrg0VNASJ1s3zsPh+O7eg2/
	 HJdEI3xHGmNMtg05xrWp+2AKXnl9mGxwO8a81bEUQOQjyFQFWr1rvtyVBfoJDTlA0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faGigSDx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FCB0606A31F;
	Sun,  6 Dec 2026 02:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faGigSDx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B6F51F0092B;
	Sun,  6 Dec 2026 02:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796525243;
	bh=Djd21xHk80RCqkYK5Cdt/64l/LUckHdztPfZtb0+IiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=faGigSDxoIBGDVncurBJuskioJP8BcYaWpe826I7Ze05Y6yxT1ELpxbY8Sc8kdRad
	 HGZVS54LruMjOtUiKdfbvfAnze/C2sixQ9VW0H3xiIds/aMATihwz28w7fWvC1K80b
	 4KbPTAB9UBlXlobdPl2F0TKfVeWYOH3otGd+ymdIPxwsobC9YDUP0kPSCZpTanholr
	 3R967pSgq/5p+COoO4YzwSlmtMXdQu1svQKwFEidodaAoqWf26NQnjmT1b1AoKh4/0
	 Pz7eCaWfiCa7s9JVMQJ8JFdsq/lQnqL21NAs7YNKTFrnVUD6XWsm0U7FqIYfKr+7to
	 SsHa1Kz8O0Adg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/unwind: Recover the fgraph return address behind a rethook
Date: Sun, 06 Dec 2026 11:47:18 +0900
Message-ID: <undine-1796525238419885421-a96019482c7c172f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202001852.71375-1-evanfengff@gmail.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue,  1 Dec 2026 16:18:52 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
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

This looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks, 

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
> -- 
> 2.39.3 (Apple Git-146)
> 
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
