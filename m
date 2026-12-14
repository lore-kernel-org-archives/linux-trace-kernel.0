Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267531;
	b=Kz98dvUxSs2tgEuc9XStRauDWo10qsW2q7iwl7cyBjoW1nAsutQO7/zpRU4Zt6sQLumY
	 Ikz4Ea/7jr8kewXkvjjkd55ht1zDUaTLPXFj4ZSk0jJXwA7VWHQdYmi0sj3gUjW/WeXyK
	 j/vDeQvHgXU3k7jmRpfhASov4seoyNzc09FmOPQjFqonuiNu8MvQtgU+mgPz6o0dL3Wpx
	 rI1noz4V1EAqPpmHSh/dxQq8VXeOTRiU/op0vgnJ1yrSjjBF2EiHnR5qq4Qcfo2gYRWLF
	 yagqZCKuCif3fZdDMBDoJ+KmNjam9GUBe3oyXYN6VxkyiMjRd8Hw0wR6R8bA4YRx57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lsYdyHyHWDHjVM/EQWLk++hAYUh5QWaprmjmyrnvpSU=;
	b=UNUAW+4U4INxhTuCgxpO1ojeFjPgaGGBG4FkvHegP5D4MDCN5gUppkSZfwB7J/kvKKz2
	 6g07KE8NxKUkhvSQk9CjCowrJLvPtDA/BOrRVY5PberdY69Kb52NY21H7RFzfgTf1WzWz
	 EpkB8nh1QvH5byzLXJ10qwUy3egYaXKNAIwrYh424tj+yQq+zxevaTpYllZ3j+se9r82i
	 4wNXUW+RauJXmtiCoP1rRh5hxJRbkZ0P+2BwsJAt81Xtwzu7Vlgtfy/GDFOHPuAp2dlmw
	 cVd9g2KazZAzgc8sj82trdPb5FdCa+1JrnK+BZET4XVxKuyVPUWpSuoN+oG3O1wTVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/P+sQ/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844D2606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/P+sQ/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA8F1F00936;
	Mon, 14 Dec 2026 16:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267531;
	bh=lsYdyHyHWDHjVM/EQWLk++hAYUh5QWaprmjmyrnvpSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h/P+sQ/+PCv18F+qVuTQ0yoJtXIBiAYizJ9nLomQHZ0Nlulv5TAMZdOiz18j2+xIc
	 RgiXycV1L3Y2WQBX6vzhD9BbEtZgKVkq0OYHR8hEtJu7DDj4tL82bBDb+H0hB216JS
	 haOjzUG1V5oofLIZXtVRlsDJRjJuNcBQCE0Q/MTrdn28d/9B5SzjtUdLYMG1qNF/cv
	 ZkOd3LM0tVsLkLLptZhpOaxdG7BqTmxjSKhtYtSzL/qIQu2rnwDT9hni7T5MnqTLVZ
	 NYwyk1O+P9PHFz/ddlSbGd/R9nCUEiXTO5WjruvfLQPs/Oj6oPaCpsCkf71EyLJSry
	 p1KTs0t9FrXUw==
Message-ID: <sashiko-outbox-269076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 15/15] selftests/ftrace: Walk up parent dirs to find
 test.d/functions
Reply-To: sashiko-reviews@lists.linux.dev
To: wen.yang@linux.dev
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <db45bdd79c28699cf57cd6955bc59c737e533a94.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
 <db45bdd79c28699cf57cd6955bc59c737e533a94.1797263673.git.wen.yang@linux.dev>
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
Date: Mon, 14 Dec 2026 16:58:50 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/ftrace: missing Fixes trailer for commit a0aa283c53a7
- [Low] selftests/ftrace: patch ordered after run_tlob_tests.sh breaks
  bisectability
- [Low] selftests/ftrace: parse_opts() dirname walk-up mishandles /. and
  /.. paths
--

commit 68fb88f90fa0e602994aaa4ba7e6b88ce86cd75f
Author: Wen Yang <wen.yang@linux.dev>

> selftests/ftrace: Walk up parent dirs to find test.d/functions
>
> When a subdirectory is passed (e.g. an RV monitor's test directory),
> ftracetest fell back to its own functions file, losing the RV-specific
> check_requires handling for ':monitor' and ':reactor' requirements.
>
> Walk up from OPT_TEST_DIR until a directory containing test.d/functions
> is found, stopping after five levels so a stray argument cannot reach an
> unrelated functions file further up the tree.  When no such directory is
> found the previous default is kept.
>
> TOP_DIR also feeds LOG_TOP_DIR, so logs now follow the directory the
> tests were found in: an RV run writes to verification/logs rather than
> ftrace/logs.
>
> Signed-off-by: Wen Yang <wen.yang@linux.dev>

[Severity: Low]
This fixes the exact-path test.d/functions check introduced when
ftracetest was generalized for RV.  Should this include:

  Fixes: a0aa283c53a7 ("selftest/ftrace: Generalise ftracetest to use with =
RV")

> diff --git a/tools/testing/selftests/ftrace/ftracetest b/tools/testing/se=
lftests/ftrace/ftracetest
> index 95804610e079d..fba1ea7a3af11 100755
> --- a/tools/testing/selftests/ftrace/ftracetest
> +++ b/tools/testing/selftests/ftrace/ftracetest
> @@ -162,9 +162,22 @@ parse_opts() { # opts
>    if [ -n "$OPT_TEST_CASES" ]; then
>      TEST_CASES=3D$OPT_TEST_CASES
>    fi
> -  if [ -n "$OPT_TEST_DIR" -a -f "$OPT_TEST_DIR"/test.d/functions ]; then
> -    TOP_DIR=3D$OPT_TEST_DIR
> -    TEST_DIR=3D$TOP_DIR/test.d
> +  if [ -n "$OPT_TEST_DIR" ]; then
> +    # A subdirectory of test.d can be given; walk up to the directory
> +    # holding test.d/functions.  The bound keeps a stray directory from
> +    # reaching an unrelated functions file further up the tree.
> +    local dir=3D$OPT_TEST_DIR
> +    local depth=3D0
> +    while [ "$depth" -lt 5 ]; do
> +      if [ -f "$dir/test.d/functions" ]; then
> +        TOP_DIR=3D$dir
> +        TEST_DIR=3D$TOP_DIR/test.d
> +        break
> +      fi

[Severity: Low]
Should this commit be ordered before commit "selftests/verification: Add
tlob selftests" to preserve bisectability?

That earlier commit adds run_tlob_tests.sh, which passes its own
subdirectory (verification/test.d/tlob) to ftracetest --rv.  Without this
walk-up lookup, ftracetest falls back to ftrace/test.d/functions and all
tlob tests skip as unsupported at that commit.

> +      case "$dir" in /|//|.) break;; esac
> +      dir=3D$(dirname "$dir")
> +      depth=3D$((depth + 1))
> +    done

[Severity: Low]
Can dirname step into the wrong directory or exhaust the depth limit when
OPT_TEST_DIR ends in /.. or /.?

parse_opts() sets OPT_TEST_DIR via abspath(), which appends basename and
preserves trailing /. and /.. components.  When ftracetest is invoked with
.. from verification/, OPT_TEST_DIR becomes .../verification/..; dirname
strips /.. and steps back down into .../verification, matching its
test.d/functions instead of walking up from the parent.

Trailing /. and /.. components also waste one or two iterations of the
five-level limit.  Canonicalizing dir with cd "$OPT_TEST_DIR" && pwd
before the loop avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797263673.gi=
t.wen.yang@linux.dev?part=3D15
