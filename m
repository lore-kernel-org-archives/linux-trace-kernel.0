Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362452;
	b=b4pxBE33mxNjNDPOOUhEIQas/7pDKgp7J+1+Nl/pGAAQmKDD0CVkCPYNaUnh+cAyQgcr
	 wbJ14oevaV7c/oik8BKqwpePsEnA0aJwnSB35DkV1kY2MbuaQgY4zJw9QTRfEl+RmYxoB
	 oW4ueza6748TYZEkz7RFt2/hFTNU94VGeOb6VX0OSwLYYdNh9Vy/7vULDOUDKODXK7M38
	 87BWUy7zwAx+UQGj72r4tWNz+6amKrFm9Jlx9L34VoVlMOM6K041OkObxQyOlChCd9xUb
	 hls+OGqLWqD4nNpDeIpev+hZdKv5rsGq/nN19oXvgZbt/mrTcRLJrYbgTLJh5tnrPjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362452;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iPGC/boDLWOlkqPJwxYzQ3zFdOlwIZWNXuweX0+cEl8=;
	b=zhAmic/8H8NAvjVuKcLjWl2tJD+Azb18+FJz5W/CRshBMjlSD8JO1zaEXyOiMyyGzb5G
	 ysS+bZBRf13a4VobsWIffAAAU+RVpeJqctnWN0SaOuFs5bFJx3zXFlGAQQK0A+zvwcEXb
	 Leq8DhVjZc1IEYq2hfTBz7zqbSP46F4SD4ejI5M7MrFaIOsurCuaB5KwozNWSJ7gwAlMY
	 XCmJGSHN6PoFygGskyB77ZYt08xIa4K4y/tt8A2rikwTehHA/Jfd/zEoVE9mGXTpZMUR5
	 ZJlvNh9rNaR6Q+L62nmeDWuuvG8yaujQuCnMDYzPaXPqB8b8UfNPuRZuHfVY+xTTQJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6AjxOPX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232EB606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6AjxOPX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B156D1F000C2;
	Fri,  4 Dec 2026 05:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796362451;
	bh=iPGC/boDLWOlkqPJwxYzQ3zFdOlwIZWNXuweX0+cEl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W6AjxOPXMUF4IHNECF/4YsZelARJAJlkS5VQFDT30dTe+i9dr/zoT+PYzDigh2U9F
	 wQBCjOnsaUMMQ8AFNNNHlUBtMb7D68QMxUmgBvUwow0ss9KresObdRFT9xHK6HYatV
	 HjM9CVaB645NUl+bbYX5IQ11qda7H6Z4JuhyQ4kqPPV51GqHKBShZCEdHwaL6+DV4V
	 pVg+/LD+ohH6nmFLaWrqPRkuAxLGhGUTLDxRVSSP8EhN8kuGLv/3w+X9GSz0Cyi5gt
	 5LCRmhRSYInISYPw6YHy7COm9i4pXIuqG1f+4BqbEXsBO5lnqPGVwi6rX/rrbXFo0J
	 zloffN+ot0lEg==
Message-ID: <sashiko-outbox-249148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: check field variable references before
 removing histograms
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179634936693.931432.2335780990204797817@skku.edu>
References: <179634936693.931432.2335780990204797817@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 05:34:11 +0000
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
- [Medium] tracing: check_field_var_refs() fails to exclude sibling
  auxiliary hists
--

commit 341ded2e2cce86f2db2302bd7321ebea20e6b91e
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: check field variable references before removing histograms

This commit stores each auxiliary field-variable histogram pointer in
struct field_var_hist and checks its variables for external references,
excluding the owning target histogram, before removing a histogram trigger
or truncating a trigger file.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index d4702ad4e0036..a711bc2bf0bba 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c

[ ... ]

> @@ -977,14 +979,16 @@ static struct hist_field *find_any_var_ref(struct h=
ist_trigger_data *hist_data,
>   * Return: The VAR_REF field referencing the variable if so, NULL if not
>   */
>  static struct hist_field *find_any_var_ref(struct hist_trigger_data *his=
t_data,
> -					   unsigned int var_idx)
> +					   unsigned int var_idx,
> +					   struct hist_trigger_data *exclude)
>  {
>  	struct trace_array *tr =3D hist_data->event_file->tr;
>  	struct hist_field *found =3D NULL;
>  	struct hist_var_data *var_data;
> =20
>  	list_for_each_entry(var_data, &tr->hist_vars, list) {
> -		if (var_data->hist_data =3D=3D hist_data)
> +		if (var_data->hist_data =3D=3D hist_data ||
> +		    var_data->hist_data =3D=3D exclude)
>  			continue;
>  		found =3D find_var_ref(var_data->hist_data, hist_data, var_idx);
>  		if (found)

[ ... ]

> @@ -1026,6 +1032,21 @@ static bool check_var_refs(struct hist_trigger_dat=
a *hist_data)
>  	return found;
>  }
> =20
> +static bool check_field_var_refs(struct hist_trigger_data *hist_data)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < hist_data->n_field_var_hists; i++) {
> +		if (!hist_data->field_var_hists[i]->hist_data)
> +			continue;
> +		if (check_var_refs(hist_data->field_var_hists[i]->hist_data,
> +				   hist_data))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Can check_field_var_refs() permanently block removal of a target histogram
when one of its auxiliary field-variable histograms references a sibling
auxiliary histogram?

In a multi-parameter action such as mysynth(prio, prio+$synthetic_prio),
create_field_var_hist() creates a first auxiliary histogram defining
synthetic_prio and then a second auxiliary histogram whose expression
resolves $synthetic_prio against the first.

Because find_any_var_ref() skips only hist_data and the single exclude
pointer, the sibling reference makes removal return -EBUSY.  Neither
auxiliary histogram can be removed directly while the target references
both, leaving the triggers and synthetic event stuck until reboot.

Excluding sibling entries in hist_data->field_var_hists[] and tearing them
down in reverse order in unregister_field_var_hists() would avoid this
deadlock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179634936693.931432=
.2335780990204797817@skku.edu?part=3D1
