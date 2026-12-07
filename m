Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796607632;
	b=S5mQouJGDO34+nhfegchYPpuXniynSFveGRxSDNPKwFaa3ZzI18kOirLmfX3+J8ZaR4l
	 jFDzv4NXXALfB6afPu0ZHIsUDvkWQPX5Io14634LefQU4g4hI9ZC3KFgbVYADHV2o8b/7
	 7cmddWcbL42DHN8AZp4P1H5AmlNIguo3nF7OUVPzeEtehtemSP7zf/9Nqa8Kh9DZHwaC4
	 4M98kzIUfuU72b4aREKQi5WIb+4FxGapOP55Gh0BJ3CwBVg0Aacb1QeBGocRQ7sE35EUG
	 yq7HrnlfolBwG0Zu2jwVAsJ/nfqaDe2lif0Z2FCBdopjlENCu9n6jgRzWas/b05fEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796607632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3xaMZGABRL0gnMJ0ndEZlp6OMHhdWi/SvKSegPlwl+0=;
	b=zBb1rrEJ8Wpr3OY/r87LU8lCIZYTlShn/Pk61nOWhw183Lyh6bHDvOc5m4UM+Ve0cQeL
	 cQI3VZLWjprH4Cur/Kaz/AsTSkhg5Bjgz9HOZN2v3B+FqUDUp5vgl7/ZvbbHsdRRt4PkI
	 YJg8V2ozdo76YZSdjc+PPCUQKwqKUG2EfOW7CPrgbDS9WIMuYjjaP4WaowAplVrdvw8cQ
	 PejgJWvRrwuGeKYfMyyUW7/WM+ZVqGkLjhfz7SzUq+lRkhEVinQ3jBNYmmABhFWEnOW6v
	 gtsxTioxqTai7hByStmd0EahRs2aOekuAtinByJXtgd3/dbDnwoe0rMcfS/DcmEfVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeZM9N5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57799606A322
	for <linux-trace-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeZM9N5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46E6F1F00936;
	Mon,  7 Dec 2026 01:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796607632;
	bh=3xaMZGABRL0gnMJ0ndEZlp6OMHhdWi/SvKSegPlwl+0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WeZM9N5oCrL6HmMiKIvTV1l+ibKE1EJ3E0AfbXCSa/vbXiNCGWQ4JTPRf067K51sI
	 zNcNqPqdqBD4Gy+PxPzneLQC/A9ZKsq88xDfsGvXBE1mpfP9gGldk+gPFBFNEeeeQI
	 2vEbn34vOd2J+hV2pUpaTNJDDAAkjy18+hv9Jca9e+coEtCgnFq3cBnmnONchJtZhX
	 TAFI9KxjvMJhQizYcmEuICAO0YGqlZFrf6Idw/6anu8GxAL0hDSh91CFXclcephBK7
	 ISfEb2sWnVAiMgfOMZaQWB/vPaYqKjmPBDw/aRf0YWh8cnv3kjkl1yqe/hFC6wkh4A
	 JAy2GYBNPViTg==
Message-ID: <sashiko-outbox-253095@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/7] sched: Extend task command name with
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
In-Reply-To: <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
 <20261205-tonyk-long_name-v9-5-98244983d8b3@igalia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:40:30 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/i915: uncapped allowed_task->comm in
  intel_display_driver_check_access()
- [High] stm: missing current->comm argument in stm_char_write()
  strscpy_pad()
- [Medium] selftests/bpf: negative verifier tests fail with 64-byte
  task_struct::comm
- [Medium] sched: existing userspace APIs expose uncapped 64-byte
  task_struct::comm
- [Low] lib/string_kunit: string_copy_task_comm() keeps TASK_MAX_LEN at
  16
--

commit 7bce6f501da736f6bd984badad834c1cf8bbaa59
Author: Andr=C3=A9 Almeida <andrealmeid@igalia.com>

sched: Extend task command name with TASK_COMM_EXT_LEN

This commit defines TASK_COMM_EXT_LEN as 64, expands struct
task_struct::comm and copy_task_comm() to use it, and caps
proc_task_name() and prctl(PR_SET_NAME/PR_GET_NAME) to TASK_COMM_LEN.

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

[Severity: High]
Does widening comm to TASK_COMM_EXT_LEN trigger -Wformat-truncation in
intel_display_driver_check_access()?

Commit "treewide: Prepare for expanding comm length" capped current->comm
with "%.*s[%d]" for current_task, but left allowed_task uncapped:

drivers/gpu/drm/i915/display/intel_display_driver.c:intel_display_driver_ch=
eck_access() {
    ...
	char allowed_task[TASK_COMM_LEN + 16] =3D "none";
    ...
	if (display->access.allowed_task)
		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
			 display->access.allowed_task->comm,
			 task_pid_vnr(display->access.allowed_task));
    ...
}

Both drivers/gpu/drm/i915/Makefile and drivers/gpu/drm/xe/Makefile enable
-Wformat-truncation unconditionally, so this breaks i915 and xe builds
under CONFIG_WERROR, CONFIG_DRM_I915_WERROR, or CONFIG_DRM_XE_WERROR, and
truncates the PID suffix at runtime for tasks with long names.

[Severity: High]
Will CONFIG_STM fail to compile in stm_char_write()?

Commit "treewide: Prepare for expanding comm length" dropped current->comm
from strscpy_pad():

drivers/hwtracing/stm/core.c:stm_char_write() {
    ...
	if (!stmf->output.nr_chans) {
		char comm[sizeof(current->comm)];
		char *ids[] =3D { comm, "default", NULL };

		strscpy_pad(comm, TASK_COMM_LEN);
    ...
}

Two-argument strscpy_pad() treats TASK_COMM_LEN as the source pointer,
breaking CONFIG_STM builds.  With this patch, the stack buffer comm also
grows from 16 to 64 bytes; sizing it to TASK_COMM_LEN and passing
current->comm to strscpy_pad() would fix both.

[Severity: Medium]
Do the BPF verifier negative selftests for task->comm need to be updated
for the 64-byte array size?

Because task_struct::comm is now 64 bytes in vmlinux BTF, the verifier
accepts accesses that task_access_comm1 and task_access_comm2 in
tools/testing/selftests/bpf/progs/task_kfunc_failure.c (17-byte reads) and
kernel_btf_array_out_of_bounds in
tools/testing/selftests/bpf/progs/verifier_btf_array_access.c (variable
offset masked with 31) expect to fail as out-of-bounds, causing those
tests to fail.

[Severity: Medium]
Are several existing userspace interfaces still exposing the uncapped
64-byte comm despite the commit message saying existing APIs are capped to
TASK_COMM_LEN?

begin_new_exec() calls __set_task_comm() using sizeof(tsk->comm) - 1, so
execve() of a binary with a long filename immediately populates up to 63
bytes in task_struct::comm.  Beyond proc_task_name() and prctl(), existing
interfaces that still read or format the full comm include:

- audit logging (audit_log_task_info(), audit_log_multicast(),
  __audit_log_nfcfg(), audit_log_task(), audit_log_lsm_data(),
  dump_common_audit_data(), and ipe_audit_match()), while sibling paths
  like drivers/tty/tty_audit.c stay capped at TASK_COMM_LEN
- coredump %e expansion in fs/coredump.c:format_corename()
- taskstats ac_comm in kernel/tsacct.c:bacct_add_tsk() (up to TS_COMM_LEN)
- ALSA OSS process-name matching in sound/core/oss/pcm_oss.c:snd_task_name()
  (now matching up to 31 characters instead of 15)
- kernel/bpf/helpers.c:bpf_get_current_comm() when given a buffer larger
  than TASK_COMM_LEN
- /proc/PID/sched in kernel/sched/debug.c:proc_sched_show_task()

This breaks existing userspace consumers such as ALSA OSS configs written
for 15-character names and creates inconsistent record lengths across
audit paths.

> @@ -2050,7 +2051,7 @@ extern void __set_task_comm(struct task_struct *tsk=
, const char *from, bool exec
>  static __always_inline void copy_task_comm(char *dst, struct task_struct=
 *tsk, size_t len)
>  {
>  	const char *_src =3D tsk->comm;
> -	size_t _len =3D min(len, TASK_COMM_LEN);
> +	size_t _len =3D min(len, TASK_COMM_EXT_LEN);
> =20
>  	if (!_len)
>  		return;

[Severity: Low]
Should string_copy_task_comm() in lib/tests/string_kunit.c be updated to
use TASK_COMM_EXT_LEN for TASK_MAX_LEN?

Commit "lib/string_kunit: Add test for copy_task_comm()" defines
TASK_MAX_LEN as TASK_COMM_LEN (16) and BIGGER_LEN as TASK_MAX_LEN + 3
(19).  With copy_task_comm() now clamping at TASK_COMM_EXT_LEN (64), the
bigger destination buffer subtest passes 19 < 64 and no longer exercises
the clamping branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-tonyk-long=
_name-v9-0-98244983d8b3@igalia.com?part=3D5
