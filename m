Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382380;
	b=UaZhDsr4X3LE/ZZgVL4M9r4UUgkZAPFuEQ3qiIKfx+5ihYSFrbmokakI77KjM30s8QB/
	 RwdVu10fKjoKopDso5Hey6JTWRZxwOw5JDeMirpfOcOdTpg53UoUhnPRDc2LEjxhjSoQZ
	 o+yfJt0Yb2pDTdyAUApZwwFK7z3/YDyNsnmgDfxUMPTOTTq24t8HYiZsARhFiwG9M0wyo
	 JPFIcZVDEylhbrrMxUBMRZUZMJNUEyZWO3e52I3KPWlslGJOUBwJGVqCh2zH0NUzuBkLP
	 YkMpd5pa8HhBUhKkA4KcP6qcPeXTIQuEmT4/hSzbeTpUzNDkaHFMjVHZ8WircCnNqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IeiI6pgrCCnEh2OR7DxxbqoW0amm/QCocf4xburHBkY=;
	b=H7lhJjOaJXRWzFZ5rhT+dA/Qfnr+71XXM6cFctrnxEfEMTAC5JWtDv9GerP2A0lwqdVd
	 TIGEhTip7oebUejEDuQds0AKElrn9cQbTzQ8dHQea6fdCdg3Pp8mf+vtuaHRhWJ2xsi2w
	 51hIgelW4af7weVnHwY9aETENoia73ndwMxIIRDkwK++LQWXVKwAFZIN4NhnCs/ZFp4z9
	 UahZlK6ZfQuQGLCy/myHPXOKIGpTqpTu68lqCMj6hWOlIYb9CMWq2oCTlro269C2Xw38j
	 izlv3fTACVxOmAhh0YN1QAey0F2YAbGi2Pa8+iPiTJ+iKKAwKhiDzFMJNixqwjhnJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXy2IpJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9D5606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXy2IpJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9E61F00936;
	Wed, 16 Dec 2026 00:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382379;
	bh=IeiI6pgrCCnEh2OR7DxxbqoW0amm/QCocf4xburHBkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kXy2IpJAGVhB0eKgVYvyWmsdIIE1ODGG2dymX96ZUzhVPXJ8/DmogLm/+1HGeoK0G
	 D1NueVLV7jtW1HH75cxtxue5Ky9wuAqR1NmY3tutpoG0nWlDBeG4K8qP5BUDgxvEbO
	 hTyUNvSILzFw6VkGkeVV8kQjkPG0c/0ODJXOiHMAxoVvT7PDbEq3jpm53gKxq8Gs4J
	 z9RtxKaUiDrJV7G+k0me6QjJMbUd9vOI2IL/ICziaXSD8gtYFooh0ZSoZScF7AlgZB
	 CtYA+lkwwCHx3pa/8hBfI4nBFCTgRDTrnjzSdG+63beGVaKWMZfwIai9i4YY6jAYJf
	 IHcmgBy1z4dBA==
Message-ID: <sashiko-outbox-271738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/18] platform/x86/intel/ifs: Clarify In-Field Scan
 MSR bit macro definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-4-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-4-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 00:52:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] platform/x86/intel/ifs: direct edit of tools/ copy of
  msr-index.h
--

commit 744114c3eccb30509fb1996a36cb82261edb40e8
Author: Qiuxu Zhuo <qiuxu.zhuo@intel.com>

platform/x86/intel/ifs: Clarify In-Field Scan MSR bit macro definitions

This commit renames the Intel In-Field Scan MSR_INTEGRITY_CAPS bit macros to
distinguish periodic Scan At Field from Array BIST capabilities, aligns the=
ir
definitions, and updates the Intel IFS driver and the tools/ header copy
accordingly.

> diff --git a/tools/arch/x86/include/asm/msr-index.h b/tools/arch/x86/incl=
ude/asm/msr-index.h
> index addbcdd02b9bb..fcf58e1b381ff 100644
> --- a/tools/arch/x86/include/asm/msr-index.h
> +++ b/tools/arch/x86/include/asm/msr-index.h
> @@ -277,12 +277,12 @@
>  #define MSR_IA32_POWER_CTL_BIT_EE	19
> =20
>  /* Abbreviated from Intel SDM name IA32_INTEGRITY_CAPABILITIES */
> -#define MSR_INTEGRITY_CAPS			0x000002d9
> -#define MSR_INTEGRITY_CAPS_ARRAY_BIST_BIT      2
> -#define MSR_INTEGRITY_CAPS_ARRAY_BIST          BIT(MSR_INTEGRITY_CAPS_AR=
RAY_BIST_BIT)
> -#define MSR_INTEGRITY_CAPS_PERIODIC_BIST_BIT	4
> -#define MSR_INTEGRITY_CAPS_PERIODIC_BIST	BIT(MSR_INTEGRITY_CAPS_PERIODIC=
_BIST_BIT)
> -#define MSR_INTEGRITY_CAPS_SAF_GEN_MASK	GENMASK_ULL(10, 9)
> +#define MSR_INTEGRITY_CAPS				0x000002d9
> +#define MSR_INTEGRITY_CAPS_PERIODIC_ARRAY_BIST_BIT	2
> +#define MSR_INTEGRITY_CAPS_PERIODIC_ARRAY_BIST		BIT(MSR_INTEGRITY_CAPS_P=
ERIODIC_ARRAY_BIST_BIT)
> +#define MSR_INTEGRITY_CAPS_PERIODIC_SCAN_BIST_BIT	4
> +#define MSR_INTEGRITY_CAPS_PERIODIC_SCAN_BIST		BIT(MSR_INTEGRITY_CAPS_PE=
RIODIC_SCAN_BIST_BIT)
> +#define MSR_INTEGRITY_CAPS_SAF_GEN_MASK			GENMASK_ULL(10, 9)

[Severity: Low]
Should the tools/arch/x86/include/asm/msr-index.h change be dropped from th=
is
commit?

Per tools/include/uapi/README, commits changing kernel headers should not
touch mirrored copies under tools/.  tools/perf/check-headers.sh tracks
arch/x86/include/asm/msr-index.h so perf maintainers sync updates separatel=
y;
editing it here suppresses that check and risks cross-tree merge conflicts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D3
