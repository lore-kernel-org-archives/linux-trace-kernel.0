Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721789;
	b=RqE0blJ+xGY213N8FJFcO4STxrETl66ZGK7aBXPaD4p6zVx7bCMabTFaMp/i34ssSU0V
	 g9ErizJdvcERAKMTJeAhmnCCsXOmrhhFzrGMgGJpMnW+qfnSbc8xxaK9E0qYWIlogpz12
	 3/MNHrf/FrVZU6Duz49kCCFQZ0Wx4onah37FMtDunnlsmNrw5/z+cDUP9tX5yhb+QfmcL
	 XFVbwTMucYPDRwU1Gq2hjJJRZcHWYN3hUHJGx6E6HSlc7UijCPpKGiryrsuEHC/Wdb+ax
	 uC1Idp6oiYGpF7XJ11IgHkr7Kmn80j/XGt2iHUZL5H/M/WqP0Gz2wfC091Wc94dosjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721789;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ULo4T208KqJHXE+YBfy9m8fAhMMDnDc4hgCCvVHdzBI=;
	b=nkyZB8Ixl27kM9MqGoSpu8AxXsFPD3LiBev1xD+15DYK3tlD2qmFKrMR0LecMLyXLcpX
	 OJHdagJShtaTYVy/onWmvNLCR+ti3FxRkOcR7yaSekILif+2xVZOgaL8RtytzGMvTlmnS
	 1gHNyPmkUhX2dZ09wxS3wBG310toS0zeOjh9YoW0JZr8/rxy7nFo949AjApW6bLgTVcXT
	 82Nnua/RDbl3zCNuE3jK388RQ0i02npHA/LDZQa0ZZvT8cejTOQM3N6ENXbPU1VrgYK27
	 BnU8FK7Ir2LD4DAAcpAhnu5KiEDKUC7QnYioY5VS51PrDsJwOBxSgt7OPGW7R+Kk2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BKU3Nv/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FF5606A31F;
	Thu, 31 Dec 2026 12:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKU3Nv/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071DD1F000DA;
	Thu, 31 Dec 2026 12:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721789;
	bh=ULo4T208KqJHXE+YBfy9m8fAhMMDnDc4hgCCvVHdzBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BKU3Nv/sdX2yddX1zZ0Y0hMtW6LiAIASFjpUdVxuKe2wtHNLrZgfSZHgN03G80zLQ
	 HavnRXeliPYpcn/5FQhK/XW7wwssmNFW0hUi8friXXYO931tGLGv9ZRUlFcEL+Lwzh
	 WjN/qOg7vkU9prf7Ld2NZS2OM+o3cvljVsSVBPb9ExG1PFjSBYXp/efs8TiTs4+pKj
	 xogXpnke88b8iu/TFRAwEUdiutA90i8e8DrxDSEVomOdfZq971nS/YlfsoyCCp3eWP
	 oyODK2CMHvcsjj30dSZCn0YcDQoWQccDB4/wm3u35KJrO2i/wxmj+dwCyzHHLRmAAJ
	 ML/5BpMbTyj7A==
Message-ID: <sashiko-outbox-293970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/26] fprobe: Annotate concurrent accesses to
 fp->flags and fp->nmissed
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261231121228.93954-19-mhiramat@kernel.org>
References: <20261231121228.93954-1-mhiramat@kernel.org>
 <20261231121228.93954-19-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:56:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: missing nokprobe_inline on new fprobe_inc_nmissed()
  helper
--

commit 5526c1bfa5564f98da2004074fd6e7d211b0285b
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Annotate concurrent accesses to fp->flags and fp->nmissed

This commit adds READ_ONCE()/WRITE_ONCE() annotations to concurrent
accesses of fp->flags and fp->nmissed across fprobe and BPF kprobe_multi
readers, and replaces a direct flag clear in __register_trace_fprobe()
with enable_fprobe().

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 9cd89fe8a97ca..4f39a14f19f36 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -215,6 +215,12 @@ static inline bool read_fprobe_header(unsigned long =
*stack, u64 *id,
>   * the shadow stack with its entry data size.
>   *
>   */
> +static inline void fprobe_inc_nmissed(struct fprobe *fp)
> +{
> +	/* Best-effort statistics counter updated from concurrent callbacks. */
> +	WRITE_ONCE(fp->nmissed, READ_ONCE(fp->nmissed) + 1);
> +}
> +
>  static inline int __fprobe_handler(unsigned long ip, unsigned long paren=
t_ip,
>  				   struct fprobe *fp, struct ftrace_regs *fregs,
>  				   void *data)

[Severity: Low]
Should fprobe_inc_nmissed() be marked nokprobe_inline instead of inline?

Plain inline does not force inlining, so under CONFIG_CC_OPTIMIZE_FOR_SIZE
or cold-branch outlining the compiler can emit fprobe_inc_nmissed() out of
line into .text without kprobe blacklisting.

Because __fprobe_kprobe_exit_handler() (marked nokprobe_inline) calls it
when kprobe_running() is already true, a kprobe attached to an out-of-line
fprobe_inc_nmissed() forces kprobe re-entry and triggers BUG() if already
in KPROBE_REENTER state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231121228.9395=
4-1-mhiramat@kernel.org?part=3D18
