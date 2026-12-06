Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796568693;
	b=PmBLp2ukkpM3+zTB6OetUn/GSUN/JhymX9BhGEO7amykeP3AK20h3tFoN/mrXzgyIFSA
	 nZfSh7iFr1UE5V3eJ7lxjXY/LcDFMrUc6PJr0cXdT3v2edu+iPJCLO5JWRni4R2EKNKhc
	 VFZfJEAPiYlyUQaYSERZbqaN47IUmjoMC0tT6Zqvqmmhbd7YjSFDWtbY8ZgCUa6D4t7fs
	 PyJqaATn2J0Am4L2A+RsPwzR1y5UcS2bgEP+TK84SbZdIyBvbtiwB9v8elnHruQtPg4kv
	 y7N8P7shRi+lMr8Wx053vwGJy9PKBXC1S0g82vvgIMdo/3zZjD7aYaDFx9ppUUBQLhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796568693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=K/1YJdWWr4CBjPeM4RdK+ylxftOc9U3D1sD5kFPt8vY=;
	b=yf8Oq5CBLhu2mQTqrySy2cS+EYMn+HowIrfXBSSdDkYp+MDuce/I8Sl1AtzLMNES1xJi
	 EiNtZgH40xUZgyqFDXVEdFaUI5sNUu8TZapvE5+BK8pUwasnS1YiA3n/THykKA1AizhAM
	 zcI1VKzeyRq6/Snh2jW1Vs4OgtMv279vZIAdhm3ifA2JNs8CQLwLTbFQvqZTBJUbVU8z8
	 B4oqTbLjY/Nfq3+LaZQglhGKwuvtUWjxZrAg3S5JPV5ClUVmFZDXICI2Rm/9GRaOb+SZ7
	 z52kqwi8eX/m9bDZWBxA9CLE88gFSdkZMuQr1vJWoCgUCv6FJvD/xClzLNFiDtJqKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkdIerKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D301606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 14:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkdIerKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419421F0092B;
	Sun,  6 Dec 2026 14:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568693;
	bh=K/1YJdWWr4CBjPeM4RdK+ylxftOc9U3D1sD5kFPt8vY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KkdIerKThr3U1zTxyMR2h5hJinKxzz9NDvOEvIUAXiW+uPOCfr+cfbuJjB1jTYXjE
	 IielSKipcbI2hBoX/Mi4tOAlB0xQHxHG7XrURKDvozZaoaGveG+101j1COwe9vgGZT
	 5swytNRodqdXoZ9FCYVSwSBP7FsMtm9W+jprrNlQ3AQ+zcxnQuQNULrB/OaF/7wr28
	 SgVSwYcqFzjOwvZ9Evl/kTE/z17GOg76RUD05J5FyRmmUYUAg96yFEU5iuAGISd+hT
	 6zn1C27hzfRpq5yzy0MtgFjYV9E6IHs/QQ3Hlx+LkpD2vTSBUd+opfnk+lcGpVXlEI
	 RWn5UrERmKkNA==
Message-ID: <sashiko-outbox-252492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] tracing: Roll back soft-mode and trigger-mode
 refs on register failure
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261206142805.70891-4-mhiramat@kernel.org>
References: <20261206142805.70891-1-mhiramat@kernel.org>
 <20261206142805.70891-4-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 14:51:32 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: missing release barrier publishing
  trace_buffered_event after reg()
--

commit 2aada20d13d6ac9390d83d4d943017daaed882cb
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing: Roll back soft-mode and trigger-mode refs on register failure

This commit rolls back soft-mode and trigger-mode reference counts and
flags when event registration fails, defers trace_buffered_event_enable()
until after call->class->reg() succeeds, and updates hist trigger and
eprobe callers so they no longer double-decrement tm_ref.

> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index f33fd00d26044..294f1688a8b13 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -884,12 +884,8 @@ static int __ftrace_event_enable_disable(struct trac=
e_event_file *file,
>  		 */
>  		if (!soft_disable)
>  			clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
> -		else {
> -			if (atomic_inc_return(&file->sm_ref) > 1)
> -				break;
> -			/* Enable use of trace_buffered_event */
> -			trace_buffered_event_enable();
> -		}
> +		else if (atomic_inc_return(&file->sm_ref) > 1)
> +			break;
> =20
>  		if (!(file->flags & EVENT_FILE_FL_ENABLED)) {
>  			bool cmd =3D false, tgid =3D false;

[ ... ]

> @@ -931,6 +932,9 @@ static int __ftrace_event_enable_disable(struct trace=
_event_file *file,
>  			/* WAS_ENABLED gets set but never cleared. */
>  			set_bit(EVENT_FILE_FL_WAS_ENABLED_BIT, &file->flags);
>  		}
> +		if (soft_disable)
> +			/* Enable use of trace_buffered_event */
> +			trace_buffered_event_enable();
>  		break;
>  	}

[Severity: Medium]
Can moving trace_buffered_event_enable() after call->class->reg() expose
an uninitialized ring_buffer_event header to remote CPUs?

Previously, the per-CPU pages were initialized and published before the
event could fire.  Now the newly registered soft-disabled event can run
on another CPU while trace_buffered_event_enable() allocates an unzeroed
page, zeroes the header, and stores the pointer without a release barrier:

CPU0                              CPU1
__ftrace_event_enable_disable()
  call->class->reg(...)
  trace_buffered_event_enable()
    page =3D alloc_pages_node(...)
    memset(event, 0, ...)
    per_cpu(trace_buffered_event,
            1) =3D event
                                  (soft-disabled event fires)
                                  trace_event_buffer_lock_reserve()
                                    entry =3D __this_cpu_read(...)
                                    trace_event_setup(entry, ...)
                                      rb_event_data(entry)
                                        event->type_len  <-- stale data

On weakly-ordered architectures (such as arm64), CPU1 can observe the new
pointer before memset() is visible.  Stale event->type_len bits in
rb_event_data() trigger WARN_ON_ONCE, corrupt the event header, or call
skip_time_extend() and write up to 8 bytes past the page near max_len.

Publishing per_cpu(trace_buffered_event, cpu) with smp_store_release() in
trace_buffered_event_enable() would order the header zeroing before the
pointer becomes visible to remote CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206142805.7089=
1-1-mhiramat@kernel.org?part=3D3
