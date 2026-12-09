Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819849;
	b=CSexp9plsQXz2x1FJH+zLrm81fazQdYn1AoTTTRVfgxtXAlerO6IXnMdINsq55aWRU6A
	 cZcKqvvj5ZkGTrVSrym44uiY9QUZ6dWiFy4cr0QroGv5TzWuaLBqgc/Iv2ZSUvY8A+sZA
	 pXdPy8SsY6eK3sLUZ8NfcFHtZro6iE3ZDfMMS9eV/REd3cwHZOv/XK767b8lJSARU7ahs
	 gkAxJAjLQmRNaEtRGvbOPgBJrOr6hkCAvBHQJagnRFrVu4e1vUTFR8xvMXMvVI+czmYoo
	 eI+Rhr32Wm00RlP+FN91LPsdsnQ3OrVpnx20cny/33hgNVgjMdUOy8jLrNsFuRCBF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+6BMDZ9GLu5wDzwqX4h+oOMIm6rz9mcjx+FkbOJT/L4=;
	b=ZSeLAq52LYCDS5yFYe6i7yc6QxE6NPgTKCohOATAYKwupgI6ITKEsl0fKXxYSzcV8Lro
	 6xmcM1Ot7SCqAOPHnoyxXdkIEEsOyOJb9xfgKvZFf8mmTundekPcS88sCHrWd2eNYbQC0
	 a9xAAeXK7swrlLims+lgwHhclhgBrlyKn4lYjxBID6wYb/kXgSDsU4c3mkJQjiMtm93fc
	 ssK0vhbqGEdvmElN5HNm9WumvqmpSEEPLfQ9a+Nn+RFyAnzMQvjS8qZIK56RGiHt1cPFL
	 0fcd9SSGARFWFoKXtMnaUAr3uGcUlJHRRhRNmiIXTFBGOs5nPCozfN+LCRQDv9Wiz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HX66C4/i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53633606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HX66C4/i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C831F0092B;
	Wed,  9 Dec 2026 12:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819849;
	bh=+6BMDZ9GLu5wDzwqX4h+oOMIm6rz9mcjx+FkbOJT/L4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HX66C4/igme3bugWccPXHcStInPkFAmtM1y39IpLryNUDaYtSnACVSG2BnWdw8rXE
	 wuYSSiEoooggOmJEGOKyvhKD+qbuWpADwlx6rlpoZQ3tQoeDP4sm3UKvY1EuYQByON
	 e5mJjU9S15gPiF/6Q8hQun4/Yls28fpT21Jdp6VMfiooKGQ6Et6bQXAdx9aPU0nGBb
	 mPYRk8cEyZUGv53oTnf2nMAyoJmhoTubjQWIU749gLQAp+Vyd4dyFsJSIjwFG75SRQ
	 cu6u2MBddPZYONEyr32VXbyCz+sQsThqVGzZXJyuSebIUgkOc9xT1axPz8y/euI7UD
	 ovBNWY///2scw==
Message-ID: <sashiko-outbox-258742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] filelock: add a tracepoint for refused
 delegations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261209122806.87651-3-dennylin0707@gmail.com>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
 <20261209122806.87651-3-dennylin0707@gmail.com>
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
Date: Wed, 09 Dec 2026 12:37:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] filelock: new deleg_blocked tracepoint omits filelock_ subsystem
  prefix
--

commit 2e660badde96cdea1e4042a7cdd9d2d054d2f668
Author: Hungyu Lin <dennylin0707@gmail.com>

filelock: add a tracepoint for refused delegations

This commit adds the deleg_blocked tracepoint to
include/trace/events/filelock.h and invokes it from deleg_open_conflict()
when a delegation request is refused by deleg_blocked().

> diff --git a/include/trace/events/filelock.h b/include/trace/events/filel=
ock.h
> index f11284be01eab..4b2099466875a 100644
> --- a/include/trace/events/filelock.h
> +++ b/include/trace/events/filelock.h
> @@ -275,6 +275,28 @@ TRACE_EVENT(leases_conflict,
>  		show_fl_type(__entry->b_fl_type))
>  );
> =20
> +TRACE_EVENT(deleg_blocked,

[Severity: Low]
Should this tracepoint be named filelock_deleg_blocked instead of
deleg_blocked?

Tracepoint names share a single global namespace across the core kernel and
modules, so Documentation/trace/tracepoints.rst and the tracing convention
expect new tracepoints to use the subsystem_event naming scheme (here with
the filelock_ prefix) to avoid collisions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209122806.8765=
1-1-dennylin0707@gmail.com?part=3D2
