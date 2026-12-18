Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563225;
	b=ic8g4xHLk2PDa8u+/y7kFGP6n+m1bjnlvA3WxfX7NHx+f7n6BRtipwBbpLHWPmd70XLy
	 oCTHJ39Sx24MDe7IPRDwoc2gpWAT1gSwIX8yODbjGeVN0peKKfBHj98pYD7wVQTTiSGNg
	 EUA8PVYk0+PWXuZ9eN/K8ybKP+I4eq1Yy+7fyomC5bzhRaOHhW+IM7fUvXEPnlBWeHfUE
	 vjDF72IVue5jsxtFwr7CvmlSzVAWPc05VPXIIEggWvXnnWFVOuYGW1SsNqOm4YD9UPKrM
	 De8y67WDbL5oYtvS0Rp1DDRgAnI/In/T8XaPJZF16p6mp9BP95Q29RTOZ0/S9qYmmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GklGbxRyUa/lw4S35/+zmY2nc2GQtysBenruLyBExOA=;
	b=pnw4yBUDJUm3G0uRw/BJIQzjK+5A6o+dcNF9nM4rCWqfP7JcI3ShYP+7Zgbd+fshxHcJ
	 A7xmvCs/CXzq9uWG6XToXZQRdHVIISOpGbr/KJFgJG+CCEAfSAv81r6e+y+y1IvSqbluW
	 zAbBc0uILRCe1VqmSPvZ5/2XDNtX9/h+f7MMcyTzc4971OblSmbfjlRBFS2Pr6PKtGMbD
	 5ufDUP5TmYhxiXqYKjf01Jq4fpqS/ikg7x8/5Es99dcWK4UnGSP04OGYE+dKkniy0RW5T
	 DN8iuCo4Qscxk0zEDboXpJxuqa19BgcnfmFhyTVmqdF+tJl5CxrnRUXARH8pgCkQpsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw2SqQFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46B3606A681;
	Fri, 18 Dec 2026 03:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uw2SqQFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203FB1F000D9;
	Fri, 18 Dec 2026 03:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797563225;
	bh=GklGbxRyUa/lw4S35/+zmY2nc2GQtysBenruLyBExOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uw2SqQFB0dfE6FJrdKlLsbq4Z7UHHsUKLORiY9lcUt8tt64h75WT2EF/Nvf42Tqri
	 9dbDZeSm2O6T8VN3DbrsKQRkQy2e85r54CogoaDzh3pLmi8wHYywXJAoQ2XEplDCp4
	 AW4eDc+y8JgxqCdDzza9I4OwVkQlNVbkmP68dRAG9e6DLlwOexUdQsvutlZcHPHVSf
	 0cNCKIoKiN8YyXco62uLdSvBSZYMGsyMfDvV3qqsyDHBOZrs1Rqve1IoRh1oNUYywy
	 nl7g6pe856m7IVkb4ZDna1UZOvb2WH9q1mtzTKSixhAqs0Z86Huw/BNI3ZyCkpssDm
	 8QY9O3JeXO9Zw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Jinwoo Park <jinwoopark2202@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing/syscalls: Zero the padding of perf syscall event records
Date: Fri, 18 Dec 2026 12:07:02 +0900
Message-ID: <undine-1797563222458515422-9a64cbcf4973c2a7@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261216033348.1971-1-jinwoopark2202@gmail.com>
References: <20261216033348.1971-1-jinwoopark2202@gmail.com>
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

On Wed, 16 Dec 2026 12:33:48 +0900, Jinwoo Park <jinwoopark2202@gmail.com> wrote:
> perf_syscall_enter() and perf_syscall_exit() build their record in the
> per-CPU buffer returned by perf_trace_buf_alloc(). That buffer is shared
> by the perf handlers of all tracepoints and is not cleared between uses:
> perf_trace_buf_alloc() only zeroes the trailing u64.
> 
> On 64-bit, struct syscall_trace_enter and struct syscall_trace_exit have
> a 4 byte hole between 'nr' and the first 8 byte member. Neither handler
> writes it, so the record keeps whatever an earlier tracepoint record left
> at that offset, for example the upper half of a kernel pointer.
> 
> Syscall events are TRACE_EVENT_FL_CAP_ANY, which lets an unprivileged,
> task bound event use PERF_SAMPLE_RAW on them, and the raw record is
> copied to the ring buffer as is. The stale bytes therefore reach user
> space.

Thanks for reporting! I confirmed this can be reproduced on the latest
x86 kernel.

> 
> Clear the fixed part of the record before filling it in.

OK, this can introduce a bit overhead but more robust and safer.

Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

( from the performance optimization view, we can introduce an explicit
padding field in the struct syscall_trace_enter/exit only for 64bit but
that is not good for stable backporting nor robust for future compiler
behavior.)

> 
> The problem was found with the help of an AI coding assistant during a
> review of the perf tracepoint code and confirmed with a reproducer.
> 
> Fixes: 53cf810b1934 ("tracing: Allow syscall trace events for non privileged users")
> Cc: stable@vger.kernel.org
> Assisted-by: ClaudeCode:claude-mythos-5-2

nit: Assisted-by tag is obsoleted.

Thanks,

> Signed-off-by: Jinwoo Park <jinwoopark2202@gmail.com>
> ---
> Notes (not part of the commit message):
> 
> Tested on x86-64 with a mainline build from 2026-12-09 (7.4.0-rc6, KASAN):
> without the patch a PERF_SAMPLE_RAW sample of syscalls:sys_exit_munmap
> taken by an ordinary user (perf_event_paranoid=2) carries non-zero bytes
> at offset 12..15 of the record; with the patch they stay zero. The build
> is warning-free. kernel/trace/trace_syscalls.c is unchanged up to
> 741be8d29b7e (2026-12-14). The same behaviour is seen on v6.12.121
> (e.g. 0xffff8d67 and 0xffffe01d there), where the fix was not built.
> 
> A reproducer exists. It is not posted here; I will send it to the
> maintainers separately.
> 
> An alternative would be to clear the whole record in
> perf_trace_buf_alloc(). I kept the change local to the two events whose
> raw data an unprivileged user can read.
> 
>  kernel/trace/trace_syscalls.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
> index d9190fdc030d92..f1adcde8235bc8 100644
> --- a/kernel/trace/trace_syscalls.c
> +++ b/kernel/trace/trace_syscalls.c
> @@ -1485,6 +1485,13 @@ static void perf_syscall_enter(void *ignore, struct pt_regs *regs, long id)
>  	if (!rec)
>  		return;
>  
> +	/*
> +	 * The per-CPU buffer is shared with every other perf tracepoint
> +	 * handler and is not cleared between uses. Clear the fixed part of
> +	 * the record so that the padding between ->nr and ->args does not
> +	 * hand stale data from an unrelated event to user space.
> +	 */
> +	memset(rec, 0, sizeof(*rec));
>  	rec->nr = syscall_nr;
>  	memcpy(&rec->args, args, sizeof(unsigned long) * sys_data->nb_args);
>  
> @@ -1608,6 +1615,8 @@ static void perf_syscall_exit(void *ignore, struct pt_regs *regs, long ret)
>  	if (!rec)
>  		return;
>  
> +	/* See perf_syscall_enter(): do not leak the padding after ->nr */
> +	memset(rec, 0, sizeof(*rec));
>  	rec->nr = syscall_nr;
>  	rec->ret = syscall_get_return_value(current, regs);
>  
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
