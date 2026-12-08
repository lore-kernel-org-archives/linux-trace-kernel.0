Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765417;
	b=HSF7glPZYnC3aVN3zMJtYjdTqKV8MlL5QLsDIV+KRKCrdUUeZe75tLxB+0MWq0tBB2di
	 O6nnS2aoCmD9DkcxfXjPJUt1ItI8U5Ox/Z7Bkjd2Q/NpM1IVxktaS+c8PtdXI+N2ZwuOA
	 yaepTGSN0efk0xBVp2261BexaGZTwtAM7ct0cKviTeEo4GdzEwUqKLdC8UzNVHPGL5K5t
	 0ihWfkVc72342S3wYR8ZjD9ZWXDhRzDD/0VF3e0ilzJ8PGNQc/fY2gh3p/ucCdvF2rClI
	 Lwtek/MoC+EN/Hv6DjvPQ+vl2ERDgnp2DvD7HdgTy0crAB9mbPAj131QaSfPjPbjU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765417;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=9KnEUGMsS9P4Ieq761ofRecgM8CA60Y/Q2LQivsM24o=;
	b=Hk+/QEyGm7CWS4MhYzf8sHApltPpMF1tNS+Zr11xG4B5MTU0+YJZ7TiL4U0Tjdd6wvns
	 Ox/yXlIKiXtu9cTnEtSmEVewjQtIYQra5/gjwfKnHVGywUBfszc0TzUGt75l7lJHIOIgt
	 8gqsBPq/iNz4Pz4qZLMPFVMnUR557qPiEPyV3Ffr+4VjaIyWyc6+AWkqDK0Z9VbIO7FpD
	 jyTomRV5RSQNDayWW4IiRUuKyIRtz2zDE7CaUbS5KCtowyao+sX4TqmLOzIHpSWo3elle
	 GvteE3ps0HbxDTVcYKNdzRULF1DifUK8Hby6jR74DssKJYxyXiA4Ia4T6QtSmrLp63A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NAvOsOCw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB462606A334
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB462606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NAvOsOCw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796765416;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9KnEUGMsS9P4Ieq761ofRecgM8CA60Y/Q2LQivsM24o=;
	b=NAvOsOCwMhqrrekYiLevunRtO+GrFMyABlsZHGY7IXF+HXtxwl8RSoJ8xKPcUFrLUPtMjq
	+OjzlRHAB2I/LAX1+4iZQ6r70S0TclPHALgQxf5OHbWltGJ/F4u7DvJjAaqWFPBxqT34Hb
	zwstkqV7Yg6UhELepTuDOoiXcrHcovM=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-504-0s6aE-w1OwGwYUAhRWqF1w-1; Tue,
 8 Dec 2026 21:30:10 +0000
X-MC-Unique: 0s6aE-w1OwGwYUAhRWqF1w-1
X-Mimecast-MFC-AGG-ID: 0s6aE-w1OwGwYUAhRWqF1w_1796765408
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 497521800549;
	Tue,  8 Dec 2026 21:30:07 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A9D947D8;
	Tue,  8 Dec 2026 21:30:01 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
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
Subject: [RFC PATCH bpf-next 0/5] bpf: Read user floating-point registers from uprobes
Date: Tue,  8 Dec 2026 13:29:55 -0800
Message-ID: <20261208213000.2441599-1-deparker@redhat.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: 2AFr1-Jwa5bzke7nW5lRd0LjTGbe29eYvrNqBhvm_GM_1796765408
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Tracing tools that use BPF uprobes can't read a floating-point parameter
if its only copy is in a SIMD register. The uprobe sees the general-purpose
registers in pt_regs, and there's nothing on the stack for
bpf_probe_read_user() to read.

Add a kfunc to read the current task's user SIMD registers:

	int bpf_get_user_simd_reg(void *dst__uninit, u32 dst__sz, u32 regno);

The architecture API defines the register numbers and supported widths.
On x86-64, regno 0-15 selects XMM0-XMM15. An 8- or 16-byte read gets
the low bytes even for AVX and AVX-512 code. The upper YMM/ZMM bits
aren't returned. A bad register number or width gives -EINVAL.

Legacy perf-event uprobes and kprobes use the same BPF program type.
At runtime, the kfunc checks that the active BPF frame is the one the
uprobe dispatcher recorded. This also covers uprobe multi and session
attachments. A call from a kernel probe returns -EAGAIN before reading
any register state.

On x86, the accessor saves live user registers without changing
TIF_NEED_FPU_LOAD. If it cannot safely read the user state, it returns
-EAGAIN so the tracer can drop that sample.

The focused register, context and verifier selftests passed under KVM
on normal, noxsave and PREEMPT_RT boots, with no skips or failures.

Earlier discussions [1, 2] asked to keep the FPU code out of bpf_trace.c.
This series implements x86-64 only. It doesn't query vector length. An
arm64 implementation and a query for variable-length state can follow
separately.

Based on bpf-next f7d8db28387b. I'd like to take the series through
bpf-next with an x86 ack for patch 2.

I used an AI coding assistant to improve and harden the initial
implementation and to edit the documentation and commit messages.

[1] https://lore.kernel.org/bpf/20220512074321.2090073-1-davemarchevsky@fb.com/
[2] https://lore.kernel.org/bpf/CAO658oXvAN12PFQhAQR2UXs78K-1vF3tAefd6-ToEzzQucNM=Q@mail.gmail.com/

Derek Parker (5):
  simd: Add architecture API for reading user registers
  x86/fpu: Implement user SIMD register access
  bpf: Add kfunc to read current user SIMD registers
  selftests/bpf: Test current user SIMD register access
  selftests/bpf: Refuse SIMD register reads from kernel probes

 Documentation/bpf/kfuncs.rst                  |  39 +++++++
 MAINTAINERS                                   |   1 +
 arch/Kconfig                                  |   7 ++
 arch/x86/Kconfig                              |   1 +
 arch/x86/kernel/fpu/core.c                    |  74 ++++++++++++
 include/linux/bpf.h                           |   2 +
 include/linux/simd_regs.h                     |  36 ++++++
 include/linux/uprobes.h                       |   3 +
 kernel/trace/bpf_trace.c                      |  69 +++++++++++-
 kernel/trace/trace_uprobe.c                   |   2 +-
 .../bpf/prog_tests/uprobe_user_simd.c         | 105 ++++++++++++++++++
 .../bpf/prog_tests/user_simd_context.c        |  24 ++++
 .../selftests/bpf/prog_tests/verifier.c       |   2 +
 .../selftests/bpf/progs/uprobe_user_simd.c    |  53 +++++++++
 .../selftests/bpf/progs/user_simd_context.c   |  22 ++++
 .../selftests/bpf/progs/verifier_user_simd.c  |  90 +++++++++++++++
 16 files changed, 528 insertions(+), 2 deletions(-)
 create mode 100644 include/linux/simd_regs.h
 create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_user_simd.c
 create mode 100644 tools/testing/selftests/bpf/prog_tests/user_simd_context.c
 create mode 100644 tools/testing/selftests/bpf/progs/uprobe_user_simd.c
 create mode 100644 tools/testing/selftests/bpf/progs/user_simd_context.c
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_user_simd.c

-- 
2.56.1

