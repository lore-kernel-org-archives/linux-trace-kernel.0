Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617859;
	b=jHNKhl7g+o0DpSpYcDN6Yr9Uu9mSgK9oYd9d3PdADEr8PWlugRA6l7PbZ5kbSGBB2GWh
	 Eiwvp53Q9BrtrlqKN/0GfpddV7ElH7JEoN+pMg0uCbG1EpjMHR30H351PKE8Z3KXPOWv2
	 Oxco79K6YEaXWBAT68YRsdd496bn3a0eiSfjbJRAk+ill+xj8df4/nHZEMQJ9H98xN8g0
	 6bm9tmqiUeBe6Te5iLvFFCvwCj8Aw4xhrfneY06tOQ4ve3gMrsOBLKTEFuQYYyFuGLWQL
	 4+/lsaZOv2trciSjEBGhy6kK5K9tLib8uuWJQqlqLA8z7VYSTN1sA15sF0PMZoQ/q1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6HKyBnelQBAmOHsFfA3YhEq7iGJMRayKgpxKgPCfRE4=;
	b=mf0FDUuqC0xiY0E24MNqL+Z9JLAUNm8q1HO2TTwuRWxbhWcKJ0fb/tb49mDuoBm1OpHY
	 oer3AJpzkiEJNKCmm7M+I7UoiBqlKefqVwKuJ0moX7O4S0EPQIJ54igD2B1VNQEfZ+c/O
	 hjJlUj4e0Brn0+TSZX4HalWwViuw9HhMbKOaFrJ60gh3A4e2rqnHORXNXDbgdOLoNIbHE
	 SiReOXC/4q5XQ4bRluKmfLfZjoA1pEPO7d3SfQSDtdZ7r5/aHKJYMdDvfNVbIvnENb3yV
	 wjvHpiTysM9WyJbg2sJj39Lx8o3JeMWFmtl73kIOnfBobb/b1eSfvMMJ51L1UmxJvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClaHfUg5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C0F606A337
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ClaHfUg5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB6C1F000DA;
	Fri, 18 Dec 2026 18:17:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617859;
	bh=6HKyBnelQBAmOHsFfA3YhEq7iGJMRayKgpxKgPCfRE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ClaHfUg5vOuS0ZWdlh1G7O7ZAgHkmLP7zlon1hAe/ywMPrsIXwtzCMFEY9/py/dyC
	 TOdv7UQM+zb1Meo3SpvtJOJolpJ2vg+lmbBc07nE5P6JYAtEfgCe5lLvVflIwGnOjJ
	 JIDKzY8gYRJrj1fdj+dZDPfaEg83lM3efsRQvCPLpBOW+jcpaGqkayZSO4FEVigckL
	 Tty9Fn6OHmeZm1kKAM1ziHf2aEUCva93m/tVDvWyvCnzAMZMHtEf6XRh7vSbL5I4IA
	 d34rH9aRFMbvUWd2akC7JJJq3qRjEQhby28h+jexGcyQPU1oMaGeMAVgheA0kxd4di
	 cF1yj4tyClwMQ==
Message-ID: <sashiko-outbox-278370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] jump_label: Hold text_mutex across
 static_key_batch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jim Cromie" <jim.cromie@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218-tracepoint-batch-v4-1-332f72c47853@gmail.com>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
 <20261218-tracepoint-batch-v4-1-332f72c47853@gmail.com>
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
Date: Fri, 18 Dec 2026 18:17:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] jump_label: unnecessary text_mutex lock on non-x86/riscv
  batch arches
- [Medium] jump_label: text_mutex held across non-patching work and
  zero-poke paths
- [Low] jump_label: missing Fixes trailer for x86 text_poke_array race
--

commit dd38d6411136ea2db3be4c8232b09e1b910d9d34
Author: Jim Cromie <jim.cromie@gmail.com>

> jump_label: Hold text_mutex across static_key_batch
>
> arch_jump_label_transform_queue() on x86 and riscv currently acquires
> and releases text_mutex per callsite while jump_label_mutex stays held
> across static_key_batch. That leaves x86's shared text_poke_array
> unprotected between queue() and apply() against concurrent text_poke
> batch users (such as static_call_batch).
>
> Acquire text_mutex under jump_label_mutex across static_key_batch and
> jump_label_batch_lock() when HAVE_JUMP_LABEL_BATCH is defined, and
> assert text_mutex held in x86 arch_jump_label_transform_queue()/apply()
> and riscv arch_jump_label_transform_queue() so text_poke_array remains
> exclusively owned for the duration of a batch.
>
> Suggested-by: Peter Zijlstra <peterz@infradead.org>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>

[Severity: Low]
This fixes a concurrency bug where x86's shared text_poke_array was left
unprotected between arch_jump_label_transform_queue() and
arch_jump_label_transform_apply().  Should this include:

  Fixes: 18cbc8bed0c7 ("x86/alternatives, jump_label: Provide better text_p=
oke() batching interface")

[ ... ]

> diff --git a/kernel/jump_label.c b/kernel/jump_label.c
> index 68f2002b810ef..6cc63fa71c495 100644
> --- a/kernel/jump_label.c
> +++ b/kernel/jump_label.c
> @@ -119,18 +119,40 @@ static void jump_label_queue_key(struct static_key =
*key, bool pokes_queued);
> =20
>  static struct task_struct *batch_owner;
> =20
> +#ifdef HAVE_JUMP_LABEL_BATCH
> +static inline void jump_label_text_lock(void)
> +{
> +	mutex_lock(&text_mutex);
> +}
> +
> +static inline void jump_label_text_unlock(void)
> +{
> +	mutex_unlock(&text_mutex);
> +}
> +
> +static inline void jump_label_text_assert_held(void)
> +{
> +	lockdep_assert_held(&text_mutex);
> +}
> +#else
> +static inline void jump_label_text_lock(void) { }
> +static inline void jump_label_text_unlock(void) { }
> +static inline void jump_label_text_assert_held(void) { }
> +#endif

[Severity: Medium]
Should text_mutex acquisition be gated on something narrower than
HAVE_JUMP_LABEL_BATCH?

arm64, loongarch, openrisc, and s390 all define HAVE_JUMP_LABEL_BATCH,
but their jump_label backends use their own patching locks and never
touch text_mutex.  Acquiring text_mutex here serializes all static_key
updates and batches (including cross-CPU sync IPIs) on those
architectures against unrelated text_mutex users such as
bpf_arch_text_poke() and kprobes.

Only architectures whose jump_label batching uses text_mutex (x86 and
riscv) need to opt into locking it across batches.

[ ... ]

>  void static_key_batch_begin_cpuslocked(void)
>  {
>  	lockdep_assert_cpus_held();
>  	jump_label_lock();
> +	jump_label_text_lock();
>  	WRITE_ONCE(batch_owner, current);
>  }

[ ... ]

>  static void jump_label_batch_lock(void)
>  {
>  	if (READ_ONCE(batch_owner) =3D=3D current) {
>  		lockdep_assert_held(&jump_label_mutex);
> +		jump_label_text_assert_held();
>  		return;
>  	}
> =20
>  	jump_label_lock();
> +	jump_label_text_lock();
>  }

[Severity: Medium]
Can acquiring text_mutex eagerly here hold it across sleeping
allocations and non-patching work?

jump_label_module_notify() wraps MODULE_STATE_COMING in
guard(static_key_batch)(), so text_mutex is now held across
jump_label_sort_entries() and GFP_KERNEL kzalloc_obj() calls in
jump_label_add_module(), which can sleep in direct reclaim.

It is also held across zero-poke paths like MODULE_STATE_GOING,
ddebug_exec_queries() table scans and printk() calls, and 0-site keys,
stalling concurrent ftrace, kprobes, static_call, and BPF text patching.

Since jump_label_mutex is already held outside text_mutex, acquiring
text_mutex lazily on the first queued poke in __jump_label_update() and
releasing it in __jump_label_finish() would keep text_poke_array
protected without extending the lock hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-tracepoint=
-batch-v4-0-332f72c47853@gmail.com?part=3D1
