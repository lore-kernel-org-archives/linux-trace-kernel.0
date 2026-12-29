Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564223;
	b=aXUnh1TwZPf+6DFNZhoj+iUqCUrXLIQpSI7y1cNr2pOS5s5hx0xNhTvaoQq3MXvtyYSa
	 4YUydriKac26+2QJ7QDjG8K9MQQvh1+G4xdVs1lNeCJLPy2KfcorilH9c8MfGxK/BGoFp
	 pZwJNMkzc4BFjhCy/JFoCrb9PVRJDFwzstf7m6JjyoDtjWCJsu9tKN6YPXjFyF0EvDHlG
	 QY82OgKgEmQVdYACnbz1hGKLajZ2NXwNe1xUd8cmMHW/3pyQSm9RGpwpdt4OXVaPMzeom
	 rSN4THKq7boQJJfX2VL6aiYbVGbfo2wJtHXQIXxwC+lLdmU7Z4XSrNg86zMoO5y8gqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z2q9MOg4IPZXFITAg47PEM1x1N7wNmjso7LAUm2jrmw=;
	b=OPLi29iQTOqFQeAPBLztnmQ+2NvYqRB4cOQp9BziVnQGIkAqQx5oWDSxSw7oEXG+LvAj
	 FvRb+e3c0xU/j2w86/J8xaNb3bnCzTahiM7pO0lsNkphTNyFR+11mX9vSjrY3RwRSgIeE
	 10IP/uVykZfQGp8i5QMoFpYoqGtStZ6jbmEI/yD2Wl9AKtvCZnv1VoUoCczNl/8FhEpih
	 iKfRdrdP0kioRtdbUZeyWgNWoUXGMqu20tQV2WW5Qg1bp+bq17kkiQzj7Sdxwpx/qxdNu
	 8TObNm9IO843SRCzZ5gT4GMwQPnjA5hjLae93tKGVcOVbkMO4zKvzgoqdaYURsjWIVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIdVlosc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E68606A31F;
	Tue, 29 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aIdVlosc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B761D1F000D9;
	Tue, 29 Dec 2026 17:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564222;
	bh=z2q9MOg4IPZXFITAg47PEM1x1N7wNmjso7LAUm2jrmw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aIdVloscV17N2H6gswtbUiI94fZYNXOVdxroRlzG78bSEgXaJicRrH/ploEoNnN1K
	 3ab7L3Y1gySGS3mBaCTvvBbA+6JO+3/1OCB5loQYEpNP8xAkXgf7e0iAa1NB0CkL/0
	 iSt39ZkTkmQcndTxu1X4rap68BIvK2sHwtJ88N1e5IzbCpTLIQWPEvsLSEoZdHd0DL
	 /6fYMmT1mB1JhP803HRznrObolRvJDEnvWhBGUCArGKBqjAUiU/PcR/UIra6qGw+Z/
	 iu5uPDp1o1XdTxGgrxKcmbxf/4QbcabwEpt9BRX8jZTNVabPkAcZxCrW9zZHc/PpvI
	 lUUfIfGbWV83A==
Message-ID: <sashiko-outbox-291896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/26] fprobe: Document in-place sorting of @syms in
 register_fprobe_syms()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-24-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-24-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:10:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fprobe: kernel-doc Note: in register_fprobe_syms() captures
  Return line
--

commit 50bde00fe139f3ad2447b5f6a3c6e91a9742157c
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

fprobe: Document in-place sorting of @syms in register_fprobe_syms()

This commit updates the register_fprobe_syms() kernel-doc comment to
document that @syms is sorted in place and must be a writable array.

> diff --git a/kernel/trace/fprobe.c b/kernel/trace/fprobe.c
> index 96bfc11c8409a..ee61837350c30 100644
> --- a/kernel/trace/fprobe.c
> +++ b/kernel/trace/fprobe.c
> @@ -1117,12 +1117,15 @@ EXPORT_SYMBOL_GPL(register_fprobe_ips);
>  /**
>   * register_fprobe_syms() - Register fprobe to ftrace by symbols.
>   * @fp: A fprobe data structure to be registered.
> - * @syms: An array of target symbols.
> + * @syms: An array of target symbols. Note that this array is sorted in =
place.
>   * @num: The number of entries of @syms.
>   *
>   * Register @fp to the symbols given by @syms array. This will be useful=
 if
>   * you are sure the symbols exist in the kernel.
>   *
> + * Note: @syms is sorted in place before symbol lookup, so callers must =
pass
> + * a writable array and must not rely on its element order being preserv=
ed.
> + *
>   * Return 0 if @fp is registered successfully, -errno if not.

[Severity: Low]
Does the "Note:" prefix cause kernel-doc to pull the "Return 0" line into a
Note section?

KernelDoc.is_new_section() in kdoc_parser.py treats "Note:" as a section
header that persists across blank lines.  Since "Return 0 ..." has no colon
after "Return", the generated fprobe documentation places the return-value
description under the Note heading.

Using "Return:" on the return line, or avoiding the "Note:" prefix (for
example, "Note that @syms ..."), would keep the return description out of
the Note section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D23
