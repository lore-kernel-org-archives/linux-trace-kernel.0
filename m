Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382822;
	b=UubgKl9zk4XYUruWJ/5SaYBDjx33q1EWhGovN4VIopjIPbyGwR0lKHun1SVN3PrvAUHG
	 M0o21w7X83+TgjtHsiiG417urxp7fnfbemiSMMTh8MCtGKCCJ75AoVHoJeS6zt8iiSJI6
	 Xnj7vBHjAbIx0t+KkGKpNV/gcvRKIN+7KhjZTKelP2x58tnFx9AcywMfUJgY09Qntk1HH
	 onoNb/kCfJPDOAU19n05XaclfmCUcK/bAJXCcsZ/tMtIpYiJyUzNtcYEl4RD8mZM4g6OB
	 115hhGmZ2vW7oWhUer4Z9krxjYFbd6SQju0E04WGJyLapkgbpJCq4Z0A61v+ZgWkRrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=33kVGD9VOzL1F++OLND269hwhZcFbS7Mycrr4IUvHxE=;
	b=BWqGWtLneOSHF8mtSh1nRCdbL1MHUfr6AVbc23nCyBDti0aepSLuTj/T53CccttO9do0
	 dwmkGZyhFHpBUGJxqyEz+s3LJ2ONov1a0C3Uv9LF6hc7mRtWpfuCYFxKhM61drYzh6BGx
	 o5f4E4cbBDaztHRW9qiOurnA63Oas4ElUVJscFJZut7dtTW/1p0AVoAOHvLm/jlDrjv/U
	 LsyVcylyUt0CFEAhamGdvM1f/yIhZlptPMMswpnPiXEX5aHc5IHm9o43n+bV0eIGWPlmI
	 cQYrgBJ8fO25pT1xHLzq88dIkCnhkkwWXroywQRdZ0sTUQdbr8DS+E/bhEXBu0RV28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2rnELfZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85AD606A326
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2rnELfZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710811F00936;
	Wed, 16 Dec 2026 01:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382822;
	bh=33kVGD9VOzL1F++OLND269hwhZcFbS7Mycrr4IUvHxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2rnELfZQNHcyRJGrMMwN2lv0y2IHMDDB9K7EKBOSr0fc2BvyTty99seJ5HpDtv6k
	 cODuPKTVHhcgcouyzQE0thv2YWRibRfH1CsG5Ac4z+QAazKEGQzZI16W5lumiLugwL
	 F9TQHIUhHF5g87X1WlQXxVuhnr9oP6R1p4HX682iTyD3wBnw/wwXVskf1LOfjelPRL
	 FoGTfWgtTr91EzUbZgRJLN2c5rxVG71LDu0u/OFu3PHl38+zBf7T9kGOUwXjbbsl4H
	 GEfK4K6VD10st+Q3Hy4JkcG1d8vhk7VYja4PLOyPkEnWyaYIMOWmV19p1KegHqKbB7
	 BMFA4bRNcNPRA==
Message-ID: <sashiko-outbox-271748@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/18] platform/x86/intel/ifs: Remove limit on number
 of batch files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-16-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-16-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 01:00:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] intel/ifs: signed int batch mismatch in TRACE_EVENT(ifs_status)
- [Low] selftests/intel/ifs: test_ifs.sh globs only two-hex-digit batch
  files
--

commit 3098c0617782e2ca70399062c269e794c2d08489
Author: Tony Luck <tony.luck@intel.com>

platform/x86/intel/ifs: Remove limit on number of batch files

This commit removes the 0xff upper bound check in current_batch_store()
and updates the sysfs ABI documentation so batch numbers above 255 can
be loaded.

> diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x8=
6/intel/ifs/sysfs.c
> index c71e28adf3e3d..a3193366905a6 100644
> --- a/drivers/platform/x86/intel/ifs/sysfs.c
> +++ b/drivers/platform/x86/intel/ifs/sysfs.c
> @@ -94,7 +94,7 @@ static ssize_t current_batch_store(struct device *dev,
>  	int rc;
> =20
>  	rc =3D kstrtouint(buf, 0, &cur_batch);
> -	if (rc < 0 || cur_batch > 0xff)
> +	if (rc < 0)
>  		return -EINVAL;
> =20
>  	if (down_interruptible(&ifs_sem))

[Severity: Low]
Should TRACE_EVENT(ifs_status) in include/trace/events/intel_ifs.h be
updated to use u32 (or unsigned int) for batch?

doscan() passes u32 ifsd->cur_batch to trace_ifs_status(), where batch is
declared as signed int in TP_PROTO and __field(int, batch).  Now that
cur_batch is no longer capped at 0xff, values >=3D 0x80000000 are recorded
as negative integers in tracefs, which breaks ftrace filter comparisons
such as batch > 0xff and structured trace consumers.

[Severity: Low]
Does tools/testing/selftests/drivers/platform/x86/intel/ifs/test_ifs.sh
also need to be updated to match batch suffixes longer than two hex
digits?

Both test_ifs_scan_available_imgs() and prepare_ifs_test_env() search for
"${CPU_FMS}-[0-9a-fA-F][0-9a-fA-F].scan", so batch files numbered above
0xff are silently skipped during selftests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D15
