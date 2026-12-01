Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145580;
	b=Q2v4jwGt2UD9d9TxoR96tRZUxRRSYP0unQFYGV+9ah5Xl7pjqi5sPF1jd1lbUD97iF9L
	 wDCRO7mDMMNSRX/XvcP5KU8vixs9EJ9g/8HVfLkDsQ36ciI6Ems6Aw3Bq0qWKMqvEnRMO
	 lG320MnDslBwyf904HAU3eztp1f91RZDzcTrnb3g536ALsBlsUyYiHGvuZg7dRn/j7Dl7
	 GmKmBIjw6w/+Kbartim5FjUPCeBj6ozaVAIaNreL+ZfD3Aqxilf/FIIX+gHj5iBrVLlwj
	 AzuqPbOmZ2l4I1Y9w5YQPpNArOSenyczc3V0CEgil5eCuDwjpDDvXispF8Wk4+0ho7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
	b=M8p64S/S+QZ68YQDk3vpA79CCTYiPD3FJf4EVE/zv8riuhQ0Kk3kvN6V2K3HKH5+GgrS
	 9/zE67/zNQP29YsAgImQDUJJTCzO0ly9PdwJ2GPjE7seH8fLLhtJxTN9v8Urv/50C95yT
	 TL/dc7GA6mCrmC9mSl0FDcy53Q9DxKP+QIyr84fG7e/eR3Cz+XF7zbaBR1KgpPcvohdsv
	 9cFrDTAfvdTXR31v6AMadhl9F7OjlGRfjqHlYQDZUZ1HEH+TZUj74w+gRbpZqkLNA5Cif
	 3g85Y2YOTtMvVKBiXebwGTP9vhCiDWGgIB8+fHmzWyDHaLALUbXxpg5MTePiQWchS+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=HUrk6RCV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4D3606A339
	for <linux-trace-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=HUrk6RCV
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cde84c9208bso599864a12.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:19:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145579; cv=none;
        d=google.com; s=arc-20260327;
        b=nkcw9EdJqQBvDSChIYYqmAKG3zsi/3IBNy2mV0i+RqRQ0ODFfSG6MZDJmsAaYoh1tP
         g9DU0f052O9DgMKXdpuKSHSEY0CSFbbyCNoLpZSNPOX4PjFj1lmywZ8WGQ0sVEgvt7jC
         KXpYbwKbphq/5meNMAB84V6V+9zDZH9ZHYNvE6USvnne3s8JDgiU3VEj5fwbMIu8nqEN
         fXWMbau0baMujuMoRYWWfJu8rz7sYQGSLur2QEYD2adTJADHVdbu75t6vWzTdyMMDt8P
         RDohaB0sBMgCUZVkKgEKTysw8iPK4sx+ci6l9lqBKU5JpdjUiW+XNoNnfZjYl/+X0m2n
         3KDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        fh=NNu6nXWS6ZlGqr8G5nNQvD5Qylb1YPfc6a5oa495dqs=;
        b=BLkNGkYHK1JU4t5nZp/6GDtrSnrDy+eQ/oQ89fdezKtS+00snzQQbVOWJU+WmCHphl
         xaLdxLqDVtMMzSW09rkubfxzTzqKxltnxNSLj7T3KGO6UrqnUf0hKIYFRmI9JjMFMHor
         ZvNAVnzKUbR6A+LcDvfPjcdjDlybVVsm/Yr6+Nf9EB/9f9k2hj4h78hBO9/uRZU1BPFO
         /6k4WYTQy7V1Jg4G0HWHhtRuHE7NzUa4uqMHameBE0Q13wQ5HJ3dEpbOsTb0vgoGUtk9
         da9rr5RlGibfdJpmhG86oNFe/dGmKpLoStGyc/rR3akR9sJqtr1VYa2lnJCTGBVJeN0u
         IiIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1796145579; x=1796750379; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=HUrk6RCV4BqUNrInmGT1563OByT+uxPJIs/ohiOhEyh5PPUm1xqJcikK52FF9JlO7h
         /jHSfGgDstuHasKX1wxjxfOwU0nb53cT8uilLUuLTUOkbtqEY9T3qenX00wZGytIKDFm
         MVJpVJqEScz0QDreo03QZax+znGfHYvp2SLSgd2j5Cl9Uvsu8wxbEA5OQC9cDjytdQG3
         VttHNu+Xcz2uYpc2s5IGomfxiGV04d8yEXUqnRqCmapvirHTRAYLgG+6gQa64ONApLeR
         eL/oRpVBqzW/iQ30HJVi6uNcZibtH+jboReWEI3pRHhdA4p/nqVVpHZP9s0WnpbEpApy
         gFQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145579; x=1796750379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xadZJmU8shr1zcbi5GSJRtiBjWhgLitKctyCZCjexhQ=;
        b=fJGAiaP9YdmkAP4o0KHCYkhS1cAhwE9EF8opDH39qFlg12R58dJMRAAmflLS4VYWmv
         vMtTpLCROYASxtYn13U94JO/5ftTviYW33qC0uUNMDNWc8LkEzgIsBbBHWcWeq4HJ6xd
         jhixYglOI8XUSO7qn7D1eD6IqV8VgWbdhl6JHunoG4X5XBchzyp+f4UsL/P/ZYwsMki8
         UaZQTbkJx2/D7SZbB6wXZs/34gbnXIerEwBm7opRdqKkTkkPdx5N2UnF28m02o+GwqNg
         fHAKnY/PpsJDkAuN5/skxLr2A+sOAHnitD/WC+bRCIZg6le4Wotk+nGCF4cEAmXqMKvq
         e0yA==
X-Forwarded-Encrypted: i=1; AL+hErFf62zKKhw41bKcskSuYaA8yIeoPeoZpERoUsjpKwS+ZE6Qt+cMlCJCjQE3gHB0kj2s7jS0OeyI+zJgHZVbfZPaz+Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ggh8/wMSaNKoZ8ohlqDtXLQhGEsTV/SWFqaxCblNenBgeg1KD
	6mNrVSctDpeSv639sqpvWBWWiZdJ6fL1UMcVQ7oaH36Mo6/1J1g5Y2XQPcX88VoOUUcXpml4JVL
	ywnu8brQT85BbTtjOAFCbOPa7+CLmkwMSjwEVNwqQpg==
X-Gm-Gg: AZFdTZcvUd/7+L6lH7POvp4Zm1ch86nanX7FLfRjHOoPMeHackJmsY417JCp50Uzvwi
	y4aZE0RXB24xjXhgd2aaA3+J6cInlWeGrVIxmJb9QKg8nzSh9/i6BEc0+kIWxeiRYTHM1lwOG+6
	lJ2hABe1/oYtW5+jxSlWpIkQXZvNlGnes6KQpKW5dmDkqpeffg/vpd/QEsnu9vIgiJc8S7v1n00
	KoGwkRRnNxXjGMcU5/0kPIrLsMjXSXK682pUBW2XOYSAQ2snVErFqBnFUr1rd76g2uU1MhH8ZQC
	fjlF+vChKTebHRza5yBlL5wFqE1EcntFXwt2vE7VV/+Qm1ANMAWKzDFzOD6wmQy7c/9E8QK4PPd
	VKgwT2UzV7+xHfbGULwscUGM8Xnz3VuYA37s=
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9a3e:bf8b with SMTP id
 98e67ed59e1d1-3b41c98a1f8mr59450990a91.6.1796145578984; Tue, 01 Dec 2026
 09:19:38 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-bpf-preempt-v2-r2-v5-0-a6bb30daae35@sentinelone.com>
 <20261201-bpf-preempt-v2-r2-v5-3-a6bb30daae35@sentinelone.com> <sashiko-outbox-243640@kernel.org>
In-Reply-To: <sashiko-outbox-243640@kernel.org>
From: Mike Bazov <mikeba@sentinelone.com>
Date: Tue, 1 Dec 2026 19:19:40 +0200
X-Gm-Features: Aa3M54rQafCWps7WV7_dZaOCrH9LJ6kZewxw03mjzFpE9dKCkAeQwdZLlj0bmnU
Message-ID: <CAPnbwjo6i7UTtUW1txAT=4ZVcUvOfP-kO0bYgHY7Vp5SEDWTkQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 3/5] bpf: Check program recursion per task via bpf_ctx
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Can a tail-called struct_ops program run on its per-CPU private stack
> without preemption disabled or recursion tracking, allowing two runs on
> the same CPU to overwrite prog->aux->priv_stack_ptr?

This is the case in bpf-next, and wasn't introduced by this series.

A struct_ops prog that tail-calls gets no private stack
(check_max_stack_depth() sets NO_PRIV_STACK for the whole prog when
any subprog has a tail call), so bpf_prog_check_recur() is false for
it and it runs through __bpf_prog_enter(), which has no recursion
check: no prog->active in bpf-next, no per-task check with the series.
A tail call jumps into the target's body without going through a
trampoline, so the target's own check never covered this case either.
The mark only disables preemption in bpf_prog_enter_run_ctx(), which
this prog's runner doesn't call, so the path is unchanged by the
series.
