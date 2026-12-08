Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766032;
	b=KtPSu/vucpRkHFHZ08vAaWF3MOUmNej2HV3aIDCd7h2WTqXRmkIczeHXGuS2wyn97+2c
	 aUTKQbKk0mEE+URF3tjeBhbhCXfB2qekM6YanoxHzjmeOK8Yet5tMUi2I6YC1lOQcmjtD
	 lpIagiLAoUDYdKcQDR6V5hLFu8z+MOmlJ1H5OmKhIxi3J3oF00KUrGd9NbdMAvFCss9O/
	 ITCAdUtrBw7k8MTfLxuQZPiscuv0Z4cQoeUbK467A3CMqOPRnKEPIVOKN6oFBUkzlmced
	 bfIBUkPXTQCty8Z0l5pFo+ErvbxjeF7tSEVYFeJkyfHtlo27plmyM6k0gvt4QpUqPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tdls4UqLm1NGDVUJSgBtkh16/ZG2fvAwQHgN7WGpJWA=;
	b=XaEoDVbhgbSSCT3dGzEpIkRbZRuQ3FX/srjfZArm9HcnJBEvjGaR+aFltBhuQWRYMOUK
	 +6fgw3Fm1ma13S8DJO44cZQ3pWlLxC22b2WD+QwA/TMnDggKxUH1Hp2UXKM/YkRb6jkvf
	 hgzcAqcMfqCjv387Wa4kB0T/tGfNzG6+/GZi/NSWHUGgHW+jCxMJiJfa9dwliuJ/+mA+a
	 ioVQ06A56NR4JTxoOmHUKKgiWQjJtiL7GEyFzPboyJ4tdXWfv5QQk2n8I94rQZuTVSfGd
	 oTOGaX/JzVl6twEeLecslej2BixZvX14Svb5IT6j6tculf1XWYLizk3SHuQAK03HeMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEah2l8W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D06606A31D;
	Tue,  8 Dec 2026 21:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEah2l8W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E4B1F0092B;
	Tue,  8 Dec 2026 21:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766032;
	bh=Tdls4UqLm1NGDVUJSgBtkh16/ZG2fvAwQHgN7WGpJWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cEah2l8WvxHpNah5YJuQbRVdeTfBmZpxHt6LIuB12c7t2emU/5duCYpE7s7xjDFID
	 BmHaNWkZ/Oy5B/Zq+SzXAieoMzQRiSZh/D7O34wEjXqT8+rfoQM7YlRgnth1NufXbG
	 8OjBk0h/OFSzKIXauQ1LjWJDDwuKM21X9yWPvT7EB45yjvDtLVw+qhr9H+87ADvT1O
	 Yq1PgL1JIrmHC0Ek1lejoq81m+0qq76Ms4l7VCxxTD18YiMoYxrXj0EURxzhe5fWFG
	 kzFPFfacUF1wM6Qo8A8NlfrLA3Z5vS1PcLXkXEhylm/hzowJ2BBqaFv40SfGH7YIJd
	 5A4tiKrs70TLA==
Message-ID: <sashiko-outbox-257538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH bpf-next 1/5] simd: Add architecture API for reading
 user registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek Parker" <deparker@redhat.com>, bpf@vger.kernel.org
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261208213000.2441599-2-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-2-deparker@redhat.com>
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
Date: Tue, 08 Dec 2026 21:40:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] simd: arch_read_user_simd_reg() omits sleepability and locking
  contract
--

commit 21b5b010452658d5b854bee5d3a18a0713295e1c
Author: Derek Parker <deparker@redhat.com>

simd: Add architecture API for reading user registers

This commit adds the HAVE_USER_SIMD_REG_ACCESS Kconfig symbol and the
arch_read_user_simd_reg() interface in include/linux/simd_regs.h so tracing
code can read user SIMD registers for the current task.

> diff --git a/include/linux/simd_regs.h b/include/linux/simd_regs.h
> new file mode 100644
> index 0000000000000..81e856ff425d0
> --- /dev/null
> +++ b/include/linux/simd_regs.h
> @@ -0,0 +1,36 @@
[ ... ]
> +/**
> + * arch_read_user_simd_reg - Read one of the current task's user SIMD re=
gisters
> + * @regno: architecture-defined SIMD register number
> + * @dst: destination buffer, at least @len bytes
> + * @len: architecture-defined number of bytes to read
> + *
> + * Copy the low-order @len bytes of the register's in-memory representat=
ion.
> + * Aliases such as XMM, YMM and ZMM share a register number. Each archit=
ecture
> + * defines the register numbers, supported lengths and CPU requirements.
> + * Validate the request before writing. Leave @dst untouched on error.
> + *
> + * The caller must be handling a user breakpoint or return probe for the
> + * current task, with interrupts enabled. A probe on kernel code is not
> + * a valid caller: the task may be in the middle of restoring user state.

[Severity: Low]
Should this kernel-doc also state that arch_read_user_simd_reg() must not
sleep and may be called under rcu_read_lock(), migrate_disable(), and
(on !CONFIG_PREEMPT_RCU) with preemption disabled?

Regular uprobe handlers can sleep, but non-sleepable BPF uprobe programs in
uprobe_prog_run() and bpf_prog_run_array_uprobe() run under rcu_read_lock()
and migrate_disable().  Without this requirement documented, future
architecture implementations could sleep and hit sleep-in-atomic bugs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208213000.2441=
599-1-deparker@redhat.com?part=3D1
