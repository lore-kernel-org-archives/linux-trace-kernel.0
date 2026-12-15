Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372579;
	b=bLiGHgnwn9PN9HBQ4HAjz2DOJWUgmwx6LuCIgeKN5a+p9mGybxxkEb/zRR8fcbrr9igV
	 GhDoVOBJz8s9n8AHvXwxQ8RZTipKaCKza10qxv50QvW4DidNeRzTv+gd3iCu0aN55RwXb
	 uboBYvtOZXjga6V3Hr4L/VUNLkdaieyCDOuGqi/S/G8wxkaqUYCJLJZlyzta6zGYYk68v
	 artV5NeyAnhrpZRciXctp+2wAzuA5hkyB5pHbRI+/FpnKIvQEoz3EjgJnG1+hWYL2beHB
	 yThwhcEhF0I9ZHyHjOzoWXrls/eP0v6Ehga7W+Z66QtlVu8xCWnRXcV8BPUNPsxna3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372579;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FcUkC7xKNjSjBCWZ7eO2YYxEqnT35q5J8p4uWL/1adQ=;
	b=BEKnh9QGFAz5yF8IUEacNtzvmwkCxqxHNztDo+GIeLi6fq8QsU2ETgwy5Cs0ahsKfNIq
	 ZO14XpdthQoEn6Oihc7k8X3t39px1th36Koj7xuRWh9KbPWx8nDD5YAvZcIZ3/+5xwq61
	 l0ha1qEQurwvQrIkom/xOChoooNGuFM2dRXFiYBs+SZHX038h33avYQGHMaYnArCATMoX
	 WormVsrLt4hPaJTIaDk5So2PjPGASaes6sTyUddu44SPLpj5ZlZsR5GwhYz2pSpFuz0F6
	 Z2DGwbrXvpidkEIuhAtn67ktiBowsPBDPWyNz43LaDLjLy4RTZF+AcVwFWVOQakVXZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJFf8Kjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A69E606A322;
	Tue, 15 Dec 2026 22:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJFf8Kjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482D61F01564;
	Tue, 15 Dec 2026 22:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797372579;
	bh=FcUkC7xKNjSjBCWZ7eO2YYxEqnT35q5J8p4uWL/1adQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kJFf8KjvdJ8KU4RYoUKYv9sD+WJZ/qa5e5Xi1z2DcmhHgCqJIm9U7me9zTfsgfrcB
	 i5q0WH0lAcogbdrMHUWXypdSyxHjI80CI6imhgMiFGmzGgwyalxSXIZ0622QsGexDd
	 28DD0up1MPz3iGRdGMU4xPIylXGnjfj8irIkOBEpVfsviT0rUTgl33VWhyi5v5qUkM
	 UnlHKtayVrtf5mybhl2mRgQlctjevFf47qV4WeiRNt3YkLRv7dOgzhxPVIKULKEE3B
	 ZXoILyeyU49QFv2wGt/aLrjcipmyA7SbYrMTgk/YoixmYNjfbU33AvLRZuRNJW1AJO
	 90TVr62Z7hPgA==
Message-ID: <sashiko-outbox-271506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/3] selftests/bpf: Add uprobe_multi pid filter
 tests for fork and leader exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261215215837.43356-4-od.bjerke@gmail.com>
References: <20261215215837.43356-1-od.bjerke@gmail.com>
 <20261215215837.43356-4-od.bjerke@gmail.com>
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
Date: Tue, 15 Dec 2026 22:09:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: pid_filter_fork() races with test_bpf_cookie()
  under -j
--

commit 880704d002afad77b746482d663b21b82eb8da9c
Author: Odin Bjerke <od.bjerke@gmail.com>

selftests/bpf: Add uprobe_multi pid filter tests for fork and leader exit

This commit adds two uprobe_multi pid filter subtests covering breakpoint
removal after fork and probing a process whose thread group leader has
exited.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b=
/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> index 7fbcfddc3cc36..2a93cd8b7fc08 100644
> --- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> @@ -1212,6 +1212,147 @@ static void test_pid_filter_process(bool clone_vm)
>  	uprobe_multi_pid_filter__destroy(skel);
>  }
> =20
> +static bool func_1_armed(const char *insn, size_t len)
> +{
> +	return memcmp((void *)uprobe_multi_func_1, insn, len);
> +}
> +
> +/*
> + * The target forks after the attach: the child inherits the breakpoint,=
 and
> + * has it removed at its first hit. The target keeps it.
> + */
> +static int pid_filter_fork(int go, int ready)
> +{
> +	char insn[4];
> +	char c =3D 1;
> +	int status;
> +	pid_t pid;
> +
> +	memcpy(insn, (void *)uprobe_multi_func_1, sizeof(insn));
> +	if (write(ready, &c, 1) !=3D 1 || read(go, &c, 1) !=3D 1)
> +		return 1;
> +	uprobe_multi_func_1();
> +
> +	pid =3D fork();
> +	if (pid < 0)
> +		return 2;
> +	if (pid =3D=3D 0) {
> +		uprobe_multi_func_1();
> +		_exit(func_1_armed(insn, sizeof(insn)) ? 3 : 0);
> +	}
> +	if (waitpid(pid, &status, 0) !=3D pid)
> +		return 4;
> +	if (status)
> +		return WIFEXITED(status) ? WEXITSTATUS(status) : 5;
> +	return func_1_armed(insn, sizeof(insn)) ? 0 : 6;
> +}

[Severity: Medium]
Can pid_filter_fork() race with test_bpf_cookie() when test_progs runs in
parallel with -j?

Both test_uprobe_multi_test() and test_bpf_cookie() are non-serial tests,
so test_progs -j runs them concurrently in separate processes sharing the
same /proc/self/exe inode.  In prog_tests/bpf_cookie.c,
uprobe_multi_attach_api_subtest() attaches global (pid =3D -1) uprobe_multi
links to uprobe_multi_func_1:

Worker 0 (uprobe_multi_test)        Worker 1 (bpf_cookie)
pid_filter_fork()
  memcpy(insn, uprobe_multi_func_1)
  attach uprobe_multi (pid=3Dchild)
  fork()
                                    uprobe_multi_attach_api_subtest()
                                      attach uprobe_multi (pid=3D-1)
  grandchild:
    uprobe_multi_func_1()
      handler_chain() -> global
        consumer keeps breakpoint
    func_1_armed() -> _exit(3)  <-- spurious failure

Because uprobes are shared per (inode, offset), handler_chain() in
kernel/events/uprobes.c skips unapply_uprobe() while a global consumer is
attached, leaving the breakpoint armed in the grandchild and failing the
test with exit status 3.  If test_bpf_cookie() is already attached when
pid_filter_fork() runs memcpy(), insn records the breakpoint bytes instead
of the original instruction, which can also fail the grandchild (status 3)
or target (status 6).

Probing a dedicated noinline function that no other parallel test attaches
to globally would avoid this interference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215215837.4335=
6-1-od.bjerke@gmail.com?part=3D3
