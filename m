Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798518041;
	b=ivRdv9FEsHnB3jjkuqRPXUrIuIKECEjRz5Yw9yEyPxDlu+mwgthtHbUCHE2GjwyTn/ra
	 5hXYunUmK0D1zE07qYGp5Uz53l/s+Vxl4zYdAc1hY4B1JD3fbtOGwezAS45tGKLbCpwdd
	 FN9flkSXgC+9rOKFqb6L20LipL44YPH0WNbMxri0g+sOwujhdz8A4COy6/GzfVcEcwi/0
	 hdhE9C7V9tR2wG9JUr2AQjgZe/gULXWoDBGfv1VEEGF5aDwAAGJEVu+QnZidcxsNEULR/
	 C0iqcBJw/FOXx9W0+PH/I+JqZJIOo6D3mKPvTK1MSPX1g+YDmoNPNjWmRBxppN4z+Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798518041;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=P863IhJzgyy0N7+EiM8nztN27xvzgjkFUfSdaD4iegM=;
	b=hWHpuba2MJ4nraGVMgGjIly9+gLAOPMopNDoIlAN3Yh4U3+EwWvV/jmmLb6RRGaSyLon
	 PLO3Mcr0q0FpV4bTk+ym73H3BnYdLjlAMHPSpyZMDhk03kCLuHNlV6HTMNxayoDXtKigX
	 Sugz7SjWCRsShiactOJ0hjEx22cS6gR0PckYmGcYuZNWo7bYR3yIKQyRsrD8uteMSnupy
	 10gqG/IBVY7jc5xG6jCyiJANjHv7sOYusEM+rQ8yQUmRG5jMky9axq+FzIRwybIQOcufV
	 HovFNXKAhev3MNyMa3U33Uqiv0B5crExUQ35+AFJrKlS3/V/wauJUtC2BEGoJ4+uppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PilIfjJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB31606A31F;
	Tue, 29 Dec 2026 04:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PilIfjJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4008D1F000D9;
	Tue, 29 Dec 2026 04:20:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798518040;
	bh=P863IhJzgyy0N7+EiM8nztN27xvzgjkFUfSdaD4iegM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=PilIfjJegicqdhLUYhxPzpN6f6++dZ7MLEItioMObBUcBAZOmleA/n36wp3Z3UkLy
	 Gm9tTTXThsy4n91kYCLS8fZQqeWjBRkbMrvfWF4DOvgyejLtgCrl5ZwpOYn9na1dqt
	 HUfM235E27z3wqLn6Ei0uj7Hy1Odf3zyoCD8kbmhTVW5L6yHKhhwaOJv8wygPtT+zG
	 F4GAUeelANtkJ6zGYTLUgtWl5JXqr9iM5+cF+SYcapXzTgiSlJwamHj4cgy1tig3Qy
	 uJv4fbBDLbHdZs13emr7F87YVjOoVVDtMVb/85rR5LYtQ5cShTk1kuU6+wuE68f04J
	 dwmW5j4fHiXEQ==
Content-Type: multipart/mixed; boundary="===============8355989027495959687=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <bf4fe410fbad46f638b7fbe58358021bd34f2016ac8dd5a1e111781d38af0df9@mail.kernel.org>
In-Reply-To: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-2-c4e6a5139a95@gmail.com>
References: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-2-c4e6a5139a95@gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test tracing helper permissions across tail calls
From: bot+bpf-ci@kernel.org
To: pavee.zheng@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,kpsingh@kernel.org,matt@bobrowski.net,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,willemb@google.com,horms@kernel.org,shuah@kernel.org
Cc: bpf@vger.kernel.org,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,netdev@vger.kernel.org,linux-kselftest@vger.kernel.org,pavee.zheng@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 04:20:37 +0000 (UTC)

--===============8355989027495959687==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test tracing helper permissions across tail calls

TL;DR: Test issue: the tailcall_tracing_dst_prog subtest may fail in the GCC
BPF test_progs flavor, since it loads tailcall_bpf2bpf2 (LD_ABS in a subprog),
which is denylisted elsewhere. Denylist it or use another program?

> diff --git a/tools/testing/selftests/bpf/prog_tests/tailcalls.c b/tools/testing/selftests/bpf/prog_tests/tailcalls.c
> --- a/tools/testing/selftests/bpf/prog_tests/tailcalls.c
> +++ b/tools/testing/selftests/bpf/prog_tests/tailcalls.c

[ ... ]

> +static void test_tailcall_tracing_dst_prog(void)
> +{
> +	struct tailcall_tracing_helpers *caller_skel = NULL, *callee_skel = NULL;
> +	struct tailcall_tracing_helpers *caller2_skel = NULL;
> +	struct bpf_program *callee_prog = NULL;
> +	struct tailcall_bpf2bpf2 *skel_tc = NULL;
> +	struct bpf_link *link = NULL;
> +	int err, key = 0, map_fd = -1, tgt_prog_fd, callee_fd;
> +
> +	skel_tc = tailcall_bpf2bpf2__open_and_load();
> +	if (!ASSERT_OK_PTR(skel_tc, "tailcall_bpf2bpf2__open_and_load"))
> +		return;

[ ... ]

> @@ -2138,4 +2459,10 @@ void test_tailcalls(void)
>  		test_tailcall_bpf2bpf_fexit_links();
>  	if (test__start_subtest("tailcall_large_stack"))
>  		test_tailcall_large_stack();
> +	if (test__start_subtest("tailcall_tracing_d_path"))
> +		test_tailcall_tracing_d_path();
> +	if (test__start_subtest("tailcall_tracing_sk_storage"))
> +		test_tailcall_tracing_sk_storage();
> +	if (test__start_subtest("tailcall_tracing_dst_prog"))
> +		test_tailcall_tracing_dst_prog();
>  }

Will tailcall_tracing_dst_prog fail in the GCC BPF flavor of test_progs?

test_tailcall_tracing_dst_prog() starts with
tailcall_bpf2bpf2__open_and_load().  progs/tailcall_bpf2bpf2.c calls
load_byte() (LD_ABS) inside the static subprog subprog_tail(), and under GCC
bpf_legacy.h maps that to __builtin_bpf_load_byte(off), which relies on R6
already holding the skb.  That is not true on entry to a subprog.

The tree already records this in progs/plain_c_tailcall_bpf2bpf2.c, which
marks the same classifier_0 -> subprog_tail program with:

    __skip("GCC does not keep the skb in R6 for LD_ABS")

Also, every existing subtest that loads tailcall_bpf2bpf2.bpf.o is listed in
ci/vmtest/configs/DENYLIST.test_progs-bpf_gcc (tailcall_bpf2bpf_2,
tailcall_bpf2bpf_fentry, tailcall_bpf2bpf_fexit,
tailcall_bpf2bpf_fentry_fexit, tailcall_bpf2bpf_fentry_entry and
tailcall_bpf2bpf_fexit_links).

If the object fails to load there, tailcall_bpf2bpf2__open_and_load()
returns NULL and the subtest fails on every run.  The denylist has no entry
covering tailcall_tracing_*, and this series does not touch it.

Could the subtest target a program that GCC can load (for example
tc_bpf2bpf / subprog_tc, as the tailcall_freplace* subtests do), or should
tailcalls/tailcall_tracing_dst_prog be added to
DENYLIST.test_progs-bpf_gcc together with this series?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52443289753
--===============8355989027495959687==--
