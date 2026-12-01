Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123091;
	b=JqvWYuzrcTq4Qi2KOFezAcBQVSjsk0hFzsCagvboGsFA1dxn+ABx/BMKjTaDp4A/5FsC
	 zVNPG6jBgVcU4BNTTEYxap9unuewWX5h0iEtudk+QWub5FEjdQmnWNcwv+1po1DRUii23
	 yOphrrDUq21AOW0YnFUf83dHvxnpogPvvlJW9uS5dNgKQrh/U6fhN3wPYxW1hW5LgNPVO
	 EXcrm/wKOQImfLM7MqWpENXX26WUtfKIInwlpEzrRsgZ06HXeoTYYizh7Kv6C6+q14Sh7
	 mpGSU0zTgpaaH1cLuj4vALfzQ7AiBzyL4ChUIeGYUb3vjwq/MDzA7izNAGINqbiRwVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	b=3DRbzNEBjxMwsTYpA3693BAYx7zm3ytI4LEFYxhH2tcsJm+2n0L53ORT56I17UZKktlE
	 2i5Oq9aNhsFpFxo4ZUQM41midXjuJFcSYBKjxMOYJ1V034rc9dVj9iQvWoK5ruMbfeW95
	 ooCxC/8BxlUIB8XaovsMMHJClMhW2hJ3ehvQLirq+LCCttI17TSHFwfnKsrJ8gCu4VBke
	 lGgYwOF+Qdru4Mk+GVei7wNtBEzTCYCrn67kL/GxMVRJAnOSA9N0cY3MPwohe6kDIYWhg
	 pyV9hLHOAxfizMhD2Ok2xSI1QHMdASFbENdMZNFCdfeEKzrPaEpCnbFnA1lU+mPmFqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB91606A327
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB91606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso961182e87.2
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=GQPtz1qdyN1OeYZbFEwwE6KVwIJLp1WG5BMsoE14hP4TcuMKEiSMN5K6Y+FzC5dYkS
         KnzsthD84ddJ0IS6cYFl6CYZs9iv1+d8ybUmylmmqeJAQesU9a257/spC3GK88Utyoa/
         vMid4bLZwDjsRuW9pqrOsDaUx+KkyXfaonqmcABNYNNZt6F//SNscON118LOwpcaGBxk
         anjks6TVBWMad/XvBowZMGhqJiNotSc1XIujlqcNJW0nEMRtrqrsGF/RQkbKZ9ls0HS7
         ptZ8UuqWfoL+Tw1ixVTNfHBf90mKpUVco0vIO10bjOGUksdfr6QIxxsQO0PA5fzn+W9z
         8Sxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=cR8v/bHq41vCGsrt3ZtAqVFw6c0ejCPAln3V5QI7Ncs=;
        b=iPf/rt6NG1P33XK1bIgemNgdGIIqRf/Qrdk+BefoDMDdpHvv2UsSmC95b4xw8Ltc+t
         vt55UgLqdyKcrJyWRPTWSu/G234qTFydnv8FMnSTQmrkXwTlF3dQQp4dnMAfF5lC/hIp
         yzuZoTD+76LoLsu+7HYOP0Ma0bRJnhuPhJnecgyoVaOYx6/vIVbbNopIReMLn6bMajWb
         2QjPXAASSRKJ7tH3iFxrcpJ3Xh88wxhKqgUdxF86WkLHEr1lf56YfiND5LNjdkZlhxGF
         PmkdDyV2ZNK70m2L0vosJExFLWerBlehC+bKxAkJoqaLllA253hgTc0QNLuF5U+Wa1GH
         vM5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=OYVgZp4cuJ4ig8Uo6+UxEM+q/kS5nxFKioaaFBIVtLJ+ne6hLYV9AULi6L0hZlQ8Bf
         3nPExeXQ1BXO14rCRPy4eiQuFrrvbjKvtBgw0Xwx5mbw4+9Mtygi/AXtV6s0ERs4upCH
         Gi9vwmM6AmMUk9Q49lGTXhUB/NH6X5eoUDoJLKopKOL0JRD/evA/XswJMk5cjOHvGeWR
         2DoD5TPVbxlBrY9T9KJNfwVTlaUHyp/cn4ewmndU7+++SchWJCe55lv33dh7We5BX8pg
         KT83/lMZV93TZwA3KerSC7s/IgYTyNdj1UJIj7fgxAT2F+POgcX8J3CzP+4zAjC4UkOV
         KTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=m13AJ/DV5PAzAnafb9bh6IckoSD84nFOXbzt6/RC2DITTECwNSKX/O2MEayoGZs/qc
         Ivh+LoJP2eI5P9JCqV6FxoEM15F0g7PfUpbWRwgVdLLzIuyUr5USFIPgXMObZl6sfnSw
         ZKkiNjbYjW7skvSYGrhHK6KUGRUt7Eoyph9DUiOqZkLaOHzuDnvfQ4LEIcR0+I8piNq7
         /nRJHdfKst1xw5t0jdjIg81XXW0c2mK6zUyuazr6JPMbKEugZonCqPvjE6wEr4w1z4Eq
         T/Sm9AZ7EXwySgPQLUSs+tDg6y2Ho5AeiZyjKl8xFCosGzNvYpC8irNbfetadMZEODBC
         l1TA==
X-Forwarded-Encrypted: i=1; AL+hErGvXbF6azu+3L/3fpxF9j8OqWM+phGKti4yGKu6nHmBS9vkJ4wg667otZVgfp0gWBLH+/KiDlJTQ3R7YIO/qNiNShQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+TwPGA8EzsFxrlA0BG1Kp6bcxcH0W826+aEwGlN5XtCRHwfbd
	2DK62Bqg3js+IH+XlLr7E0vgosBDrBDonzvLxIvZIO/D9vD3067EGVFP7nhTGML2KyFRODPzMqu
	TL7WSGjz/YE85cmWUf/qaalSfr/AfDlw=
X-Gm-Gg: AZFdTZcBmmrzdfm5C0gw9qaRMBkbdCM5WLCeKtSg3xCHIObrEqhD0rjAAYLzV6wYvZ5
	jO+KSMsg84CAkcBTFnyVO1gaQx6xpkg4AVuq7qZ6C4NhCK7TYDMqnaZsHmLOqwNS76dvTtM+j9p
	e8b2g29/UvF9VGZSXUqC0MWgIPK+FjaBwsB2UbQOtxQd5YnhsPZUh3AFsji7/UtyOop7adLvLvH
	LZ9udm5OI93uQVusqwUui+Tm/VIJBF76FbeKfbSOKgnxxHmczOE/7pJaOJugOgM1Bp2Begd7fij
	cBXmolWanetB39szWkzJUEwTXPSO540pr856gXUqVKB62dLpG5lT1UNdkaMlbH8bWDjl3X2saPV
	NIU5mMy6Rl8577JdA9ypK0eKAARuojca+KvYiCK9AR+cXAA60ArLk4Gc8ssBvCfOm0qgwm4/DB7
	l3pG451Zqg28pI4r9lXARPPwUXDvtEuwdQkv4NSepo3+3h3GAuQAQqPys91MS/R/SdR7TjvgfX2
	oUXX5kWXgYoFuAFZsEFNjQvemsC6sCu8V0MnX7rKcr0/oJnDh1NzVcCixrEQ4CqIAj+1vOw
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel
