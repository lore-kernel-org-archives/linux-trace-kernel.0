Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781585;
	b=v9HQECqHHLxPJVPzFq/6ElM4JiIIs8SAZb0f8STvFf5aTJzartab7TvwCHxn6ypa/mTW
	 QyZB/S9zk+tZkMJbbd/3R6xMnJXGhi3XJJDn7inGyDr/Xc6GHKJGZkyoWe4I23cmFMJ+z
	 N5R2qU2thE+gAinMSNoDBTNMAeHHKWK6k3sgO5le0/w8NAtbA1eXV5K4TZ0aVleMkFc/l
	 /enAJ+TjK1QUdUYk6qlIEcVabd+qkJXOl4ZdK6eJiwop4gTzIYsAR2WINNkMcMmQjF3o2
	 NdlaQWalmD7ETJVeG5xrJaWsEMxY4eSzonmrwHAJPBPm0/FxaJ1Mlb2tEsRnie+1jlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781585;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Message-Id:References:To:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=seOyJ/iNbwwy/WXsQNX4AdOO+Kz2y4CRIN62a75NNnw=;
	b=Z3hAQrERtchGGYTwfZ0shJ6BqCG8nPs9Og30OSii7LJOgLIO3pN4Ui7BE0iqXZTnq+GH
	 BmwMh6uxKPMvEJp1LKHyVTiAYYuEoCoc4jPEUUBD1oT17SVAEdlmbFtS2nWkhndIyvF3W
	 mIrkbO1/UEA6GSCi97bDhkUdQvwIRBiw36Taj7OPID5nEqwKQathimE5oBjTBM60WSsMi
	 k3AsOMo6dcXXkbXnb/r6/FnJ/oe9KZGxfSZCQmafxfF2kya7yBrGaq7+g9toxFyF0sG7Q
	 C4MpYcZhKvqaBnkvIvpKtr0Br+UCoaPspQQTV8Jx3bjsnRskEbiS17rX42GB3K/+0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CdDIaghx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEA0606A69F
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEA0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CdDIaghx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796781583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=seOyJ/iNbwwy/WXsQNX4AdOO+Kz2y4CRIN62a75NNnw=;
	b=CdDIaghx78bgsyL6EavFKuswa8Ija/iEWkgxZRdnQpo5VOmeUNknhBVsfRHddYZqunKRoA
	r7/bvMefDtgCyYGouaWjY4tJGTXvTeoDTSpnbT2mHuIplRKcDmmDrQNEbF4yfr8M6ms7Jc
	zmIyFSjavEt6979/07aHs0LOvqarKb8=
X-MC-Rep: binary re single
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-JliywaNQOJqeoIE26tx6qQ-1; Wed, 9 Dec 2026 01:59:42 +0000
X-MC-Unique: JliywaNQOJqeoIE26tx6qQ-1
X-Mimecast-MFC-AGG-ID: JliywaNQOJqeoIE26tx6qQ_1796781581
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so1242431eec.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:59:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781581; x=1797386381;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oykhmLmbIPGADS3Zn50GP243306699vfJDQlk8xShW4=;
        b=dyCFskYXNUcbK52svhaJlDLeTNKfwistAkWKjwrxkdnEKRx+kzbKIlqo6O6l+4pGfe
         dkN4w1V/wjPE71nAqg+jM0a1sffxp0qHBUer7Tv/55X0lL4Ukns9Nz5Y1D+HTQYRxCYQ
         iIFJLtICXTt52nY7wRnFseB4cVQ5olFQJv8Fqy0Q1sHnWcVoeH37mQm4TEhISuKYvQeZ
         /vU4JevZD22JEwkIuTnCAIZbm6ubeU09gbRWVCRWEmONT5EzABJVqMoR2NajdCKw9e36
         HJ91BlP9nCqiNb6xhah/sJjwY9BPfKJmPqhLXmujz9NHEh8/xD8F3s8jaUFgpu1np5Yq
         g0gg==
X-Forwarded-Encrypted: i=1; AL+hErGP0WFFveSVvx2Rhdp7fzpWBZiiYF8q8M4qs1ON0P0mQTGlEg5dqY3jQdAAywtWshruAHaUlbzlkZKNr/M6WNpKJGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVNCo7j5qFaSCmu01Q2R7mtvudmrVlyhaDpFxuLcayIBZ9Mffy
	b1WdACyhgruHumg5s5uHXrKLSBHJ6P9uCLbU/R/b/VrJCNwrY294Wd583KMrW+535TNqqQ+GQJV
	EQNhJoY3/8RjS0y4PyqGNg9QGqXIullS1gC0W2t/KpUARiFIR3h2TO73JzUOxUEpCDm1C0O/Aig
	==
X-Gm-Gg: AZFdTZcVRVsiE5a2zwkiQc+AZ0NKIrwN37KonWnexyo4PAWQieBw18oMibcJtosQu/f
	d09P41dLCLIH1fxLGEC7f0glocoY1JMI7J22nKtBtDPrzT5Pac5d6sKDnVGYL9vYqAm71+Vlu1b
	GxgAZUPcVSirM5PPP1QERRURWAeuActOy0DwtF6fFLZSgXZrf18fkluHCDdl8Xd4zQF5H8KbvxS
	NjPOx6bq9Mj0jadSqGpxqK6Un5ZScCux2cYVEek8W2H796xaSrHC0YhSDicX/6OfUyW8YdKgihV
	54hpuy34j/5bGQt3SJDVRv2vW6eVATmR6OXV2izanXLvLdDJgzen2Iu0Fsc2qmuXrnQ9IbiBvru
	7/jPQe7YsGMzatAfIfIyxfpB8ubjK2LQSIRsPo93cjLf9h+t/01gPuOspO7V8/I+rIJfVWHlZuW
	x3zx2UUg==
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257060eec.41.1796781580953;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
X-Received: by 2002:a05:693c:2204:20b0:387:4a26:f4d1 with SMTP id 5a478bee46e88-389bc5929aamr1257030eec.41.1796781580275;
        Tue, 08 Dec 2026 17:59:40 -0800 (PST)
Received: from smtpclient.apple ([2600:1010:b06f:aa92:a556:6ff2:2517:6f38])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm2482235eec.17.2026.12.08.17.59.38
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 17:59:39 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.100.1.1.12\))
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
From: Derek Parker <deparker@redhat.com>
In-Reply-To: <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
Date: Tue, 8 Dec 2026 17:59:26 -0800
Cc: bpf@vger.kernel.org,
 ast@kernel.org,
 daniel@iogearbox.net,
 andrii@kernel.org,
 eddyz87@gmail.com,
 memxor@gmail.com,
 tglx@kernel.org,
 mingo@redhat.com,
 bp@alien8.de,
 dave.hansen@linux.intel.com,
 x86@kernel.org,
 mhiramat@kernel.org,
 oleg@redhat.com,
 peterz@infradead.org,
 rostedt@goodmis.org,
 linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Message-Id: <0C0F079D-5C75-4817-930C-FFB061A35426@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
 <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
To: Dave Hansen <dave.hansen@intel.com>
X-Mailer: Apple Mail (2.3901.100.1.1.12)
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Tb7M34BpynG5IvwW-zNQ6lLS5S1Xe8LEaOMH0RaL584_1796781581
X-Mimecast-Originator: redhat.com
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable


> On Dec 8, 2026, at 3:24=E2=80=AFPM, Dave Hansen <dave.hansen@intel.com> w=
rote:
>=20
> On 12/8/26 13:29, Derek Parker wrote:
>> On x86-64, register numbers 0-15 select XMM0-XMM15. Copy the low 8 or
>> 16 bytes even if the task uses AVX or AVX-512. The upper YMM/ZMM bits
>> are not returned. Return -EINVAL for register numbers outside 0-15 or
>> any other length, including 32 and 64 bytes.
>>=20
>> Read from the task's fpstate. Save live registers first, without setting
>> TIF_NEED_FPU_LOAD. Sampling should not force a restore on return to
>> user space. Return zeroes for an SSE component in XSAVE init state.
>>=20
>> Check for an active fpregs_lock() section before taking the lock. On
>> KVM guest exit the fpstate pointer can already refer to the task while
>> the hardware still holds guest registers. Checking ownership under the
>> lock alone would miss that case. Once locked, reject kernel FPU use
>> and guest fpstate before copying the register.
> XSAVE and the FPU code is ... not nice. We're going to need
> substantially more motivation than that to justify something poking this
> deeply into its core.
>=20
>> +static bool fpregs_lock_active(void)
>> +{
>> +=09if (IS_ENABLED(CONFIG_PREEMPT_RT))
>> +=09=09return preempt_count() & PREEMPT_MASK;
>> +=09return softirq_count();
>> +}
>=20
> This just seems like pure voodoo. I don't even know what to say. This
> might actually _work_ implementation wise, but it seems like the most
> fragile of fragile hacks.
>=20
>> +/*
>> + * Read 8 or 16 bytes of one of the current task's user XMM registers.
>> + *
>> + * Save live user registers to fpstate as fpu_sync_fpstate() does, with=
out
>> + * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user sp=
ace.
>> + *
>> + * A kprobe can run in the middle of an FPU state change. For example, =
on
>> + * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer back =
to
>> + * the task before restoring its registers. Reject nested fpregs_lock()
>> + * sections before taking a snapshot. Under the lock, kernel_fpu_allowe=
d
>> + * and is_guest tell us whether the kernel or a guest owns the register=
s.
>> + */
>> +int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
>> +{
>> +=09struct fpstate *fps;
>> +=09struct fpu *fpu;
>> +=09void *xmm;
>> +=09int ret =3D len;
>> +
>> +=09if (regno >=3D 16 || (len !=3D 8 && len !=3D 16))
>> +=09=09return -EINVAL;
>> +
>> +=09if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
>> +=09=09return -EAGAIN;
>> +
>> +=09if (fpregs_lock_active())
>> +=09=09return -EAGAIN;
>> +
>> +=09fpu =3D x86_task_fpu(current);
>> +
>> +=09fpregs_lock();
>> +
>> +=09fps =3D fpu->fpstate;
>> +=09if (!this_cpu_read(kernel_fpu_allowed) || fps->is_guest) {
>> +=09=09ret =3D -EAGAIN;
>> +=09=09goto out_unlock;
>> +=09}
>> +
>> +=09if (!test_thread_flag(TIF_NEED_FPU_LOAD))
>> +=09=09save_fpregs_to_fpstate(fpu);
>> +
>> +=09if (use_xsave()) {
>> +=09=09/* An absent init-state SSE component represents all zeroes. */
>> +=09=09xmm =3D get_xsave_addr(&fps->regs.xsave, XFEATURE_SSE);
>> +=09=09if (!xmm) {
>> +=09=09=09memset(dst, 0, len);
>> +=09=09=09goto out_unlock;
>> +=09=09}
>> +=09} else {
>> +=09=09xmm =3D &fps->regs.fxsave.xmm_space[0];
>> +=09}
>> +
>> +=09memcpy(dst, xmm + regno * 16, len);
>> +
>> +out_unlock:
>> +=09fpregs_unlock();
>> +=09return ret;
>> +}
>> +#endif /* CONFIG_HAVE_USER_SIMD_REG_ACCESS */
>=20
> Could you talk a little bit about the decisions you made to implement
> this with so many low-level pieces of the FPU infrastructure? Are there
> no other similar users? Was there no code to refactor that can has a
> similar role but can be reused for this task?
>=20
> Can we make this feature XSAVE-only?
>=20

Hi Dave,

Apologies, this series shouldn't have seen the light of day as-is. I
have a significantly cleaner (and saner) implementation that uses
regset_get() instead of all of these FPU changes, which turn out to be
unnecessary. Since this series is already out, I'll send the corrected
one as v2.

Sorry for the mistake, and huge thanks for the quick review, which let
me catch and correct this.

Derek

