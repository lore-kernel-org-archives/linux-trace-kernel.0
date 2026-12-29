Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564405;
	b=XBDFs+ioUkY1XM10kDSjqSDztEk6VL53D2uJAeYmZTRt71Um368IIjnZMD1M92ayLZAi
	 UH7UxUtdl57vbodQv+ESK8vhTRJ4n9mgiMeAzlBgkp6KdXuB7a04d87I+Kwqd57/1z3sZ
	 0lBsfmiIBIIebtcs/csJH/Foo4PE4w2brxl+FP5HMtxegOkiWw7mBTgLA61TPClt+ye6/
	 u6qVRmnYSXG9O9ZE1GbthDjiCyVUta/bKu87VtLr/znL7QDtTfLURYfkW0U6++NrZrxeb
	 xBEaAmoImjV8iFvSJzYKLi5Wt7sGrig9OXonosAXUNL+pPr6gfJpsANHmDgcJljmbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V8O2iLte2E0nYjdEbxjG1qlyqmBn6ptOa+BwJrhSngc=;
	b=lGsM/peGZxO2/X4syi8mGcVAEAakZqntY4EEVuNaqAriWGqMjNv0N7WRlMVNn7xHfigs
	 Gdx3mu1hXhJZLIV5rB1EDtu1rKyyIXnOK5swaP/R2gaxrXxR2xikJjUGqcVry6963hH7Z
	 faQvboQ6a0rd6/mqlsOlgt8MZ+YTJg4sUivbqW+DnTUOHcvsQqeoHgTrf5hj4g0NlpRMT
	 mza9o3ur/6EeTkTt79yKXGqNLmWN2tra57t8xRsTKcXP/z9/5l3PA0u+6oTJdhjmMU8vN
	 6Dh+8gQrRju5xN9tAcqOuhekmS7XNhklh517T5GlzYGIHZcM6fQa+czZLfz76OvVuDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZOCcCKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D88606A31F;
	Tue, 29 Dec 2026 17:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZOCcCKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210C41F000D9;
	Tue, 29 Dec 2026 17:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564405;
	bh=V8O2iLte2E0nYjdEbxjG1qlyqmBn6ptOa+BwJrhSngc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eZOCcCKDGnvN+KZOKHu+16C6U6o3Kkia05ZA8DurG9u8A8QnJnfcNFJSCGZkCCxtZ
	 T1/WWJ+kY44FCglECotBNyW8P8BTA9815g1SFn7ZdqrdtV2OiCOtkxCZ18oJntS/8x
	 CwHYLPrL/lpfYmShUIihJjBO+echR7BmVcyfj9qiRFWq8+HzEpfmNhuY+CbddE9m6s
	 RbpNWoch8cXuKlqU4skOGAPfEr2iZGj05JiC4VWtHCggdbw4gcyvpxKfIn8B3uDlm4
	 8UuyY5BKZGj1zkSuTT9wN9XiHTXDPseBCBMHgxtIvdSLmUCaqkq899S9d7oNh3fcFb
	 /GDeful+1MTRg==
Message-ID: <sashiko-outbox-291904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 25/26] selftests/ftrace: Add fprobe module unload filter
 leak and syntax tests
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>, linux-trace-kernel@vger.kernel.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229155540.78182-26-mhiramat@kernel.org>
References: <20261229155540.78182-1-mhiramat@kernel.org>
 <20261229155540.78182-26-mhiramat@kernel.org>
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
Date: Tue, 29 Dec 2026 17:13:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/ftrace: mixed module unload test misses leaked
  filter hash IPs
--

commit 4bb1604d441325498cf54011251697144e025703
Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

selftests/ftrace: Add fprobe module unload filter leak and syntax tests

This commit adds fprobe selftests covering module unload with mixed
entry/return and wildcard probes, deleting return fprobes with the
SYM%return syntax, and rejecting a bare %return address.

> diff --git a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fp=
robe_module.tc b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_=
fprobe_module.tc
> index 89660a9adf445..d1f202b759857 100644
> --- a/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_mo=
dule.tc
> +++ b/tools/testing/selftests/ftrace/test.d/dynevent/add_remove_fprobe_mo=
dule.tc
> @@ -89,8 +89,49 @@ echo "-:fprobes/test2" >> dynamic_events
>  funcs=3D`count_enabled_functions`
>  test $funcs -eq 0
> =20
> +:;: "Add mixed entry/return events on kernel and test module" ;:
> +modprobe trace-events-sample
> +echo "f:k_ent vfs_read" >> dynamic_events
> +echo "f:k_ret vfs_write%return" >> dynamic_events
> +echo "f:m_ent foo_bar_reg" >> dynamic_events
> +echo "f:m_ret foo_bar_unreg%return" >> dynamic_events
> +echo 1 > events/fprobes/k_ent/enable
> +echo 1 > events/fprobes/k_ret/enable
> +echo 1 > events/fprobes/m_ent/enable
> +echo 1 > events/fprobes/m_ret/enable
> +funcs=3D`count_enabled_functions`
> +test $funcs -eq 4
> +
> +:;: "Unload module and verify both ftrace and fgraph filters drop module=
 IPs" ;:
> +rmmod trace-events-sample
> +funcs=3D`count_enabled_functions`
> +test $funcs -eq 2
> +
>  echo 0 > events/fprobes/enable
>  echo > dynamic_events
> +funcs=3D`count_enabled_functions`
> +test $funcs -eq 0

[Severity: Medium]
Can this test detect leaked module IPs left in fprobe_ftrace_ops or
fprobe_graph_ops.ops filter hashes after module unload?

During rmmod, ftrace_release_mod() runs right after the module going
notifier and drops the module records from ftrace_pages_start.  Since
enabled_functions only walks ftrace_pages_start, count_enabled_functions
returns 2 even if fprobe_module_callback() leaked IPs in the filter hashes.

Disabling events/fprobes/enable then drops both probe counts to zero and
unregisters both ops, silently discarding any leaked filter hashes so the
final check also passes on an unfixed kernel.

Reloading trace-events-sample while k_ent and k_ret remain enabled and
re-checking enabled_functions would let ftrace_module_enable() surface
stale module IPs still in the live filter hashes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229155540.7818=
2-1-mhiramat@kernel.org?part=3D25
