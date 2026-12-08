Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772300;
	b=p6q+mAC47oW2+/KvUbr4CBXshWXy8J8jH9qU+E1xOv/14bJXenbWAUchpDmgQtk29Kw0
	 b1cNnl5FonhrF5gBSJl8yPPuLudYbpycJaMep19l5pVXGu5EyPXchbrCDJD6s9fQjgjPk
	 WNCxd7TIKIglksRzdHwIYmG/iar0bm+KP+wYUB9GOw9fOtiTv6uLeiJPuXjiJ25FMV9cA
	 tJU/LX4GWDojNOAb81P9JrAPaTy54OhAc69VMDszymXu+9QjF1E2UAKH3xTfBUFjlMEWU
	 hNhhrNCmNjv2rTOCASaDRJ29D+eENCSCE28hifGKy35cDIti4txyo9721ikIwQvdaPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772300;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qH7HQrvbarG5kvbTnEd+olVCJOlB+2IH+o4vCjvVPKI=;
	b=Gjk8wUYJw4MQY39L8UZKGIGBH7W8Xp14PIeycsH2ABi0x3Y/m3b+BYz7D3tLcf+RRM4q
	 iyEhN6WCkUY+mRBFGlmc+VOBlloK8zEtEZ9Xs8AyW2AcR3dqaWch+3biV/RXvpwn2BdLA
	 u9uiRh5IiDc3iS845zjy83gb3bRhSZkszXTLq6RvPpe+h/TCI/BcYE5+LpdzCDLHWfbH4
	 t6MIn/3I0+5OKbl5s7w9G37gBe9RxPSsd+wlXkVkUkAbejca2tJDDIwaAHJhCYqyhhRlH
	 jlN40n43+PCcL7uukh+yxdfVgPPOCiyDfsUSHqsAZRoB+C9j/S5PsCjuDIrLl6KmoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MJdMITBa;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E14606A31D;
	Tue,  8 Dec 2026 23:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MJdMITBa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796772299; x=1828308299;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=qH7HQrvbarG5kvbTnEd+olVCJOlB+2IH+o4vCjvVPKI=;
  b=MJdMITBaKA7LB7WP7MdvJl+wZa+eC94I0zgbepzeMx03A+lgXP18HxRW
   CxBIDpTBUGJMoYQPdoqew8agr299fVzsD6+cuHAkPVOxzAtnWw5k8ZEDF
   p0qltbeL5rh+JI/o6WLgSFqRvYJGbaX6g1T3Qju4tS01ijO6ELzEfmp36
   3AMmVcf+I/7PkOS2Jko1UI9rqmeNsBs4tkHOimANyojRf3IhxaCBB+C9m
   zFgSBDJAU3+X7cPuNhTEAAKDak6jVDCZo0nHmqjHBFansunsKRorksd+z
   KEwmk5+o+A/s8YOTdp2spnUO8sNQdcrESPoa2tSV3BfR19GPsDtBidxnF
   Q==;
X-CSE-ConnectionGUID: jWv0Bu97QQC3NAAW/eGoOQ==
X-CSE-MsgGUID: vscScDt9SxqfEUNGqwQa2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5715545"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5715545"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:24:58 -0800
X-CSE-ConnectionGUID: OXGXvsxMS1OmEVWNOYAAug==
X-CSE-MsgGUID: WfGtnyhoSFaO6whjbyO7dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14925466"
Received: from jmaxwel1-mobl.amr.corp.intel.com (HELO [10.125.108.220]) ([10.125.108.220])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 15:24:58 -0800
Message-ID: <976d3d02-f650-48e3-ac15-79f15cb8bb8c@intel.com>
Date: Tue, 8 Dec 2026 15:24:56 -0800
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH bpf-next 2/5] x86/fpu: Implement user SIMD register
 access
To: Derek Parker <deparker@redhat.com>, bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org,
 mhiramat@kernel.org, oleg@redhat.com, peterz@infradead.org,
 rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261208213000.2441599-1-deparker@redhat.com>
 <20261208213000.2441599-3-deparker@redhat.com>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261208213000.2441599-3-deparker@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 13:29, Derek Parker wrote:
> On x86-64, register numbers 0-15 select XMM0-XMM15. Copy the low 8 or
> 16 bytes even if the task uses AVX or AVX-512. The upper YMM/ZMM bits
> are not returned. Return -EINVAL for register numbers outside 0-15 or
> any other length, including 32 and 64 bytes.
> 
> Read from the task's fpstate. Save live registers first, without setting
> TIF_NEED_FPU_LOAD. Sampling should not force a restore on return to
> user space. Return zeroes for an SSE component in XSAVE init state.
> 
> Check for an active fpregs_lock() section before taking the lock. On
> KVM guest exit the fpstate pointer can already refer to the task while
> the hardware still holds guest registers. Checking ownership under the
> lock alone would miss that case. Once locked, reject kernel FPU use
> and guest fpstate before copying the register.
XSAVE and the FPU code is ... not nice. We're going to need
substantially more motivation than that to justify something poking this
deeply into its core.

> +static bool fpregs_lock_active(void)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT))
> +		return preempt_count() & PREEMPT_MASK;
> +	return softirq_count();
> +}

This just seems like pure voodoo. I don't even know what to say. This
might actually _work_ implementation wise, but it seems like the most
fragile of fragile hacks.

> +/*
> + * Read 8 or 16 bytes of one of the current task's user XMM registers.
> + *
> + * Save live user registers to fpstate as fpu_sync_fpstate() does, without
> + * changing TIF_NEED_FPU_LOAD or forcing a restore on return to user space.
> + *
> + * A kprobe can run in the middle of an FPU state change. For example, on
> + * guest exit fpu_swap_kvm_fpstate() switches the fpstate pointer back to
> + * the task before restoring its registers. Reject nested fpregs_lock()
> + * sections before taking a snapshot. Under the lock, kernel_fpu_allowed
> + * and is_guest tell us whether the kernel or a guest owns the registers.
> + */
> +int arch_read_user_simd_reg(u32 regno, void *dst, u32 len)
> +{
> +	struct fpstate *fps;
> +	struct fpu *fpu;
> +	void *xmm;
> +	int ret = len;
> +
> +	if (regno >= 16 || (len != 8 && len != 16))
> +		return -EINVAL;
> +
> +	if (current->flags & (PF_KTHREAD | PF_USER_WORKER))
> +		return -EAGAIN;
> +
> +	if (fpregs_lock_active())
> +		return -EAGAIN;
> +
> +	fpu = x86_task_fpu(current);
> +
> +	fpregs_lock();
> +
> +	fps = fpu->fpstate;
> +	if (!this_cpu_read(kernel_fpu_allowed) || fps->is_guest) {
> +		ret = -EAGAIN;
> +		goto out_unlock;
> +	}
> +
> +	if (!test_thread_flag(TIF_NEED_FPU_LOAD))
> +		save_fpregs_to_fpstate(fpu);
> +
> +	if (use_xsave()) {
> +		/* An absent init-state SSE component represents all zeroes. */
> +		xmm = get_xsave_addr(&fps->regs.xsave, XFEATURE_SSE);
> +		if (!xmm) {
> +			memset(dst, 0, len);
> +			goto out_unlock;
> +		}
> +	} else {
> +		xmm = &fps->regs.fxsave.xmm_space[0];
> +	}
> +
> +	memcpy(dst, xmm + regno * 16, len);
> +
> +out_unlock:
> +	fpregs_unlock();
> +	return ret;
> +}
> +#endif /* CONFIG_HAVE_USER_SIMD_REG_ACCESS */

Could you talk a little bit about the decisions you made to implement
this with so many low-level pieces of the FPU infrastructure? Are there
no other similar users? Was there no code to refactor that can has a
similar role but can be reused for this task?

Can we make this feature XSAVE-only?
