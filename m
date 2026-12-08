Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734713;
	b=2P2lD4iaixDbQZVU5DVFZ6CCAuurYMnGTr+v5ItDkcDISIJyQ6CnvwUjUheK0wWTVWLT
	 QODtfxyjSsF2CLeBJ6mALrYlaXGC0htb2bNqqTiSeXHwTRVK7cU78KUm2rmg96waW3TM6
	 P/aY06u7Fv7wKPwLYIgvhvt/TfhRoRubggq3dsRNUrWJcLZ06guP7oovflC5CajHv1heG
	 uuc3uxSZDahxzJSJt8w+uuvodM0nUEMN5jEbmIqjb7DZUQ8zABNSwOJNlkT2RxUvcM74x
	 NqBwcYaFToXchIdvGrfFGOC4yekyxBzZL9LZbwPwtdtwpcB6PaIHKviauOEYlrJV86Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
	b=SoxyK/9jNAi0Xllv9K+jK3jTEV6F7RHlQ6L+dXy58OeHTbR0Ua391Rjo3Mn7/+wJGEHq
	 hDBIvjT7O3qstjT4qVoQOUYgQsqpTjYBNf9MZW32tm1w3gu4SAi7YZwCM55Isd2nLJa4a
	 sscB6PVNOyiBp4MABZCzO6OED6BilEoqMAF2ACfQQ66AipPsC/eSSrWwF6uZugEpI5QlM
	 UQwAnUSEBYzwDVvzo4y2IoNxNzwFTTMmTv6k1Gxvm9RIN1Z+NbzVol3uOo0/lLX/EMCeC
	 OAZZFsxMRuuPibFZW4kDs0Bhr31VOA4PCexZhAxCR5wLO3wCcTQldcy5SE7Jvv5oXeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC4B1606A33A
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC4B1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q38ZpGna
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so38850361fa.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:58:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796734711; cv=none;
        d=google.com; s=arc-20260327;
        b=U2FT08aRL/TzGBw8k4lXwymFl0JUU8BMBmQ5eCwCXduv7PhbAk8F/bEm8V+4dqyyJD
         ACO7jXUSpdH0GPY4jg3Y7daCMdrOTmL+cpVi8UhgILr7LzL0Hyl/9pAU5XlfUfN9kXR4
         ArJi8zSdacl8nj3TKlZi9Vg+9zXdAUQxzaQpoag206HP5dL4EW5ar59Sv2STKg8VMM6l
         1VJ3NZlFcH84MwKH2t0FR8K3WpBj2y+gVRdXGCcuX9E7BXNQ2ovuIYSNOuk3tazCQcop
         dwBVxfBUJPPl1yEB8rXlZFt6rZoe2vhbXzmfgC/TKo7il/tsdxauo3Vj/ZRgDSx7fIiW
         +MHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        fh=yHUDPMJVlPxxTQI2qAT01JnLXUAcRZ+WAdZP04YyBtY=;
        b=eqBbRgDZEO6YDg0BZXPxVA5qEKoKv3egmi+N6V7LehlhwUrIFNy8WP0jYJCY8W9Mia
         XCes3EKeV3tE4xmIkgkKqBIe6UHJjmjJp8MdsTOEpFrEc7UyTkfS2lsXdKorE3eTFkYN
         euc3y8kegMq9q3eoemB6oTiIdnmp//BbG+WahH6F0G9h9ZZtZexl7wIGU6Q1x4zyYfFv
         aEubjdQB9EpFUGuOyfurz/4OV2rbmwMPlkf2ZptYMT4Z0x/345P7WuhXggZdnWaDAShG
         KQ4d+JqaTNVhaVNuPZkshufVZB5rEwoOoZlb4ru7kMPFD06jxcHhaJ7c6w2keLc3RRAT
         shVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796734711; x=1797339511; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=Q38ZpGnaKdUYiGUt7A7Pk+is3K+lTc0Z8r8jlyKWQ+Umbzf7gpS3WVfYS1yxaWyskW
         mmYqPVdKGPK2AV19WwJtvtCiMOW3Nt3AFzcGNj8sHq31JOKBUI5tK6cvDzN7nDH/K4QL
         O9ZTIiHcmhEMSpjHiv3EY5vnYFaUZrOfAc8A8Jmas0dOX0vFMy0oNs9pYnurvbw9Zg15
         pi9UAdRs9Jm78vJzeGCmmi4Sdw0vnIuYmhhCj/jf5OcskBEm9unRXHwer+q6u1V0RLH9
         fW9Y/8t9QhNUTrL9Cb2RKfv2Ri3PhZO0R+cNE21l9QxIi2flNaK9twbhTdw9gJx0kq2m
         iopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734711; x=1797339511;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pCxTjNrkZqF5j+PmtzQVqQYKCfiARB2Ha2HEimSFfE=;
        b=0m5mCn8BCJZa4gj3cnxTJUWQUAktFZDFJkyH/aBnmS/02EqyQ6kpYpXIavv3h5FWpo
         B5aCzEaPb7f6czVP2+dxNHQm+91AuwE2go40rMtr+Z2OL2KF0OtIAVse/hC2b4V2JO0G
         HOsnKIYx1jjKUasj5iRNnG1HVe6gDwYgFIvxpVvQxk3/Pftx51frWzg/95DzgDrxJwnw
         FpfOTFdHHp5a4boqftlRVtjGvmg6kcG43PMuoxIC7gXUvJO8/w0WHy46Y5LcvKvlNyhw
         ZFEi4TgvEKNTbY9RNUmC3LzukHCN0fx8fT3AHrp2RlL1zoPJQFr92SWxqN4KRmYEjF3O
         6vvA==
X-Forwarded-Encrypted: i=1; AL+hErEX86KRr3Bjda5ycED9VTRaesKLIHCy96hjUbWYAGOOA14mBvguaR4PRySeRalJGiVkghIromV97iXpXT3GcWyEgpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLlnuJrKlxIcXEAvpPV8J4abaXf1qBSb2nz7kfWIFa31kYuCl0
	mCWzQ8QnlPF2MtDBlmzQCAOCgO1ToGRkqHPDTxFL14mBGOOsQ3HoCDm7CzrLWYOUMHpN/gdzjgN
	bdqZuvdHWxLalURSAVpqUQ22s4AYrkqM=
X-Gm-Gg: AZFdTZcZ5Wbqna/ymZS34OgyR83nyEBLZ0zBmZzy7jf5udAzzISFfY/dXz94kDUCc5+
	Zuyf6h9Gcn/NnrVVL7DqcKLm+UtEsqUoY5LsC1obVN8KEMGaH/SF/FNsJLdysRxFUMq/dMTeILd
	XEUrz2zXleipp1L0kSlqdyvhSmWmCo+zwdhfVN5p/9o82yQh3w4mwJ8eWP8lt8T1Ihq2o9Nbcyb
	SUNK4AiEOszt+R8eonu8g9TFheh0xiGOUqHP+nyGUSs6LaAnYcs0qfVhfGH+XsOShGDgeQh4hmY
	wb8sbpA/jp/ZdvLWJ01bfDDizcb35xI5xDx5JDIf/y5+AKQq4NZqrz9kxELlh/3nEj4oLo9dQWH
	mX4GHBLGmiFWoWZexu+LzIxiyjjDwQQ576N1mV1523t+D57QFli4Ypj63PKtJix4EOBLfPfxeQJ
	dUzNOkmvJ3HAHpunIk9ZhFScHGtf0+Zd+4CJlBpC0FXnvRwxSQ
X-Received: by 2002:a05:6512:4024:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c39bc43a66mr1686601e87.65.1796734710957; Tue, 08 Dec 2026
 04:58:30 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Matthias Bertschy <matthias.bertschy@gmail.com>
Date: Tue, 8 Dec 2026 13:58:20 +0100
X-Gm-Features: Aa3M54pnmwH7quUVlPdYzPciH5E-hIye1R_QHZc6QL26CwgPh4cmRg6NrmOeq2w
Message-ID: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com>
Subject: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints only
 run on CPUs with a perf event
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mykyta Yatsenko <yatsenko@meta.com>, linux-trace-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

Since v7.1.6, a BPF program attached to a syscall enter tracepoint
(PERF_TYPE_TRACEPOINT + PERF_EVENT_IOC_SET_BPF) no longer runs for
syscalls on CPUs where that tracepoint has no perf event, when the
syscall's enter event reads user memory (execve, openat, ...).

Tools that attach through perf_event_open(pid=-1, cpu=0), as
cilium/ebpf does for every tracepoint, now see these syscalls only on
CPU 0. The exit tracepoints are not affected.

#regzbot introduced: be94a3a77e7e

Cause
-----

The 7.1.y backport of 2c2b322acdcc ("tracing: perf: Fix stale head for
perf syscall tracing"), be94a3a77e7e, added this to perf_syscall_enter(),
inside the "if (mayfault)" block:

/* The above may have caused a migration */
head = this_cpu_ptr(sys_data->enter_event->perf_events);
if (hlist_empty(head))
return;

In mainline the same check comes after the BPF program has run:
57918341dd19 ("bpf: Add sleepable support for classic tracepoint
programs") had already moved perf_call_bpf_enter() in front of every
hlist_empty() check. linux-7.1.y does not have 57918341dd19, so the
new early return skips perf_call_bpf_enter() whenever the current CPU
has no perf event for the tracepoint, even though a BPF program is
attached (valid_prog_array is true).

perf_syscall_exit() has no such block, so exit programs still run on
every CPU.

I checked perf_syscall_enter() in the published trees:

  mainline, v6.19, v7.0, v7.1               OK
  linux-7.1.y v7.1.1 .. v7.1.5              OK
  linux-7.1.y v7.1.6 .. head (v7.1.13)      broken
  linux-7.0.y, 6.19.y, 6.18.y, 6.12.y, 6.6.y   OK (no backport there)

Reproducer
----------

The attached tp_cpu_repro.c (no libbpf, no clang) loads two tracepoint
programs that each increment a per-CPU counter. It attaches them to
syscalls/sys_enter_execve and syscalls/sys_exit_execve with
perf_event_open(pid=-1, cpu=<C>), runs 50 execve() of /bin/true pinned
to each CPU and prints both counters per CPU.

  $ cc -O2 -Wall -o tp_cpu_repro tp_cpu_repro.c
  $ sudo ./tp_cpu_repro 0 50
  kernel 7.1.13+parrot7-amd64, 24 CPUs, perf event opened on cpu 0, 50
execve per CPU
  cpu      enter     exit
  0           50       50
  1            0       50   <-- enter missed
  2            0       50   <-- enter missed
  [... same for CPUs 3-22 ...]
  23           0       50   <-- enter missed
  BUG: enter program missed execs on 23 of 24 CPUs

With the perf event on CPU 7 instead, the enter program runs on CPU 7
only. CPU 0 also counts in my run, because another tool on that host
holds a perf event on the same tracepoint on CPU 0.

Opening one more perf event on sys_enter_execve, with no BPF program,
on CPU 5 (EXTRA_CPU=5) makes the enter program run on CPU 5 as well:

  $ sudo EXTRA_CPU=5 ./tp_cpu_repro 7 50
  cpu      enter     exit
  0           50       50
  5           50       50
  7           50       50
  (0 on every other CPU)

The expected result, and what I would expect from v7.1.5, is
enter == exit == 50 on every CPU. Note: I have not booted v7.1.5
myself. That comes from reading the source of each tag.

Impact
------

Inspektor Gadget records exec arguments at sys_enter_execve to detect
new containers through its fanotify container hook. On affected kernels
that only works when the runtime's "runc create" happens to run on
CPU 0, so most new containers go undetected, and nothing reports the
loss. Every tool that keeps state from a syscall enter tracepoint (exec
and open tracers, for example) loses events from the other CPUs the
same way.

Possible fixes
--------------

Either drop the early return from the mayfault block in 7.1.y, keeping
the existing "if (!valid_prog_array && hlist_empty(head))" check after
it, or backport 57918341dd19 before be94a3a77e7e, as in mainline.

Thanks,
Matthias Bertschy
