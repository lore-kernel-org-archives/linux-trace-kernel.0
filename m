Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542536;
	b=3rM1tM6thpafFszQgDQ+LqP4QgsK+0Wb5b/yW4AtTChqROpJ7cqeMZmq9EnecJOXXE56
	 UEamQsXtFEAQktqgDYMxV6ATYdQ3lQ0HgideM8Bm+BP4CLtUpwGSOMJ/CskLC/+7rLeDH
	 9P+t0MLmcQmGyxVQRsXkC4Vkzt8dPBFuAuW7BH+ioiml9LVX18jRBHZDkSb36nXfb1f1N
	 hCru+4H8WnavDWH7GFS0Rz2Kb+38l1YNzhrWYhR/wVCUgxdMV/YUY4KFVNwWAZRw8lzcx
	 gAAMlG87XLdLP/lkDQa94c6K337iJeTX6WwA8diQ7Vk/T/A2gGgGRS0hOEZoPgYXBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EtKNqRSmDq41vPCPNeNp48GxmS0KT8Nfd/V0hcJ98uU=;
	b=G7tL4hjtjVKWf5PXhxRf9pdIXgdn4Mxx2Bx2VwYIv+STGNpoaW3f/6NN/WRNy2n4LYf7
	 Cnkk1oZ9JZpI1QztTh4/xvpFYNZHq6tECf2/B5saCgwSECvG9zVnUX89srLdBwJosRAEk
	 k8O45547YGhJL5/jVahWfvqGcc+4Df7PPBTQrjRmW40E1ZjAgXBGHuOX9ev56GwEuZsyc
	 dm/oF1ywX3ojrd9Gt0Kq3JjsidCbT49yV7D9PIuvHBEVshJJIYFT7rnHTWm/zVlC/PaCP
	 mfxQtUYIIJ+yR3vmQ1+q9xK8uBUB0f1383Ek/shNyS68lYWKSMYd7pqKLI/q2LsG9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgDE4wYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D72606A31D
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MgDE4wYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A705A1F000DA;
	Thu, 17 Dec 2026 21:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542536;
	bh=EtKNqRSmDq41vPCPNeNp48GxmS0KT8Nfd/V0hcJ98uU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MgDE4wYP70Sm+rFB3XxB9CDuh1A6wrC8B6If6Wqb5RNU9Oe05yyIoSS842yVA5pEq
	 cTXUoAHRlTs8cxoEe+27QJz6/GPq/5eWwlI8i37k2vMDV1fiudV5c+dXm7yb7Htho8
	 7gvmfGkLu8dlcudXYriuryhH82Hs6Zay1AchDm/48JyAjTEtEcMIKAt8haQDhEA3Ht
	 cfbi6+bxAZmtGxqBoecRuXNjuHt+q5NAsqMItAwc/FwxxNa5Bhu6kh9zFl2k7OfqH3
	 FK0fiKvCT1H+Q0J4Zywo4ZL7nCc8pX9/SoreXbKDr1KhAHbRlZs+KqogcRCmE8xUBT
	 BTq5fYUjPHYEg==
Message-ID: <sashiko-outbox-276235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 5/9] sched: Extend task command name with
 TASK_COMM_EXT_LEN
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIEFsbWVpZGE=?= <andrealmeid@igalia.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Juri Lelli" <juri.lelli@redhat.com>, "Vincent
 Guittot" <vincent.guittot@linaro.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Christian
 Brauner" <brauner@kernel.org>, "Kees Cook" <kees@kernel.org>, "Shuah Khan" <shuah@kernel.org>, willy@infradead.org, mathieu.desnoyers@efficios.com, "David
 Laight" <david.laight.linux@gmail.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, akpm@linux-foundation.org, "Yafang
 Shao" <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, arnaldo.melo@gmail.com, "Petr
 Mladek" <pmladek@suse.com>
Cc: kernel-dev@igalia.com, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216-tonyk-long_name-v10-5-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
 <20261216-tonyk-long_name-v10-5-84c6c6e7172c@igalia.com>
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
Date: Thu, 17 Dec 2026 21:22:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sched: existing userspace APIs expose uncapped 64-byte
  task->comm
- [Medium] selftests/bpf: kernel_btf_array_out_of_bounds still fails
  after patch 9
- [Medium] sched: snd_task_name() and proc_sched_show_task() expose
  >15-byte comm
- [Low] lib/string_kunit: string_test_copy_task_comm() still uses
  TASK_COMM_LEN
--

commit cae870f30ca43ac45a214121fb0b029264535ba0
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

sched: Extend task command name with TASK_COMM_EXT_LEN

This commit defines TASK_COMM_EXT_LEN (64), expands struct
task_struct::comm and copy_task_comm() to use it, caps proc_task_name()
and prctl PR_SET_NAME/PR_GET_NAME to TASK_COMM_LEN, and updates
TASK_MAX_LEN in string_kunit.

> diff --git a/include/linux/sched.h b/include/linux/sched.h
> index ecdcf501b28a1..02cc6f0691e09 100644
> --- a/include/linux/sched.h
> +++ b/include/linux/sched.h

[ ... ]

> @@ -1194,7 +1195,7 @@ struct task_struct {
>  	 * - set it with set_task_comm() to ensure it is always
>  	 *   NUL-terminated and zero-padded
>  	 */
> -	char				comm[TASK_COMM_LEN];
> +	char				comm[TASK_COMM_EXT_LEN];
> =20
>  	struct nameidata		*nameidata;

[Severity: Medium]
Does expanding task_struct::comm still leave several existing userspace
interfaces uncapped, contrary to the commit message?

Because __set_task_comm() uses sizeof(tsk->comm) - 1, any execve() of a
binary with a 16-character or longer basename now populates up to 63 bytes
into task->comm.  While /proc/PID/{comm,stat,status} and PR_GET_NAME are
capped to TASK_COMM_LEN, several existing interfaces still emit the full
uncapped name:

- /proc/PID/sched in proc_sched_show_task() (%s) and
  /sys/kernel/debug/sched/debug in print_task() (%15s, minimum width only)
- ftrace histogram common_comm in hist_field_comm() / add_to_key(), which
  diverges from filter_pred_comm() and saved_cmdlines
- dynamic-string sched tracepoints in include/trace/events/sched.h
  (sched_migrate_task, sched_process_free, sched_wait_task,
  sched_process_wait, sched_process_fork), which diverge from
  sched_process_exit, sched_switch, and sched_wakeup
- kprobe/uprobe $comm fetch arguments, the cn_print_exe_file() coredump
  fallback, and DRM debugfs (drm_debugfs_proc_info_show())

Should these interfaces also be capped to TASK_COMM_LEN - 1, or should the
commit message note which existing interfaces now emit extended names?

[Severity: Medium]
Does widening comm to 64 bytes break the BPF verifier selftest
kernel_btf_array_out_of_bounds in verifier_btf_array_access.c?

At this commit, the test's r2 &=3D 31 stays within the 64-byte comm array a=
nd
unexpectedly passes verification.  In the later commit "selftests: bpf:
Adapt test for new command name length", changing this to r2 &=3D 63; r2 +=
=3D 64
still fails the test: min_off lands at offsetof(struct task_struct, comm) +
64, which is struct nameidata *nameidata.

In btf_struct_walk(), comm is skipped and the 1-byte load on the pointer
member nameidata is rejected with a pointer-member error before
btf_struct_access() reaches check_variable_offset, so the expected verifier
message never matches.  Using r2 &=3D 127 instead keeps min_off inside comm
while letting max_off exceed the 64-byte array.

[Severity: Medium]
Can snd_task_name() in sound/core/oss/pcm_oss.c now copy 16 characters
instead of 15 and break ALSA OSS per-process setup matching?

sound/core/oss/pcm_oss.c:snd_task_name() {
    ...
	for (idx =3D 0; idx < TASK_COMM_LEN && idx + 1 < size; idx++)
		name[idx] =3D task->comm[idx];
	name[idx] =3D '\0';
    ...
}

Previously task->comm[15] was always NUL, but with a 64-byte comm an
execve() of a 16-character or longer binary leaves task->comm[15] non-NUL.
snd_pcm_oss_open() passes a 32-byte buffer, so snd_task_name() copies 16
characters and strcmp() in snd_pcm_oss_look_for_setup() no longer matches
existing 15-character setup entries.  Bounding the loop to TASK_COMM_LEN - 1
(or using strscpy() with min_t(size_t, size, TASK_COMM_LEN)) would preserve
the 15-character cap.

Separately, proc_sched_show_task() and print_task() in kernel/sched/debug.c
also print p->comm without a maximum precision cap, exposing up to 63 bytes
via /proc/PID/sched and /sys/kernel/debug/sched/debug.

[ ... ]

> diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
> index caa407b360736..5aa224a47e4fc 100644
> --- a/lib/tests/string_kunit.c
> +++ b/lib/tests/string_kunit.c
> @@ -883,7 +883,7 @@ static void string_bench_strrchr(struct kunit *test)
> =20
>  #define TASK_NAME "task_name"
>  #define TASK_NAME_LEN 9
> -#define TASK_MAX_LEN TASK_COMM_LEN
> +#define TASK_MAX_LEN TASK_COMM_EXT_LEN
>  #define SMALLER_LEN (TASK_NAME_LEN - 3)
>  #define BIGGER_LEN (TASK_MAX_LEN + 3)

[Severity: Low]
Should string_test_copy_task_comm() also pass sizeof(copy) or TASK_MAX_LEN
instead of TASK_COMM_LEN?

After updating TASK_MAX_LEN to TASK_COMM_EXT_LEN, copy grows to 64 bytes
and is poisoned with 0xFF, but copy_task_comm(copy, tsk, TASK_COMM_LEN)
still caps the copy at 16 bytes.  Bytes 16..63 remain 0xFF and that
sub-test never exercises the extended length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tonyk-long=
_name-v10-0-84c6c6e7172c@igalia.com?part=3D5
