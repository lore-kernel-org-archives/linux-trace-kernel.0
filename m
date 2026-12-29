Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549918;
	b=tMGeV57rfvkBUlL27MAo7+FzIEknXanhxZXIuafGAW7UVSkCuhqnHro9F3WfgZgEHofc
	 XwKDiMPaZtyEob06iSiMX5ojLZtW51i9rDheg/Rh/uGnBXwQxHadR0osWzou4BnudnBoy
	 7HDmI4wF4JkE46S90rXdO5b1WqDUWllOi0VNmeDJxvAf2S8ETXG7CgvO+zpSUCkSMdgCl
	 ftbUDcoAAV+OG8ewG6JpOiLdUZwHKpBXLevk6sIUPtQTb/c/NUQTtQ/Q+2hdqR4xJGlt2
	 8QMpUvBcCBX1eOF0bXKQTUox74vYAKlicf1ZBFX2z3NjErvuUX//SnGvAMBPVx04HTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V28yrlwv+eoicAlYYRH1bXVDa6t9mBGt6A8rbZpwIqc=;
	b=UT44kOY0DFXpj9wnvo3EswtvBFcuv2unQ8Fwi6tbUzlwUjOS5jqU5SBPcrTe1elmV3AH
	 c53lQCtwCSQDu9ODITfWJOaJvyBtejeXHMe1OybDN+GXZ3pWO0ZCM8XZQ2lbQCjI8zgXn
	 RunIhi1SgBNQHfM64j2PBh0EhfR6BbBh25mm8tO029MaMnV3lsLq9JA5HckncFMGddVCP
	 Uxz+7gfbe60DTGtqrzzojlEfrpw5pezXmTZOBET4whrhndDkOc6M0ohrFk959pHp3Bbol
	 NV/ln+HBIYYEIbps+pODrLrxeeA1Q1PeJqcatow7oppR14gzh+XJUqKudiaTZES05PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NArkMN9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D051606A31F
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NArkMN9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364EC1F000DA;
	Tue, 29 Dec 2026 13:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549918;
	bh=V28yrlwv+eoicAlYYRH1bXVDa6t9mBGt6A8rbZpwIqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NArkMN9/4SJR9ZgQma9KTZ3IpmZWlEgbuF8amEVcnWhfDNDI/wxIbge5kRZ4HHXFq
	 mqUoRyXws84FC4LybLOzSXPEUWHVi3RDkJ3/YYCdl5vh3KNXCe+Q/Mxnupg2JRX4CO
	 0MZZvntDDAoplpwhSJkCxbgexvhjFOAK4W2JlwdUYEwVlaV7fBNsojyMQDySDPh/Tt
	 aFAWwuNM3YR6WYDM5BF8YnIQTEzC2TpXCaHnuE9xwMoFrrsqeK5tURSBahaDYj9yqd
	 9aGth53yQ36DVrCk4yEDvWLld5fO6drGMceBqXNK2ITVMeiXi2gmE/ndiW8yv6bHuo
	 2crayyIje9yww==
Message-ID: <sashiko-outbox-291578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] rtla: Fix hang on broken CPU lists
Reply-To: sashiko-reviews@lists.linux.dev
To: pikammmmm <email@pikammmmm.xyz>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261229-rtla-cpu-list-v1-1-a2e02fefbb5c@pikammmmm.xyz>
References: <20261229-rtla-cpu-list-v1-1-a2e02fefbb5c@pikammmmm.xyz>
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
Date: Tue, 29 Dec 2026 13:11:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtla: signed char passed to libc isdigit() in cpu_list_iterate()
--

commit 30aa76eb016c8983927a8c7ace831c9a89c9101e
Author: pikammmmm <email@pikammmmm.xyz>

rtla: Fix hang on broken CPU lists

This commit checks for a leading digit before calling atoi() in
cpu_list_iterate() so malformed CPU lists with whitespace no longer hang,
and adds unit tests for those cases.

> diff --git a/tools/tracing/rtla/src/utils.c b/tools/tracing/rtla/src/util=
s.c
> index 5d91c9151aa4a..f8b8bacef10ff 100644
> --- a/tools/tracing/rtla/src/utils.c
> +++ b/tools/tracing/rtla/src/utils.c
> @@ -121,6 +121,8 @@ int cpu_list_iterate(const char *cpu_list, int (*call=
back)(int, void *), void *d
>  	int i, cpu, end_cpu, count =3D 0, retval;
> =20
>  	for (p =3D cpu_list; *p && *p !=3D '\n'; ) {
> +		if (!isdigit(*p))
> +			return -1;
>  		cpu =3D atoi(p);
>  		if (cpu < 0 || (!cpu && *p !=3D '0'))
>  			return -1;
> @@ -129,6 +131,8 @@ int cpu_list_iterate(const char *cpu_list, int (*call=
back)(int, void *), void *d
>  			p++;
>  		if (*p =3D=3D '-') {
>  			p++;
> +			if (!isdigit(*p))
> +				return -1;
>  			end_cpu =3D atoi(p);
>  			if (end_cpu < cpu || (!end_cpu && *p !=3D '0'))
>  				return -1;

[Severity: Low]
Should *p be cast to unsigned char before passing it to isdigit()?

cpu_list_iterate() uses libc <ctype.h>, where passing a negative value
other than EOF to isdigit() is undefined behavior.  On signed-char
targets like x86_64, a non-ASCII byte passed via -c or -H can cause an
out-of-bounds ctype table read or crash on some C libraries.

Casting to (unsigned char)*p here (and in the existing while loops)
avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-rtla-cpu-l=
ist-v1-1-a2e02fefbb5c@pikammmmm.xyz?part=3D1
