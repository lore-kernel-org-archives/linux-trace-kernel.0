Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473166;
	b=iYlmO3uphhAHhbL7ijygBWvd4mVUmq2PpDKVBKzLtUjByqQApVz0xzxSQHBH/wXLSQeM
	 w5GLDANIBJtEI55jjDSDWBHJKHM1nlxjCpzCfUmsf4yo+maQOMzUIdTty7OIrvetvHJMc
	 ul6CgVeiD5xO01GjsHSJmdX2EFQkhVniWpaJDv6SgIhRtk5ziWODMFJDlNae4wVyTXYrb
	 c+3cE4eLJ62cpwSFPvO6Y5a06dZCKKqV9a7vNF2xnROOVE+FpM5Hmk5RsZqcpmdXBzhVX
	 duMObM/qqsoa5V5XqFFeqmZ0fEC8KZ6MFFIvEBTef2BfTl5IO6Qnux8MJtjnU7uDvEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tczaWDLnsEwgUvq7R0iWYJg/6RjM5tSaX2ds0c/kQ7Q=;
	b=GKQaiTgJmbM86iOVV7L3PY7u+9dQnhpoMf3NYjY+etoHSYxb+O0XwIIBgBGJO7i4Yvm2
	 XhAMf2G82fQeftOX2MVUuzRUx63Qse5k5NYXOBPgXNgS5esQ6EdXUyFp6V1emkv8rk7pU
	 C2SNMOfXutV/RZ1RpK3wAsJlCfXRpXLbTa5DKQWSHPO/3UfgyFW6ql1YMBXC5cuK+LPgs
	 cnPMtlns1vzNUO/cBFmii86QqcW3oEP5CYf53Pyh4oaVAe4O10z+NfYlIbDgRQO1uKnR3
	 1DWj0jWczeTL45MSbWu7HI4B9ep7fMnJd/dEp61B3bUpiEmibq38+9VZaAfjrBW8UAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewIFZcaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC0606A31D;
	Thu, 17 Dec 2026 02:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewIFZcaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEAC1F00936;
	Thu, 17 Dec 2026 02:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797473166;
	bh=tczaWDLnsEwgUvq7R0iWYJg/6RjM5tSaX2ds0c/kQ7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewIFZcaDC9UE7p1Tm+qdcN05Xpfrsp4Pu0A8ulsiC9z0LU3HTacz0cSHLD5LE5BFh
	 09et7lNhcazdxEl7jxMOHKo+66Y0dr4UKoynEJcpqKcxIyS5i1Ryc4ORGKqwvLO6+z
	 j01/05OMv+bf738cP54+4p+eh30yG7OIuS7K12bLLTZp7OHoY1skiGyPiSjKwN7oGZ
	 u7TMGKRhGsBl467jCudyM5PzwUDE0G0bPuO7Do2be+PIkWnuJxkXBOdmRWiv7CGk98
	 134gvgty9hbAWIHXAMmeU0HytcaipPzC3YgUPaiwgChjPAPUabwx2Di3KcDQEA2i9S
	 nmMjJetTWlLlA==
Message-ID: <sashiko-outbox-274342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 2/4] selftests/bpf: Add uprobe_multi leader
 exit test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Odin Bjerke" <od.bjerke@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261217015555.30191-3-od.bjerke@gmail.com>
References: <20261217015555.30191-1-od.bjerke@gmail.com>
 <20261217015555.30191-3-od.bjerke@gmail.com>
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
Date: Thu, 17 Dec 2026 02:06:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/bpf: double release_child() in
  test_pid_filter_leader_exit()
- [Low] selftests/bpf: non-async-signal-safe calls after fork() in
  spawn_leader_exit()
--

commit 41264ab5977de4751f02f2e087af9f77fab5c019
Author: Odin Bjerke <od.bjerke@gmail.com>

selftests/bpf: Add uprobe_multi leader exit test

This commit adds the filter_leader_exit subtest to uprobe_multi_test to
verify that attaching uprobe_multi to a process whose thread group leader
has already exited still triggers the BPF program when another thread hits
the probe.

> diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c b=
/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> index 7fbcfddc3cc36..bd826f36d5bac 100644
> --- a/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> +++ b/tools/testing/selftests/bpf/prog_tests/uprobe_multi_test.c
> @@ -1212,6 +1212,133 @@ static void test_pid_filter_process(bool clone_vm)

[ ... ]

> +	child->pid =3D fork();
> +	if (child->pid < 0) {
> +		release_child(child);
> +		return -1;
> +	}
> +
> +	if (child->pid =3D=3D 0) {
> +		close(child->go[1]);
> +		close(child->c2p[0]);
> +		if (pthread_create(&thread, NULL, leader_exit_thread, child))
> +			_exit(1);
> +		pthread_exit(NULL);
> +	}

[Severity: Low]
Can this deadlock in the forked child?

test_progs sets up a SIGEV_THREAD watchdog timer in watchdog_init(), so the
process is multithreaded at fork().  Calling pthread_create() and
pthread_exit() here (and stdio calls in leader_is_zombie()) without exec()
can hang on a locked libc mutex, blocking the parent in read().

Using open()/read()/close() in leader_is_zombie() and exec() (or raw
clone() with SYS_exit) would avoid post-fork libc lock hazards.

[ ... ]

> +	kick_child(&child);
> +
> +	ASSERT_EQ(skel->bss->test[0][0], 1, "pid");
> +	ASSERT_EQ(skel->bss->test[0][1], 0, "unknown");
> +
> +cleanup:
> +	bpf_link__destroy(link);
> +	release_child(&child);
> +	uprobe_multi_pid_filter__destroy(skel);
> +}

[Severity: Low]
Does this call release_child(&child) twice on the normal path?

kick_child() already invokes release_child(), which closes the pipe fds and
calls waitpid() without resetting child->go[], child->c2p[], or child->pid.
Falling through to cleanup double-closes those fds and repeats waitpid() on
the reaped PID, which can hit a reused fd or PID.

Resetting closed fds to -1 and child->pid to 0 in release_child() would make
cleanup idempotent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217015555.3019=
1-1-od.bjerke@gmail.com?part=3D2
