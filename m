Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068732;
	b=b8ZfhgkkyitcwnfV3wccJEYD1WvRc5/qh9zYIMvnfIl5c4qgnhwSmARJ7CLZ7j2/j/CR
	 18gw+KQIdrJpu9Zzwm5S9T4tw+iicumenXBB7ioOcNzBOLkFb4C78IrwpucHpSSsvxZIE
	 tDtstEme7H27mbUtqZJbEuzyjrJwU4XaKgM/Pq5YbfsSLdVMmboYduY+kc21Qy/XCJ4Ed
	 CLwIvC+S80/frvO3+JSd/ocJVFcflReP2Ubjgx7QrtYWwky0kSnm6mmMGNCYy3/XFuUUu
	 D7L0bbTkHNDOi3dewn9MDz0BJFTECZPKZdpNgmUxWe3fCXJt6bCRbneNeaicIIL69Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6V8rcgoXu2sAEGlrYADViwTNHhEDj/4nEOvutRrwZX0=;
	b=zaeYjzN54Smba8W648THK+393DK/V+yS8YJLqL/I8hacJ7yYLGYrZR4+jfAuNS3LJ6R+
	 LkbV3FclBHvZqzYv1sqtg+EfVcajhoenHMnsockhDrH2q7exf5mJZs0DCgq+XBPMG4Xra
	 SsW5JUmYMOZBb7OWOCeE4km/hjlvRfay/DdmKXWNS2tr8kSu+mavbu8SSojL4IGoO34Ts
	 x1t3Wjx6LUbn9qRkpagHAh+WQ4a0NFQXMw0fVcfwKxvQIyB5I9eJvOkhzA7Z3gx1frwAq
	 s7c+qf1XyhXFf1xuGDdxs2Nbvpaiyq8VfFfa4LoqRw31FLAUYKdyXPxzSlqi3M/vFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX6yvJ6B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A095A606A327
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UX6yvJ6B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FF71F00936;
	Sat, 12 Dec 2026 09:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068732;
	bh=6V8rcgoXu2sAEGlrYADViwTNHhEDj/4nEOvutRrwZX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UX6yvJ6B/cKSEl/h9/ledajjDAm6cNNY07FKyL0lH9RsNTTM1/1d67bi81n8kVkNL
	 au7yp+M4HVMmbXj1mnaVFwx27v5l8cp6L9yWMamIMWf/zDpa96noTr72f+NWJK8S5X
	 us2SkCcsW2n6Pv5NlecTIOCTYirajYCvqPQoWAVBJkRzlx5jyKBLb1RdR8ZFSKnuVo
	 b9HQhMpzZ+zwSTyd0X9o1gJiCbjxSKWlgrNVxajuGvidVzXGW9HgMEkgf2MjyPQlL2
	 VT+t7VgSmlutessLQgiEyxrpVnC8OY9W8i8FDmWx34MI/1jABR43nlZS+0M3u3Ha5a
	 1SRGEW6weISKA==
Message-ID: <sashiko-outbox-265307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] tracing: Compare more hist field properties for
 named histograms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <c3b7173ae2e8ef7019ff53768d4095dc3f11c27f.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
 <c3b7173ae2e8ef7019ff53768d4095dc3f11c27f.1797036808.git.kyuwon.cho@skku.edu>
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
Date: Sat, 12 Dec 2026 09:45:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: hist_trigger_match() compares constant on non-CONST
  fields
--

commit 6569dc70c43491f0546b8039d6e00a972c21dd63
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: Compare more hist field properties for named histograms

This commit extends hist_trigger_match() to also compare fn_num, buckets,
operator, constant, type, name (except on HIST_FIELD_FL_CONST fields),
system, and event_name when matching histogram triggers.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index d4702ad4e0036..c8a966b21d82d 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c

[ ... ]

> @@ -6524,6 +6532,27 @@ static bool hist_trigger_match(struct event_trigge=
r_data *data,
>  		if (key_field->var.name &&
>  		    strcmp(key_field->var.name, key_field_test->var.name) !=3D 0)
>  			return false;
> +		if (key_field->fn_num !=3D key_field_test->fn_num)
> +			return false;
> +		if (key_field->buckets !=3D key_field_test->buckets)
> +			return false;
> +		if (key_field->operator !=3D key_field_test->operator)
> +			return false;
> +		if (key_field->constant !=3D key_field_test->constant)
> +			return false;

[Severity: Medium]
Can comparing key_field->constant on non-HIST_FIELD_FL_CONST fields break
matching a printed trigger?

When a trigger uses a constant variable $c both directly and as the divisor
of a constant-folded division (such as vals=3D$c,8/$c), create_var_ref()
returns the same HIST_FIELD_FL_VAR_REF entry for both.  parse_expr() then
sets operand2->constant =3D divisor on that shared field before folding 8/$=
c.

hist_field_print() outputs the folded expression as a literal
(vals=3Dhitcount,$c,2), so reparsing it leaves the new $c reference with
constant =3D=3D 0 while the existing one holds the divisor.  hist_trigger_m=
atch()
then returns false, causing removal via !hist:... to silently fail.

Guarding this check with (key_field->flags & HIST_FIELD_FL_CONST) would
avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797036808.gi=
t.kyuwon.cho@skku.edu?part=3D1
