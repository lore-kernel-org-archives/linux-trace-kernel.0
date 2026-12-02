Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219979;
	b=lb7TYsDYuYDWbxs+f8/Af7wWQ02V2hyB0AurJIwdBPdA8tU7sK0aCaMTtfiGMaZVwFqd
	 VOZIJ+Tr1SYNVznNJBJ1AtdX7BkfLPDzPdbv5hQ5q9gXRibTW0YlGdA2rxSJHyILprAK2
	 7AoOgAM/44uX10cyZ79p/05ENnwonosax9X5AarhVFb0jZjFmfkv9o53Ql31T6Z/4a+DC
	 gFyQZbk8RXS/40jJlRnECzU0txxsmEB+SHPC44fabxyKJrqQTRJPrjSJFOg9g8XVyp4xM
	 eLiR0ZxJlyPwpmCl9EJxZVlZYnxnrs0fjrDNcGsa+C2mCJw656DqePo/VGNZ0QaN8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219979;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=WnQ4HvYawLROhaHKPTf3uWbVJUHJRv8cjLZUR+GjA+Y=;
	b=aLbnogsPO3GJkL6olZYfaHHPDtKJoFykGdEC614QNC7+nS8y9tGgglqe5Eqnxam0pzij
	 zY9novh21W7HBesg03wBNZSUqhwuFzaJVlH801r7lmZggYaCFLugmmMIfWNGnHZGU23VB
	 LKWlUghN2oSnlEbD78RbNFi/xlxxxw6P4uJxcRKjqOz3fulNbeB+rqjETYZXn1UmV1fsJ
	 fmBOAyu8SwfvjaJ+WVFftxXoJxrsEua2Zi+dZiZoadUwziFccXtCq0pXqMUfN8/WdFbgH
	 8R7klmH0J9W1kz9BOWULJlheXFqxsiumaAxHO6Mh5rQmM9NVVRSjcrdDQBiZOFBaQYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtlkWcym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BEA606A31A;
	Wed,  2 Dec 2026 13:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtlkWcym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909081F00893;
	Wed,  2 Dec 2026 13:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219978;
	bh=WnQ4HvYawLROhaHKPTf3uWbVJUHJRv8cjLZUR+GjA+Y=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OtlkWcymbUuCYi0bl+rPBLIGCKHpmGkS40PO5IIPwEqPlHTl08NCfAvYe2BHwVhFY
	 xKC2qy2IZwtYoWNTSAtLw5E5ShriqYTYzdE9rFlpxtSbJmWSXUkMRpqbvANaOqa7aB
	 U7c3tF0S/UoMRH/05a2I2yreLbbBL6vqIf5zYjPFUyDYJwcX+Gm5BaJyuC1hKRSNmt
	 CbTJkoxGW8Ax6yVsawCFwz+xvWVL+h4FrImDeVuhJLx50n+WtTHlvOFwhNdv211rjY
	 KPUZtN/u9PzoU1XmjxVXsJBsQtjFC9TeDEAF1TA+F9XL4dGdEpkQgC+aRy7L2VfTsx
	 GBr2ma48Nk2hQ==
Content-Type: multipart/mixed; boundary="===============1965236226553636849=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <9c78ab6b556b2a0b721de1419187467b53c54ef09dbbf7166e4d245c929c428b@mail.kernel.org>
In-Reply-To: <20261202-followup-rt-stops-v1-2-22562be9ddb0@gmail.com>
References: <20261202-followup-rt-stops-v1-2-22562be9ddb0@gmail.com>
Subject: Re: [PATCH bpf-next 2/4] bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT
From: bot+bpf-ci@kernel.org
To: mike.bazov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org
Cc: martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,john.fastabend@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,jp.kobryn@linux.dev,linux-trace-kernel@vger.kernel.org,linux-kernel@vger.kernel.org,mike.bazov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 13:59:36 +0000 (UTC)

--===============1965236226553636849==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Keep a per-CPU counter for marked programs on PREEMPT_RT

TL;DR: Not a bug, but comments and an freplace error message elsewhere may now
be stale on PREEMPT_RT. With freplace multi-attach or tail calls, the
extension or target may also run in two tasks on one CPU.

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h

[ ... ]

> @@ -2877,10 +2888,12 @@ static __always_inline bool bpf_prog_enter_run_ctx(struct bpf_prog *prog,
>  #endif
>  	run_ctx->saved_run_ctx = old_ctx;
>  	run_ctx->prog = prog;
> -	if (prog->percpu_state) {
> -		if (!prog->sleepable)
> +	/* sleepable prog should be using explicit bpf_preempt_disable() */
> +	if (prog->percpu_state && !prog->sleepable) {
> +		if (!IS_ENABLED(CONFIG_PREEMPT_RT))
>  			preempt_disable_notrace();
> -		/* sleepable prog should be using explicit bpf_preempt_disable() */
> +		else if (this_cpu_inc_return(prog->stats->active) != 1)
> +			return false;
>  	}

This isn't a bug, but are some comments outside this diff now stale on
PREEMPT_RT, where a marked program is no longer run with preemption
disabled?

In bpf_enable_priv_stack() in kernel/bpf/verifier.c:

	 * programs are serialized per CPU by bpf_prog_active, and struct_ops
	 * programs that get a private stack run with preemption disabled, see
	 * bpf_prog_enter_run_ctx(). A sleepable one can't, so it gets none.

On RT the private stack is now protected only by the per-program counter in
prog->stats->active.

In bpf_tracing_prog_attach() in kernel/bpf/syscall.c, the comment "a target
that is checked per task must run with preemption disabled: marked and not
sleepable" and the message "Freplace prog with per-CPU state needs a target
that runs with preemption disabled." no longer describe a target that passes
this check on RT.

There the extension is kept from overlapping with itself only by the
target's own counter.  With several targets (freplace multi-attach), each
target has its own counter, so can the extension run in two tasks on one
CPU?

The same applies to the tail_call marking in check_helper_call() ("The
target runs without a recursion check of its own").  On RT, marking the
dispatcher no longer stops the target from running in another task on the
same CPU through a second dispatcher.

The commit message only gives "drops the runs of other tasks" as the
trade-off.  Should these comments and the freplace message be updated
together with bpf_prog_enter_run_ctx()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46893049890
--===============1965236226553636849==--
