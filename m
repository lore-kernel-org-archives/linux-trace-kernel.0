Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055751;
	b=SoPo60GoYo5fSayLX+tiTfqjvkE7Cgd59/R9qjkO82xQ0CP35PjMTCdshPgnGfURnW0K
	 R80Hd47bDUOqMzGocI7p4cufjT+2gMo334e8hx0h9OK+xrA/DxcxlAUu/J8F9vRnQmknI
	 MMgPPn8VwOKCSGEljK/6Jt6eSR5ysfr7GUpxh3cFH+lm1dTRfuEMyFX1UBU2Y6K5hmwGb
	 APnDWzFR4jxPXksFy6Fww4ULsxslZRbTK+Ob70ZU2yQCdf9zfzWYH5sR+VrY2hW0QPQI8
	 2Xkta7gjGd51xLQWV/SY+8K3ANj7D/bD77/mbhlOIgeo/yLDaEn6RakcJ0eDvrCVpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DRsVWiB4xgwXetUTwy6anjtIiJA7MhVMJLkBlZx/X5I=;
	b=Bl6/5ZBFYqCOcnNfBMcU/PswpoiBhO58RhhNfZndIBBqTrhtB2c8xZf7+oj5sJdjHX5C
	 Y60lTcpM5IfXKP7DihpQdxw9PQrQlVcs+cfCDgDH9dr7RpiU7AOsQ66JcbL2T2knn4G4D
	 0dWIA/B1iJ/+Nke0axvefHEnEHICOoEObW7xXixJx2xp0FPHclORZuTKbW6edd2I+FNr8
	 h+br/fvMeSZOzVxicAjyr/VT8uv6GTkSSyz/899T70GiZTdkYoP/y/YmhxXYqi5k/qWO4
	 Ebtz7czp8I+b2mjF+jQ7g+Uy14w9lQLplxX3ZwcdRHOyjVdLEa980x6DTQTZQujzfUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB3sTfe+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CDA606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB3sTfe+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943D81F00897;
	Mon, 30 Nov 2026 16:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055750;
	bh=DRsVWiB4xgwXetUTwy6anjtIiJA7MhVMJLkBlZx/X5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fB3sTfe+IeGY+9c6fLk0GhhpgH3xXMUQK0SJbIeRI3o4nc/QYKq0KAKcR4c7ShNfc
	 1M0wEFCNSqDr+Z6bIBM0GbtEi+82S2jTEqwhrAy9JL/oD1kiE+kes4Sm22J9x57pkS
	 IvUDODS6tymb++CC0+XQu4tXIGn80ZAE3pLEcfpBO+hR+EYlBWRPCYUCA7NjwLydfP
	 fcxuljhnvplsDGMWCsCf2+DnFtqujvTAxoRU43iPgFv1+cbCiwhJRLdNGHPtJnv0/W
	 7T/+naurYiplbJW/H6IMFkyuo850PMjVCyfxiNDJhddGuKxtys6UYwCsjXwfkzEiuL
	 0G+4MDAQDVSvw==
Message-ID: <sashiko-outbox-241572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] tracing/synthetic: bound dynamic string and stack
 stores to reserved size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dominik Maier" <dmnk@google.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261130160412.2637358-1-dmnk@google.com>
References: <20261130160412.2637358-1-dmnk@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 16:22:30 +0000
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
- [Medium] tracing/synthetic: out-of-bounds read on empty dynstring in
  print_synth_event()
--

commit fd194d819ad6073b2273ec9552d1b33827c2073f
Author: Dominik Maier <dmnk@google.com>

tracing/synthetic: bound dynamic string and stack stores to reserved size

This commit bounds synthetic event dynamic string and stack trace stores
to the remaining reserved ring buffer budget and adds length and depth
guards to downstream histogram readers.

> diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_event=
s_synth.c
> index e2870212e58d4..4989b59473667 100644
> --- a/kernel/trace/trace_events_synth.c
> +++ b/kernel/trace/trace_events_synth.c
> @@ -424,11 +424,25 @@ static struct trace_event_functions synth_event_fun=
cs =3D {
>  	.trace		=3D print_synth_event
>  };
> =20
> +static __always_inline unsigned int synth_stack_size(const long *stack)
> +{
> +	unsigned long n_entries;
> +
> +	if (!stack)
> +		return 0;
> +
> +	n_entries =3D min_t(unsigned long,
> +			  READ_ONCE(*(const unsigned long *)stack),
> +			  HIST_STACKTRACE_DEPTH);
> +	return (n_entries + 1) * sizeof(unsigned long);
> +}
> +
>  static unsigned int trace_string(struct synth_trace_event *entry,
>  				 struct synth_event *event,
>  				 char *str_val,
>  				 bool is_dynamic,
>  				 unsigned int data_size,
> +				 unsigned int maxlen,
>  				 unsigned int *n_u64)
>  {
>  	unsigned int len =3D 0;
> @@ -438,11 +452,12 @@ static unsigned int trace_string(struct synth_trace=
_event *entry,
>  	if (is_dynamic) {
>  		union trace_synth_field *data =3D &entry->fields[*n_u64];
> =20
> -		len =3D fetch_store_strlen((unsigned long)str_val);
>  		data->as_dynamic.offset =3D struct_size(entry, fields, event->n_u64) +=
 data_size;
> -		data->as_dynamic.len =3D len;
> +		data->as_dynamic.len =3D min_t(unsigned int, maxlen, MAX_STRING_SIZE);
> =20
>  		ret =3D fetch_store_string((unsigned long)str_val, &entry->fields[*n_u=
64], entry);
> +		if (ret > 0)
> +			len =3D ret;
> =20
>  		(*n_u64)++;
>  	} else {

[Severity: Medium]
Can print_synth_event() read out of bounds when formatting a dynamic
string with data->as_dynamic.len =3D=3D 0?

If an earlier dynamic field grows between sizing and copying and consumes
the reserved budget, maxlen becomes 0 for a subsequent dynamic string.
trace_string() then sets data->as_dynamic.offset to the end of the
reserved entry and data->as_dynamic.len to 0, and fetch_store_string()
returns -ENOMEM without writing a NUL terminator.  Unlike
hist_field_dynstring(), print_synth_event() passes
(char *)entry + data->as_dynamic.offset directly to trace_seq_printf()
without checking data->as_dynamic.len:

kernel/trace/trace_events_synth.c:print_synth_event() {
    ...
		if (se->fields[i]->is_string) {
			if (se->fields[i]->is_dynamic) {
				union trace_synth_field *data =3D &entry->fields[n_u64];

				trace_seq_printf(s, print_fmt, se->fields[i]->name,
						 (char *)entry + data->as_dynamic.offset,
						 i =3D=3D se->n_fields - 1 ? "" : " ");
    ...
}

Reading the trace output (or formatting via tracepoint_printk) will then
read past the end of the reserved ring buffer entry.  Checking
data->as_dynamic.len in print_synth_event() and falling back to "" when it
is 0 (matching hist_field_dynstring()) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130160412.2637=
358-1-dmnk@google.com?part=3D1
