Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798060014;
	b=zHMFaZ1VztsogvbfX8XiwrG3V3aprpE7qiaMSG8VsqUILecyBk7v6qq27Io0wMpQy53O
	 iS3lJWtF9t06aaN0EV9MDtoNqT3R8CkoBGz9drwukc9qJyBt3rU8H5/dvV5TPTwwaFV4I
	 65e4MwVObJcgI9ghfbSFdeQJZVYCAbyheN+wFem3Aa6oEILUNxOqbF3+eHQV4nt5tfWzB
	 YBcN5meKd2LxmiqiZY9FMmWEiKZhbnVveFjXduCXNp2EEGFrL6PflZoGsCWWSRSz/q4tT
	 5KZImOlYwL8OUUEWVuUyixDxQVAoH+up10cNCU+WPG60GIRCnGBXX+gSLx/X8CZUuxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
	b=XKos1SRtHQvDlck5Ti08L5mMzyc6cVxcXyW5C6bmms4Ozz5QbaQ6d/I7VmEhr7TyokHV
	 mGMfmkuZ5xkfXkyj+YHN0ZxCx1DTL1/ZIquYkj6rYB7geKO62GmuiZ+uafFe3HKP4HF1R
	 V9G9JCi4jgixxiQE/r6Vn0Net0dT366RqdTTxVZq3fU0qzOEtkXoYhoBKV4+M7K3Hwhl3
	 DHIG+prZ55CTYam0osIdqFtCHqLldo8rs0rL3vf+lRp9KhaCGrmRqNfQxf/CEECRkVdMP
	 c3h5RMV68RQhzPrcF75L2elNOGHjFqEUGQjQmXylwBIXNs72cLi9lLTUETLzQEma8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG;
	arc=fail smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D866606A337
	for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 21:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D866606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso4016003eec.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798060013; cv=none;
        d=google.com; s=arc-20260327;
        b=dk5aJHufIvCFYKCGTASAux/bGDi3KUjTCOAJ0rcGrOtbM85hS+G4lg1ovqrDCN7sPZ
         L8RpAgGauTAUjkD+tnXX25dgb7kD81LNr5vbwplwCLdckBxmvVIiuLvwvsGyK5m6zcKV
         aGHm6X4gc0cEYZ9ltGGfVXQIfvCOua3A6AKiQZ+QSmKrGJuud8CELJ5Q+4V2Qi3fRSFj
         RDt/vCsh0r7wF/Of+vq1sHiNtWSRFBJc3nJVUGyxZ7KD+P3TgWvuweiKlnKBj+Rl8vJe
         Un+szTzn7dBmlzS1c6md0kIOPSGpWtpD03lBF6dp5OqurDXnQ6clTh2pFqD+qrYpVh9X
         SZ/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        fh=6CKCSocLFOcI2gbbh4RMXx4s5Z0MmJ6hp9pRId7eMcs=;
        b=CIVNMBvpeZmCq9cg3DuYUOs3prmZ7ew0n31vU7kKM2l2fTi1EmNMHCrt1zTAooFYq3
         jssRKhYJvE6U3Yew/wE3MqEEn5ouuyc+OUMY+Nnyt9cXwWFYconQEHGQlOXXBml7TJ6c
         CYPauqRLe05ewESoNh8ZdniM8t1Xz1ixKShYMk3fhLqD5PBm1Bx2APww9Iiiff2I/sR+
         j9aRiSXHIC6Sp0aPztfrGPVaKbiBEr9e7OXFc0B8vzy1KOKV8W03bwRIkgDzjD7L+dBV
         i8f/JmEJGEPk1CISfjvFzr+1IZRgMiom263xU6TcoJd/t0T+6wueRTzsSMqz7gyepAED
         CPrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060013; x=1798664813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=EEADukVGIs/BiLIqe6JhxFQO0yqL8yvkzGRkSxUwmMI5Lf/E2r2jDx7KwZTlrnXZ83
         IeoiRSmxvh58LcEM44BipS/kOt8o79zn06gj/+U4XDUNSBmwJq8u9rXtWPliEYXPU08T
         6uKuD7FTe6EBCnclTsOZWellxoISWKECE+Nys58181tiSOV0MP3X4T5WYr4vzEZU2g58
         gMDBcsB65qKffJ1IcVkRZs6lS5Ups+WrMjoGAjBuB+4QbZohnASeUI+Ho64xK4q9y/fu
         3/0kJCEQ4vGvn7wTsER8gT4RUNNY5dVFJl54U/DD51fQII31ADLmNgbCaeRcjMIWMldD
         2F6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060013; x=1798664813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=HK1EjCeA68B20k37CCNxBsiT2Tdd0L3YMkJcDUGcofX0U96lZ5obhWdzAyLLm18/9p
         VEyCLlUsogcUNi5yMC2IywPm/onxH3OJ5qGr6GIXSvpexAWSRi0SI3/oR/NhDlwYXDDC
         RW1c3qwLfayXJ/tGUEG9PV4YtP0NUAQ5UhPlkaOWvpMUr1g4EUwHlSjVb1rFGVZZ76Mr
         9pS+pNAe9XgfNJbS5VtxMvT0vo4PsOw/e/17Q2kxw+jICZfBvfi9DYqWKk6Th+lyYoEm
         nXKYBx2I7dDHpvSuDV+5Qpzcs3bJkdXiq/1zEf5vcMgMmVVzbnJV5Lh3PxgJvUkJtKSD
         L4Dw==
X-Forwarded-Encrypted: i=1; AL+hErHZt5I4caEID9b5wNQP7GraD7NCNiNSHhB3dtlT3O8Hg4wenmuY7xO8ncDOE/guzXKo7Ur+wTEBazOsVoI7R4HEEXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9zMNCrUBQZ1UPNKsMIfJwqYUHrQAnT42RpGPHCQB9XV0IBRKE
	bEHnVO2IITUgJcvi+0NQO2+BFiSoyFjWNbN23hZ9fWMVETQia+TSEuyTNpm50Np3SsLQn16mtef
	EfZ32/irF5gc7a8fnI3EsaDyS3ERqJVI=
X-Gm-Gg: AZFdTZc+9zozXA1B9jJV0+PFdb9LXCOoxS7ahkc3B2AhJzNki8NeVwD7nQFqbRR4D/N
	M8oXEiT2ZTI3JEycIsGW5e7KJ6f/hHeQyvcFU8Clt0PsyAqETK/E9w0XOCLyWyvjxJo0cGohIPe
	fB2OhxEWgraQH2QDJwGmBsxLA5kU7MGO8RLDeDIvGjYx5PwE9ZWJWlWb3DTX9xtgxUFXERVWK5x
	Kks6nkifumj8EdVaTIvlim4Saolx8YydA9hqPFhcAinoqdzPARSIiuSNKNqN5BDsHDdbyGxoKbb
	6nGXQ6kbYHId9JHaQS+xzOzUqt5qvh5nX7ZmtC7ctCfYR2Cnp3CQZY1PC8TH0DPtQoLuyoMP8EH
	m9T5gM8hggWM6L59bfsYWjUYY3Mz5oRM+PUH7BZgEeAPolIAF0yb+f06NtL96+0Xmn2YSsoRvF/
	DxiJTv7JtoUzfSCHt/7RqimhKxZ5uiK6ogO6oLBgi1rzlfLSc=
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id
 a92af1059eb24-1c9b40ec12fmr5876314c88.4.1798060012858; Wed, 23 Dec 2026
 13:06:52 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222173018.679096-1-yehoshuapw@gmail.com> <20261222173018.679096-3-yehoshuapw@gmail.com>
 <sashiko-outbox-284744@kernel.org>
In-Reply-To: <sashiko-outbox-284744@kernel.org>
From: =?UTF-8?B?15nXlNeV16nXoiDXldec15o=?= <yehoshuapw@gmail.com>
Date: Wed, 23 Dec 2026 23:06:39 +0200
X-Gm-Features: Aa3M54o37uBI_aEnKStDu4StjxPyMq6TQHHAdJJ6gCPSlXRHIdsaYRgR2Y36_S4
Message-ID: <CAMcanRVjbxQrQ_sfpemUu6ropSvOGHBE9MRT=7Mj+ox7epocUQ@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, 
	naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function

DENYLIST does not work here: it only applies with -d, so manual runs
could still fail. From reading the code, the redirect subtest would not
pass on arm64, loongarch, riscv or s390. Leaving the guard.

> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()

v2: added a reason when the fail_function inject file is not writable.

> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall

v2: fail-nth is opened in advance, with no other system call between the
write and nanosleep.

> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()

v2: added a reset right after the call.

Also in v2: fixed a crash in patch 1, which is why BPF CI failed. Since
commit 71531b583c94 the size pass has no image, so two stores in v1 went
to an address near 0.

On Tue, Dec 22, 2026 at 7:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function
> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()
> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall
> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()
> --
>
> commit a75fbc2643cf08409cb16eb3a5fb4528022f9a53
> Author: Yehoshua P Wallach <yehoshuapw@gmail.com>
>
> selftests/bpf: Test fexit together with fail_function
>
> This commit adds a serial BPF selftest exercising an fexit trampoline
> attached to nanosleep together with fail_function in both the resume and
> error-injection redirect paths.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function=
.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > new file mode 100644
> > index 0000000000000..84601cf4b51ad
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > @@ -0,0 +1,59 @@
>
> [ ... ]
>
> > +     if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
> > +             goto disarm;
> > +
> > +     /* EFAULT, unless the call is redirected */
> > +     errno =3D 0;
> > +     syscall(__NR_nanosleep, NULL, NULL);
> > +     if (inject)
> > +             ASSERT_NEQ(errno, EFAULT, "redirected");
>
> [Severity: Low]
> Can write_sysctl() consume current->fail_nth before syscall(__NR_nanoslee=
p)
> runs?
>
> After write() sets current->fail_nth to 1, write_sysctl() still executes
> close(fd) and ASSERT_EQ().  In verbose mode (test_progs -v), stdout is no=
t
> redirected to open_memstream() for serial tests, so ASSERT_EQ() flushes v=
ia
> a write(1, ...) syscall.
>
> With CONFIG_FAULT_INJECTION_USERCOPY=3Dy, copy_from_user() during that wr=
ite
> calls should_fail_usercopy() -> should_fail_ex(), which decrements
> current->fail_nth to 0 before checking attr->probability =3D=3D 0.  The
> subsequent nanosleep then returns EFAULT and fails the redirect assertion=
.
>
> Writing directly to an already-open fail-nth descriptor without intermedi=
ate
> stdio or syscalls, or using fail_function's own probability/times/task-fi=
lter
> attributes with /proc/thread-self/make-it-fail, would avoid consuming
> fail-nth early.
>
> [ ... ]
>
> > +disarm:
> > +     write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
> > +out:
> > +     fexit_sleep_lskel__destroy(skel);
> > +}
>
> [Severity: Low]
> Should teardown reset /proc/thread-self/fail-nth back to 0 when inject is
> true?
>
> If nanosleep does not consume current->fail_nth (for example when
> kprobes_all_disarmed is set and fei_kprobe_handler() never runs), fail_nt=
h
> stays armed at 1.  That can fail the disarm write_sysctl() and leave the
> kprobe registered globally, or leak into later serial tests on this threa=
d.
>
> > +
> > +void serial_test_fexit_fail_function(void)
> > +{
> > +#ifndef __x86_64__
> > +     test__skip();
> > +     return;
> > +#endif
>
> [Severity: Low]
> Why gate this on #ifndef __x86_64__ instead of using
> tools/testing/selftests/bpf/DENYLIST.<arch>?
>
> Per tools/testing/selftests/bpf/README.rst, per-architecture exclusions u=
se
> DENYLIST.<arch>.  The test is architecture-neutral (arm64 and s390x also
> support BPF_TRAMP_F_ORIG_STACK, and kernels without CONFIG_FAIL_FUNCTION
> already skip via access()), so hardcoding __x86_64__ blocks other arches.
>
> > +     if (access(FAIL_FUNC_INJECT, W_OK)) {
> > +             test__skip();
> > +             return;
> > +     }
>
> [Severity: Low]
> Should both test__skip() paths in serial_test_fexit_fail_function() log w=
hy
> the test was skipped?
>
> test__skip() only updates the skip counter without printing any message, =
so
> kselftest logs cannot tell whether the test skipped due to the architectu=
re
> guard, missing CONFIG_FAIL_FUNCTION, unmounted debugfs, or permissions.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222173018.67=
9096-1-yehoshuapw@gmail.com?part=3D2
