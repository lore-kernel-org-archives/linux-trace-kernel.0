Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328573;
	b=NVcDvtK0O0yzwFc26iOynA0DsElCgleUEl2tAPxU3fPCaAaPUj7ET0hTlM3QAx4fFotg
	 BX4fMCtfc7ovsFWEbXL1KzuqJvA6D6qTwjufkGA/loUU3/bnzsUMiSmDJwh64fYfC1+mV
	 iprb1vEc2EqOEv8PtPg4UwKUOicyFo8jmv7X2YkIxXK9O27DYVY6JD5y55PP3aMPUZjX+
	 HuVg11HjJmgZuhZ2OyfuII7dYJLJxQMWUbtn5qXFymZW9D83Jw8a0A8l0sMYiOfVGG1aX
	 3vXPI0tl1OPxNk9cTfy6q8XyN2Zx4VxZ0ZGBN0AA6qvdi8/4rheQIg/C1IEsEjRVyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YnSWQ3f+lZxFIG4/cjzAmixdKbzdDTBwuuCpwQJqc4c=;
	b=xUCi7xF0WP9GLz6Pou8ifU8zErBKg3Ou0B1+aNZLKlV+NSmc26wD1v262Uy3Yvz5O8E9
	 ukxR3X0HwgaQuUI8yYWYQHjRBT7WwgmwMI7HjxE9uvLTyReCAVVS9r/fzVbGdJNkG8la6
	 33UQus9dZVjzgraQhryZk78BuZYgB8I/mQ1gdYduQi/3MhRJs91IhuLY3qI1aMTXE+zBQ
	 wSfbvtxlb5DKeeLy0tDyzd6SVhmhy4OICDGTqpfHbxlN1THy5+d98mJL2rZTVDnPogPHH
	 Tj/cIuvASsroLrRq3UBKpOzkoNzRzdlP8L+hFYrvtq9hF0A5xLA/uiqwwBxC91P1RMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNNzw4f8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C82F606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNNzw4f8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591BD1F000C2;
	Thu,  3 Dec 2026 20:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328573;
	bh=YnSWQ3f+lZxFIG4/cjzAmixdKbzdDTBwuuCpwQJqc4c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nNNzw4f8GOjyhT2zK2M9LbS5HWTL1LdUpS8AlZMoShFrCL3v20r53bERsyvaB06JR
	 mcZuulXOIsSgFeb30OUNAwYji8okBKSfyBQkyD1p5/cdGP1XSMfsI4LItzWE2AKrmv
	 oA8fX7JIRBqH+55RGEZCtdFb1QSBuF/T7BZwRYCGyt7SJvE2ZdqFaJkq0uE5cV1RjD
	 tpOsmaIfBsroVu9ZNEHc6j3bxPb1lhTJYcjoH61px5lcGIsVqlS73PqSHB3RkbLxhQ
	 l5SbcngQ2xNhpb5XfOZfxVSc72BFao/X7QSSXMoMZZNKN6TWmVBnmBROCh5jEwGY0X
	 7anBR6Z0uynUg==
Message-ID: <sashiko-outbox-248593@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tracing: compare named histogram expressions
 recursively
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179632407670.3855722.5777623149223641405@skku.edu>
References: <179632407670.3855722.5777623149223641405@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 20:09:32 +0000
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
- [Medium] tracing: compatible_hist_field() breaks folded constant
  trigger matching
--

commit a54aeffb718b2b83eae3b41eb128f6a532470471
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: compare named histogram expressions recursively

This commit replaces the shallow field check in hist_trigger_match()
with a recursive compatible_hist_field() helper that compares
expression metadata and operand trees before matching histogram
triggers.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index d4702ad4e0036..63d06f39a5cbb 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -6474,6 +6474,51 @@ static bool compatible_field(struct ftrace_event_f=
ield *field,
>  	return true;
>  }
> =20
> +static bool compatible_optional_string(const char *str, const char *test=
_str)
> +{
> +	if (!str || !test_str)
> +		return str =3D=3D test_str;
> +
> +	return strcmp(str, test_str) =3D=3D 0;
> +}
> +
> +static bool compatible_hist_field(struct hist_field *field,
> +				  struct hist_field *test_field)
> +{
> +	unsigned int i;
> +
> +	if (field->flags !=3D test_field->flags ||
> +	    field->fn_num !=3D test_field->fn_num ||
> +	    !compatible_field(field->field, test_field->field) ||
> +	    field->offset !=3D test_field->offset ||
> +	    field->size !=3D test_field->size ||
> +	    field->is_signed !=3D test_field->is_signed ||
> +	    field->buckets !=3D test_field->buckets ||
> +	    field->operator !=3D test_field->operator ||
> +	    field->constant !=3D test_field->constant ||
> +	    !compatible_optional_string(field->type, test_field->type) ||
> +	    !compatible_optional_string(field->name, test_field->name) ||

[Severity: Medium]
Does unconditionally comparing field->name here break matching for
constant-folded histogram expressions?

When parse_expr() folds constants (such as vals=3D1+2), it sets
HIST_FIELD_FL_CONST and assigns expr->name via expr_str().  Because
hist_field_print() prints only the folded literal (3), feeding the
trigger back in parses it via parse_const() with field->name as NULL.

compatible_optional_string() then returns false, so removing the trigger
(!hist:...) using the printed specification silently leaves it active,
and :pause/:cont/:clear updates fail to match.  Skipping the field->name
check for HIST_FIELD_FL_CONST fields would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179632407670.385572=
2.5777623149223641405@skku.edu?part=3D1
