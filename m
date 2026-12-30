Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646016;
	b=bUCwfjcMVg0/VGekNBcLn49RFnTL3EzWV3s+ht3M+GPpXJo6eqaKck20Tm596oS61LN2
	 X+HEYkNbXmD1OsKDmgXxqrKgmF1xFsSWrPp+1rPLLmSWkv/+aLE8ebYtuycrIGtQ0U49T
	 4/ZXZUvQIhXz1eqbtljxMaCmRmSqAwzlkpcqGts3RVh5sMmhFDLEkeftd9vXlThjYHdZ+
	 Vwi8rjTH34K3ryDTpkd41J4Mkyd2k83hM48WDC19c/WZilTOrYKxxW5fEZ0egCNbXn5rE
	 NHYdaG8jJA+1b2k0O+el4PxraCEREDw5qR11x7UDFVkfyeaK3jRoJjXVsaD4LZNFaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646016;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uj0yGOfAXr1NkZjSkxgN+qJh/FUnciJYfii5XavExJc=;
	b=gHhL4pfILepPU3hOKbDFLJ1AaKhg9S8YA3vmvWj5m1i5/nZAtDAQP+z/NxWYWOs8minY
	 8bNPymhQDrG+zoM6bW5pVyzayz+oXoKmOuJLcxfa5cjE5CtwYqI/oIUzxPEfNGaqUkb1n
	 AEUAxinOId+WV72KEDVMoGTXQajCdPNYUKhtvu7lslOBxpJbCvusZKgFeQ7MHJOQEIj7B
	 wwIoutZ2TX9DnQHRf2ckg+mPJDBKupskGagNEyE1116WDg6OX5wpNgIXwOiKchd6sUSyq
	 3OTWt6leLqiVUr2RhO/DMcok8UiyY2mXJBUlOdnifr3f5VNK3TYU8kuXggDZ/DNGYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwtzO58j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62461606A685;
	Wed, 30 Dec 2026 15:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwtzO58j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C911F000DA;
	Wed, 30 Dec 2026 15:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646015;
	bh=uj0yGOfAXr1NkZjSkxgN+qJh/FUnciJYfii5XavExJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iwtzO58jyjvBLgwywQDIh9Ts4h3kvd5tqD1BVRvV3/oj62EDzsi3rZFFHSyVdsEh1
	 7q5pO8M65VrCjkRarnk97ENwPpc7CZ4yiN65egHsfjCoqhpKJxkFZcDYizeN/QbkWV
	 v/0NiuL/kSJult0yiV20sGmlU2y+6gIkn17YeiaBc6Q8nSmdjrmA5ZjYzrysk5ke/o
	 XG6uKGzWr1jgwEnOBOcvYBWVUpr3U+8GvnVQf2AckNmjc5YixjgwUkMuJ2Ep6qpju8
	 JXE7DFOYiRbYozl//xCbel5GdSptPTsuupyfWcqRj8qa/6aYRCq1UsGv3EdMM3c8kj
	 2e6M4BAL3l29g==
Message-ID: <sashiko-outbox-293034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/26] fprobe: Respect FPROBE_FL_KPROBE_SHARED in
 exit handler
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261230150245.82233-7-mhiramat@kernel.org>
References: <20261230150245.82233-1-mhiramat@kernel.org>
 <20261230150245.82233-7-mhiramat@kernel.org>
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
Date: Wed, 30 Dec 2026 15:53:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: missing nokprobe_inline on
  __fprobe_kprobe_exit_handler()
--

commit 0784eb9d2826f4f28f6b481baa57036fce0344fe
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Respect FPROBE_FL_KPROBE_SHARED in exit handler

This commit adds __fprobe_kprobe_exit_handler() to check kprobe_running()
and wrap fp->exit_handler() in kprobe_busy_begin()/kprobe_busy_end(), and
calls it from fprobe_return() when FPROBE_FL_KPROBE_SHARED is set.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index e60b8cbb66448..f050dbd60557a 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -244,6 +244,24 @@ static inline int __fprobe_kprobe_handler(unsigned l=
ong ip, unsigned long parent
>  	return ret;
>  }
> =20
> +static inline void __fprobe_kprobe_exit_handler(unsigned long ip, unsign=
ed long ret_ip,
> +						struct fprobe *fp, struct ftrace_regs *fregs,
> +						void *data)
> +{
> +	/*
> +	 * Even if the entry handler succeeded, another kprobe may be running
> +	 * on return or nest inside this exit handler from interrupt context.
> +	 */
> +	if (unlikely(kprobe_running())) {
> +		fp->nmissed++;
> +		return;
> +	}
> +
> +	kprobe_busy_begin();
> +	fp->exit_handler(fp, ip, ret_ip, fregs, data);
> +	kprobe_busy_end();
> +}

[Severity: Low]
Should __fprobe_kprobe_exit_handler() be marked nokprobe_inline instead of
inline?

Its caller fprobe_return() is blacklisted with NOKPROBE_SYMBOL(), but plain
inline does not force __always_inline.  If the compiler emits an out-of-line
copy (for example under CONFIG_CC_OPTIMIZE_FOR_SIZE), the symbol is omitted
from _kprobe_blacklist and can be probed.

Hitting a breakpoint kprobe on that out-of-line copy from NMI context while
a CPU is single-stepping in KPROBE_REENTER triggers BUG() in
reenter_kprobe() on x86.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230150245.8223=
3-1-mhiramat@kernel.org?part=3D6
