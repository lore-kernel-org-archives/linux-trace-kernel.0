Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404865;
	b=d/igjqNes7omigF0nrKHt0mabe5rg31PpHTEbzfNaQPGKsa9LOLodt1L1mUFZ5EsRyF/
	 irjfJoE16XHL+SX9yRuzoK+l1DwR4IuSi7qTpE4yb7UMGY5VJS2Vgl5qoyiNCDY4me7FK
	 Gf7Rt9+idof+O4bBhpgIUU4z5h4YeDtGKtpLDRg+u8jr0f+RtUcOB61xsr3sSPIYHVj9a
	 NdicFMiLqhSNdaGfTqECK8GJn8eW17nBrM2CxyY71OBJWGn1w8CAvNQr46S15ZSrMvQOZ
	 k4OhtO816o7MAnmBPLETfjoPgz/knZiiM6QwwPNFZxZSST38Fu6bo4KGIY7d9gpwllw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rsj2foh1lK6wfLyXG/+KVrXv5Jg09cu3iC8RS4R1LIU=;
	b=uWzpazgiwB6CYtTrIpUTwqyBsjrirTP3dqxxKJ/cESAhJw40Y+xDN5tms03tRX520XR6
	 PWW5zzA6jcNMJ2VagONZ4n5WPc9odk49WzMLKubW/+PcNq/TfTrkBNoT5Ps7B0aDbF4gO
	 Ov+GGTxxlxVgjEQdiEGLB9u5wqUpqYtAD0IctCr9eRloqPcV6beTINMbDOep96xty+ryy
	 GwwkoOCa31GZ6iiz1Ungp/o276/y39k2Txa+8gOCSyM0GpW5bA0XmH8GDi3jbcY4cp2jO
	 1NckFTaWUnIV95B+lQQC6Iqj51HeBPzKzsO+bMei/Dq0bE2yb0FWMtaoXnq+csvTUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nprfl2DG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1D7606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nprfl2DG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD021F01562;
	Wed, 16 Dec 2026 07:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797404865;
	bh=Rsj2foh1lK6wfLyXG/+KVrXv5Jg09cu3iC8RS4R1LIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nprfl2DGSfx8mDaIELD4MFRs5BxgSzjVtXZ9IzeSkB6wW73JTry4cy+pbsk0IcdfK
	 z9GPfIvasqlb/181cM7XuFz8Q6DnbqMd98/g6Zprid/4dcxBRLzStsadg6cKyC2O9a
	 ekrxgXCb3c6bJoOeLGTs+E3VqgeelGwY0ulkYGCDhNEhOUbbknO7IzZyHYYiY5UqNn
	 diAQHRa3FFG7KDoTTby0KpLIkuIG0k7AH0eIBMCuvasbmCfcl5cU2xayavjhe7CE5K
	 G1PvyD5lc5EnlahXU8sEsrNJh43I44gtNya/E7LHjbHWJAkb8S3q5024m7pygsN1z4
	 COABa84HQdNUA==
Message-ID: <sashiko-outbox-272353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] tools/build: Fix ldflags check for libcheck
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gabriele Monaco" <gmonaco@redhat.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216065809.74085-5-gmonaco@redhat.com>
References: <20261216065809.74085-4-gmonaco@redhat.com>
 <20261216065809.74085-5-gmonaco@redhat.com>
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
Date: Wed, 16 Dec 2026 07:07:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/build: feature-all fast path falsely enables
  feature-libcheck
--

commit c2b96dff35d7722225b40a1cf1bd22616c6b7f92
Author: Gabriele Monaco <gmonaco@redhat.com>

tools/build: Fix ldflags check for libcheck

This commit drops the hardcoded -lcheck from FEATURE_CHECK_LDFLAGS-libcheck
and instead queries pkg-config directly in the test-libcheck.bin rule.

> diff --git a/tools/build/Makefile.feature b/tools/build/Makefile.feature
> index c010049d97207..0aa394f8683d8 100644
> --- a/tools/build/Makefile.feature
> +++ b/tools/build/Makefile.feature
> @@ -182,8 +182,6 @@ ifneq ($(PKG_CONFIG),)
>    $(foreach package,$(FEATURE_PKG_CONFIG),$(call feature_pkg_config,$(pa=
ckage)))
>  endif
>
> -FEATURE_CHECK_LDFLAGS-libcheck =3D -lcheck
> -
>  # Set FEATURE_CHECK_(C|LD)FLAGS-all for all FEATURE_TESTS features.
>  # If in the future we need per-feature checks/flags for features not
>  # mentioned in this list we need to refactor this ;-).

[Severity: Low]
Can removing FEATURE_CHECK_LDFLAGS-libcheck cause the feature-all fast path
to falsely enable feature-libcheck when libcheck is not installed?

When FEATURE_TESTS is set to all (as in make -C tools/perf feature-dump),
libcheck is included from FEATURE_TESTS_EXTRA.  Previously, -lcheck in
FEATURE_CHECK_LDFLAGS-all made test-all.bin fail when libcheck was absent,
falling back to individual feature checks.

Because test-all.c does not include test-libcheck.c, test-all.bin can now
succeed without libcheck.  The ifeq ($(feature-all), 1) branch then sets
feature-libcheck to 1 without re-checking libcheck, recording
feature-libcheck=3D1 in FEATURE-DUMP.

Adding $(call feature_check,libcheck) under ifeq ($(feature-all), 1) would
fix this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216065809.7408=
5-4-gmonaco@redhat.com?part=3D1
