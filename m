Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599491;
	b=KvCOxq/cx6+QdteBz/Mq2tsuPgfZiWxwL8eBpHP/HlBZgpMmtn1SBbS5bihqN7j2IQro
	 fhlZHWy/WvowjhHmQU8XFxT7a13nshbSM29FQS4rMi8Qw6mG39dt6AM52uKH4CP8qiEx8
	 bmXXBlcI4k0LyAWoC6EUiH9rO5Cu1iuZztfn0aKsTYuXshpO+MLlbQfBDMqBYeY/5HMne
	 /9+nlp0s8gQ5sKjU1QuUT3SbEvGCcNAlSJCZ9RGPn5qaosLxUMmQV574jQGGyOCOQPUcg
	 g23ZAml4IFCtmWp9PSeFd4+IEqixEkmGwgt0aC5QJMpk39cP44hO6/OteyyvB84KcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HNfvUobKzkfbdjTcOJdfVRAIyJoSYZsTwmmKlucYPbY=;
	b=L1L5cXNtrzyORuAwEyKUOBMMDsfVo2we+NMReiSaC1t/zbJ5Rd7k/EvFbSfP9mkOJMvz
	 KwF4WRT+KcyObUyTc4Qi9XW1QviCvmB7l5jbUsyWrBlfwf1ZkShUhamxH6jrFSlCJKZ96
	 FpVhtaFQP9k/RXwdgHI38Pdjx/PIKM9aGr+ikys9uQT2YmCVwQQECtMkWeO6hgoAFHsLI
	 fUV9Wtr4x9QUV7ctRMYX4bm11yI38jqcx1+P/GRqMP3ibDDOXowAABz5E7AeU3K4Kdu6g
	 x37q7mHkgAVB8LFnTJgUPNb/Jc+B3Ni4YAfVbfDGa9P+kzrykkVIx2+CP1ub4R/wSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auuEhrwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD72606A31F
	for <linux-trace-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auuEhrwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098001F0092B;
	Sun,  6 Dec 2026 23:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599491;
	bh=HNfvUobKzkfbdjTcOJdfVRAIyJoSYZsTwmmKlucYPbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=auuEhrwUma3e35vHThEYonr/3s9p3YyAcfy2FuE0Ckdj/xZgkobbLwNd/NDIDUymy
	 /SWLX/AF1SDCTXEyUq+YffpM3HaJ1ddr5kWEj+YtjLEvYkdIJmDZEazF1HuA4IXCPL
	 7vX53EZR6pSFPTE82g1V0i86lz0/X7uZeS58L/hSeGxRUIq7INK1LWcLZu9P0qmeGH
	 dC0rd7U8isn9YFllk+gq7mtdZDXyIFjAPbGhliwGpl214vYQKiRRhu9yteedCrIsCV
	 o56OmOhzL1/vNxH3fn2q7ivAec+A7KhKsM+/CGz70jU5ZMxDcH5UyYBCbT4d0xRrlc
	 NM11h2yQn/stA==
Message-ID: <sashiko-outbox-253028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] tools/bootconfig: Return success for -h
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eduardo Mucelli Rezende Oliveira" <edumucelli@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <17d6828e190d1e18e7db261d756ff15d27fd0309.1796599025.git.edumucelli@gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com>
 <17d6828e190d1e18e7db261d756ff15d27fd0309.1796599025.git.edumucelli@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:24:50 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/bootconfig: unchecked stdout write and flush errors on -h
  in main()
--

commit d171cba58a4d279b9dec828e7433c24de95b2ff2
Author: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>

tools/bootconfig: Return success for -h

This commit documents the -h option in usage(), updates main() to return
EXIT_SUCCESS for -h, and adds test cases for -h and invalid invocations
to test-bootconfig.sh.

> diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> index 1a0ac55ba3eac..7e14ca5999705 100644
> --- a/tools/bootconfig/main.c
> +++ b/tools/bootconfig/main.c

[ ... ]

> @@ -577,6 +578,8 @@ int main(int argc, char **argv)
>  			render_cmdline =3D true;
>  			break;
>  		case 'h':
> +			usage();
> +			return EXIT_SUCCESS;
>  		default:
>  			return usage();
>  		}

[Severity: Low]
Should the -h path check for stdout write and flush errors before
returning EXIT_SUCCESS?

usage() writes to stdout via printf() without checking for errors.  If
stdout points to a failing sink such as /dev/full, stdio buffers the text
until exit cleanup and bootconfig -h still exits 0 despite losing output.

The show_xbc() path later in main() explicitly checks
fflush(stdout) =3D=3D EOF || ferror(stdout) before returning success.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796599025.gi=
t.edumucelli@gmail.com?part=3D2
