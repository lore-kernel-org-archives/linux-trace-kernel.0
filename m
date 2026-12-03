Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264674;
	b=QjjE5HJMdzguwiqZAmRRCZ+8twc81tILcicz3lJtd1yKTlZgZ6lOOG+OL6GlET1PlvKP
	 NMi+4cg9NCSI1mOljBx2zZonzP8Vj1YO3j56RaM3l9YjDXUGuJoXIco+PUR68Rth/smHs
	 QhnDN2ssXwiTr3AvLbEhP/eaXhoytRPUO84Gt9jk5AEbv0H59DRL3Rcu7a4BhLIgnrUBt
	 fV4RsL+1PNxIPGvsFbtBJHiMHRYcbD+zA3pWGQwqjI2/dIqrqWw98scVMi6Nr67G0eCV7
	 MEjkDW+l9kcDdodqKe158gR79v9wwsGk7JEB2nY3k74chCd/Dh1HFDUtb9xmWGN9Hmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1Ul+lIhe87OmmptAXYC5nDjxi7ruOYfK0aKEmRX4bUw=;
	b=p8sHWe+7djj2Kh5KpQ4QAdm3aMyhlEQCay+oEwQnut58mqVbYsipKaQPsyccQS5JCvtC
	 rjyB5cgT0/JoycFucUsSllzbm2ejuBVAmQ7aZ7V9GmQiFm9h5IK45+7QqQW9F1FiEoEEZ
	 c0ECBBg8hKMtWJLvIHRmDySEAsW+g7wnImgIMASD+QBZphOM3k1QHjGoJ1OrLtkSwsHRb
	 BIaQLBsmm9mvaaZb26DVO72h7qugBlx9+ogaUe03vF6we0AruFyWOG8QYJA1kJwXmJ6ex
	 abauQJOcy3gt3VCdLj8IBgnLLjJJpmcrSPKEZpr9/1WGj4hQ41T4xYSMYhoZD/pnm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g4X93/sr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B17A606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4X93/sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F36B1F000C1;
	Thu,  3 Dec 2026 02:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796264673;
	bh=1Ul+lIhe87OmmptAXYC5nDjxi7ruOYfK0aKEmRX4bUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g4X93/srOZ9S9ovYFUDjma10jUaepNIiCe8y6hwnuTcS6V9v/Ev07u3U0XQ4grKrU
	 fcl7oKxQvDP8GVRvSlg9Pt96qDKkWywgHEcXRnOH3vicl5gucBtLurngOmwNV8u8wA
	 FcRY/here4HSy3Wz17XcD/247Hkf62vgrGG4K7yKszynFnJolW5LV2JCyVxSXrUf38
	 byXyIeUTC1j1JswOtqlLdaIA4i9C361DUxMIV4i1z9/cWDHr9EZIvqRtjz/jhvr75d
	 aOm+3DKRSNJVLy8cvBNHiIZJud+IQUMRqzRBK2bpw45Yb3k86gWnfHK2UOLXOO1Y53
	 mE+TxQBgmzUiQ==
Message-ID: <sashiko-outbox-246990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] tracing: Bound synthetic event dynamic string and
 stack stores to reserved size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dominik Maier" <dmnk@google.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261203020420.3573008-1-dmnk@google.com>
References: <20261203020420.3573008-1-dmnk@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 02:24:33 +0000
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
- [Medium] tracing: unhandled is_stack fields in
  synth_event_trace_array()
--

commit 60ba01049fe709a42cf69d5ea5a710f9f24b88c0
Author: Dominik Maier <dmnk@google.com>

tracing: Bound synthetic event dynamic string and stack stores to reserved =
size

This commit bounds dynamic string and stacktrace copies in synthetic
events to the reserved ring-buffer space, ensures dynamic strings are
always NUL-terminated, and guards readers against empty dynamic fields
and excessive stack depths.

> diff --git a/kernel/trace/trace_events_synth.c b/kernel/trace/trace_event=
s_synth.c
> index e2870212e58d4..ba9ee84cba036 100644
> --- a/kernel/trace/trace_events_synth.c
> +++ b/kernel/trace/trace_events_synth.c

[ ... ]

> @@ -1925,7 +1973,7 @@ EXPORT_SYMBOL_GPL(synth_event_trace);
>  int synth_event_trace_array(struct trace_event_file *file, u64 *vals,
>  			    unsigned int n_vals)
>  {
> -	unsigned int i, n_u64, field_pos, len, data_size =3D 0;
> +	unsigned int i, n_u64, field_pos, len, maxlen, rem_strings, data_size =
=3D 0;
>  	struct synth_event_trace_state state;
>  	char *str_val;
>  	int ret;
> @@ -1939,10 +1987,12 @@ int synth_event_trace_array(struct trace_event_fi=
le *file, u64 *vals,
> =20
>  	if (state.event->n_dynamic_fields) {
>  		for (i =3D 0; i < state.event->n_dynamic_fields; i++) {
> +			if (state.event->dynamic_fields[i]->is_stack)
> +				continue;
> +
>  			field_pos =3D state.event->dynamic_fields[i]->field_pos;
>  			str_val =3D (char *)(long)vals[field_pos];
> -			len =3D strlen(str_val) + 1;
> -			data_size +=3D len;
> +			data_size +=3D max(fetch_store_strlen((unsigned long)str_val), 1);
>  		}
>  	}
> =20
> @@ -1955,16 +2005,23 @@ int synth_event_trace_array(struct trace_event_fi=
le *file, u64 *vals,
>  		goto out;
>  	}
> =20
> +	maxlen =3D data_size;
> +	rem_strings =3D state.event->n_dynamic_strings;
>  	data_size =3D 0;
> =20
>  	for (i =3D 0, n_u64 =3D 0; i < state.event->n_fields; i++) {
>  		if (state.event->fields[i]->is_string) {
>  			char *str_val =3D (char *)(long)vals[i];
> +			unsigned int str_max =3D 0;
> +
> +			if (state.event->fields[i]->is_dynamic)
> +				str_max =3D synth_dyn_budget(maxlen, --rem_strings);
> =20
>  			len =3D trace_string(state.entry, state.event, str_val,
>  					   state.event->fields[i]->is_dynamic,
> -					   data_size, &n_u64);
> +					   data_size, str_max, &n_u64);
>  			data_size +=3D len; /* only dynamic string increments */
> +			maxlen -=3D len;
>  		} else {
>  			struct synth_field *field =3D state.event->fields[i];
>  			u64 val =3D vals[i];

[Severity: Medium]
Can an is_stack field in synth_event_trace_array() or synth_event_trace()
corrupt state.entry->fields[n_u64].as_dynamic and trigger an out-of-bounds
read?

Skipping is_stack fields in the reservation loop reserves zero dynamic
bytes for them, but the field-writing loop below has no is_stack branch
and falls into the scalar switch, where field->size =3D=3D sizeof(u64) writ=
es
vals[i] into state.entry->fields[n_u64].as_u64.  That overwrites
as_dynamic.offset and as_dynamic.len with raw bits from vals[i], so
print_synth_event() and hist_field_stack() read past the end of the ring
buffer entry.

Should synth_event_trace_array() and synth_event_trace() either reserve
and store stack fields via synth_stack_size() and trace_stack(), or
reject events with is_stack fields with -ENOTSUPP like
synth_event_trace_start()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203020420.3573=
008-1-dmnk@google.com?part=3D1
