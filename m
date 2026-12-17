Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473232;
	b=4co3zZSPE7Zvy5cfRC70x9I4pgNG/YqNsmU2Uta3xctmWFBj9PN93KgKGbDlDUGHBXuc
	 UYI08M5FUo5yjNrnoP5BsSdScCiuzW/zGvjgQlwy5eKmmGMEMiWI252qjJSESwnxY4ho1
	 h1johg37VX4jnnry8iGIPJdSCDIRzTs5RQTxi0DQXO70fiFg2YAx2Di3P62Sh4WDszwqK
	 3qQpjmxlhbByKDam79Myrwy8L6FtZ33wstdvxJVPpCLOqy80yjCEDS1jiZSfXAW36JVms
	 1LnNhLjuyC5ZeO/kXVZ0C6MFOnEL1T5BszAIfIvnZqYQ7MEPODdnYHNJk2H3y5Fh7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pvKoDEb3AROql/d3StqNi9DBim4sPu/0/Ge3kYwVU5I=;
	b=Z7DW4HxEAoO92dnFxKtFnL5HR/pqpTwLrG8oarW9Hl1dbp5DcAVi+aEYMVqR2VwE2jzT
	 fJf2EZPZ1DiN0+no3SSctUMHSPzZntudyyvhj+EWGwaVySgB+yi5isjFrhoEf7qvni4My
	 p2VmlD5zf30hoFfY7JF3z/yay/a+PuxU7tPDAROjCgqbmscKjZtZYfXuQcvRFNecpVDA+
	 HyPKEcF1junFJNU5JmQ/qoN1HL1w167G0MYnAeJ/DTWhHpdiwciR9y4oXl7cVxRCUwuPH
	 LEB6nd0H59BBD7TDpWjX8rpfwXOvv1lRTkKSjZbDwRIM5qFE5mPQ07KhFGR/j+KJ94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kabFJWJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234BE606A31D;
	Thu, 17 Dec 2026 02:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kabFJWJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980021F01565;
	Thu, 17 Dec 2026 02:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473231;
	bh=pvKoDEb3AROql/d3StqNi9DBim4sPu/0/Ge3kYwVU5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kabFJWJahuIgAbzsldL9vQdgInDz5XRF+x8n0zXfkDvHFBvRw0uMIdKSoB+llNfhg
	 WbhgXpZF4JOmTPLzupezMFgQyY1klezgHkSo/XLJUmV54iO48crzDGetWJoPRNMbBi
	 eWAONTwq1/gBEPu3EJrmtqsML4FM2jBpr2SHUHKMR7OHBqmlcQ8goXlcBN3EwZGrt0
	 ptLtWCml1TlmQOEpVh7/tCSRJTjLakiBahMR/5alsUgfWd5OrW6ELUhYAFHORbBBQQ
	 iV2ixFPcAjndEIwyeXlSUiSqF4CLIcOc8LOmTT7iGyz3P9S1+zxYEv8pPGG56+5ssH
	 dYfv8hRK/5g2g==
Message-ID: <sashiko-outbox-274345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 4/4] selftests/bpf: Add uprobe_multi fork
 removal test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217015555.30191-5-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
 <20261217015555.30191-5-od.bjerke@gmail.com>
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
Date: Thu, 17 Dec 2026 02:07:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/bpf: fork_remove_thread() calls
  uprobe_filter_fork() after vfork()
- [Low] selftests/bpf: fork_remove_thread() ignores vfork() child
  waitpid() status
--

commit 21d2db38c523badbd930cfd9590afa8ac22f4e5d
Author: Odin Bjerke <od.bjerke@gmail.com>

selftests/bpf: Add uprobe_multi fork removal test

This commit adds the filter_fork_remove subtest to uprobe_multi_test.c to
verify that a forked child removes an inherited pid-filtered uprobe
breakpoint on its first hit while a vfork() child leaves the shared
breakpoint armed for the target process.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b=
/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> index bd826f36d5bac..49f3a7228b197 100644
> --- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> @@ -1339,6 +1339,168 @@ static void test_pid_filter_leader_exit(void)

[ ... ]

> +static void *fork_remove_thread(void *arg)
> +{

[ ... ]

> +	/* a vfork() child's hit must leave the shared breakpoint in place */
> +	pid =3D vfork();
> +	if (pid < 0)
> +		_exit(1);
> +	if (pid =3D=3D 0) {
> +		uprobe_filter_fork();
> +		_exit(0);
> +	}

[Severity: Medium]
Is calling uprobe_filter_fork() inside the vfork() child safe?

A vfork() child runs on the suspended parent thread's stack, where calling
any function other than _exit() or exec() is undefined behavior.  Under
supported selftest builds such as ASAN=3D1 or RELEASE=3D1 (-O2), executing =
an
instrumented C function on the shared stack can corrupt the parent's stack
frame or sanitizer state.

Using clone() with CLONE_VM | SIGCHLD and a separate stack (such as
child->stack, as spawn_child_flag() already does) would test the same
shared-mm behavior without sharing the stack.

> +	waitpid(pid, NULL, 0);

[Severity: Low]
Should this check the waitpid() return value and the vfork() child's exit
status, like the fork() waitpid() just above it?

If a kernel uprobe regression kills the vfork() child with a signal
without removing the breakpoint, discarding the status lets the parent
continue and report success.  Checking waitpid(pid, &status, 0) !=3D pid ||
status !=3D 0 and calling _exit(1) on mismatch would catch that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217015555.3019=
1-1-od.bjerke@gmail.com?part=3D4
