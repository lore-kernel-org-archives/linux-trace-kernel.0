Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516180;
	b=kBpcmx3s0N4fzl+DE2o14DLpKvUrnj/ivTrIPkve9wV0RCaJUvz6tHparudjpC27+Rhi
	 3jgISfg4ybIcKyAvwwVBfeAN8jVzPMGbUphtf9xD5pNRWzU+W4wleEo4jGxTfoLmw9ned
	 Z5Dmu0PxQjgmzWYKEADJKx+WHSAiBpji9HJSDM+Zpw3XHJnIBzeFLdS0klmuSI1odLwED
	 tsRapYrJnXkUlx4jPOvs9YSdNyDUF3hV9L+DCXlDynXhKVrFZewLO9eTLM9cpr767sPOW
	 BZdzNfwN/ML/nvjDBnBjm9xrgFBzDZ+Exar1+DfcJWulXvSnSVKAnAcuXBq58ZKi7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ITij77yE89Y4DSu1W0C4CKkVnmWyLR7b1vsQPdf3ohM=;
	b=uLu7vTipDenp90LcheD1Ed2bagNKtnm8r0Ehhb0covRjulOSuvFzcaRYN819LYfRe1V/
	 Bhe39sd4vUsvkfGodGad6cNnFiSsh+YA+A5yOCYZU/wF19zOM8Zia02MKIKIgvqTvlLl/
	 O2BcY/Zi7CUF+psk9/pJXtozbohQEJVgT3AAKpZRBE8tSorqcFEdMVndP1dSgh/2G9TX5
	 MaP67cUYoC2GlG3CtoM1u47jWcL+2+hkKXQYS3Oar/8sdUZSmbQ1t+MO0Qbp+eDNsCvYk
	 iD0Q6drqhLbT8ENrThxEK9Voss4tl51ltG/1MfbCyk7hGzcBlbeuVG1Ew5AdRb52OvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iTjM1a/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C650D606A31F;
	Tue, 29 Dec 2026 03:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTjM1a/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 382121F000D9;
	Tue, 29 Dec 2026 03:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798516180;
	bh=ITij77yE89Y4DSu1W0C4CKkVnmWyLR7b1vsQPdf3ohM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTjM1a/v+WF8IAkwTr/JSkztU66wgm2+ufYJogeqSsqyeixF7xIOAckppAKw28Q7H
	 26H+JGL7q1m2uBOeB1wvUbfJ89UbfdRCDPAD549TGxMREn2YfrPLVomtbIqIzMAlA5
	 H2Hb1UR7S7olhuIJMl4XRjyhVhO3ciUGdTwHesZkHCbtHuvJzXwOpZRVJs75N7DyRB
	 /zFfVzQpiXljW+nydXlFypNn0wklEAY3CN6Wk2yrTII7S7+TfWiXzIPfuPd2s9K9wZ
	 ltzvg2EJLY+W3Pkpu+OtEbF/TzbGrIfWFz9M/8OanLoLJiDXXGMQ5SAdB928WKvCif
	 WzwABNcI0aB9Q==
Message-ID: <sashiko-outbox-291134@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 1/2] bpf: Include tracing helper permissions in
 bpf_prog_hook_key()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pavee Zheng" <pavee.zheng@gmail.com>
Cc: bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-1-c4e6a5139a95@gmail.com>
References: <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com>
 <20261229-patch-fix-kern2-bpf-dpath-tailcall-v1-1-c4e6a5139a95@gmail.com>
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
Date: Tue, 29 Dec 2026 03:49:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: unlocked read of prog->aux->dst_prog in tracing permission
  helpers
--

commit 961ec1c64fc73a60c352aca361129ae7329b7a35
Author: Pavee Zheng <pavee.zheng@gmail.com>

bpf: Include tracing helper permissions in bpf_prog_hook_key()

This commit exports bpf_d_path_allowed() and bpf_sk_storage_tracing_allowed=
(),
guards them on saved_dst_ctx_type, and encodes both permissions into
bpf_prog_hook_key() for kernel-targeted non-iterator tracing programs.

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index f2273a2120c65..babd713ce134c 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -983,10 +983,10 @@ BTF_SET_START(btf_allowlist_d_path_fentry)
>  BTF_ID(func, filp_close_sync)
>  BTF_SET_END(btf_allowlist_d_path_fentry)
> =20
> -static bool bpf_d_path_allowed(const struct bpf_prog *prog)
> +bool bpf_d_path_allowed(const struct bpf_prog *prog)
>  {
>  	/* attach_btf_id is a function of the target program */
> -	if (prog->aux->dst_prog)
> +	if (prog->aux->dst_prog || prog->aux->saved_dst_ctx_type)
>  		return false;

[Severity: Low]
Can this plain read of prog->aux->dst_prog race with
bpf_tracing_prog_attach() when bpf_d_path_allowed() is called post-load from
bpf_prog_hook_key()?  The same applies to bpf_sk_storage_tracing_allowed().

struct bpf_prog_aux documents dst_mutex as protecting dst_prog once the
program becomes visible, but bpf_prog_hook_key() calls both helpers without
holding dst_mutex:

CPU0                                  CPU1
BPF_MAP_UPDATE_ELEM                   BPF_LINK_CREATE
  prog_fd_array_get_ptr()               bpf_tracing_prog_attach()
    bpf_prog_map_compatible()             mutex_lock(&prog->aux->dst_mutex)
      bpf_prog_hook_key()
        bpf_d_path_allowed()
          prog->aux->dst_prog             prog->aux->dst_prog =3D NULL
          <-- data race                   mutex_unlock(&prog->aux->dst_mute=
x)

Because bpf_prog_hook_key() returns early when saved_dst_ctx_type is non-ze=
ro,
dst_prog is already NULL on this path, so the value does not change.  Still,
the unlocked read violates the dst_mutex contract and is a
plain-read/plain-write data race under CONFIG_KCSAN_STRICT or
CONFIG_KCSAN_REPORT_VALUE_CHANGE_ONLY=3Dn.

Since bpf_prog_alloc_attr() always sets the immutable saved_dst_ctx_type to=
 a
non-zero value whenever dst_prog is non-NULL, checking only
prog->aux->saved_dst_ctx_type in both helpers would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-patch-fix-=
kern2-bpf-dpath-tailcall-v1-0-c4e6a5139a95@gmail.com?part=3D1
