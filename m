Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217018;
	b=bwtMNvv9YTh7zUkQ1Pblz4E5q/4pj1VyNDclZW+cWdMzKMRYWJEk+Pv53BtbvJcyq0+e
	 BH997Uft8osM12Dg4FWCrH+Dc2TU8DLXWx4MpSN1sENcO4/ghnmR7WGAh/nFNm+AW7a7D
	 9tUN+xRN1kroJt5AWXzv8opyvBhlhgFqbXgJ5z7rjhAUg6DiFHZNiPc7TDfA/XYHlHTLJ
	 IUu1kXIOnotDc6dX0Jrs4QsdFNABUvDDiWsBDu8mFb2h+SOfc+5nMOwXoJwkjcvvfLmA7
	 UDH29bFpAi/KinSAHYedMVolK+t7skfagL+iOPzKPVtdPrUjZOBejeODrbLazSGH0Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NXgccnEaqmqxu0GAQEK9Ck9+df8wvygsCvUhc1xxWDI=;
	b=sYcFxd0SZEunvI2kDJ4Ees+WsCMdv/U0DvRPFKNn2W8q9C1yzatlcdUZqgBMwOtla4/i
	 Osgcsl//zAglt4ztx+wdG84PDkmN/SA2Mx2oWQyb00fByb6ad6+aoUBtkOWQ7LHSFMfTf
	 0EQ7VM3kF26+KCKxFs5pQwOW/j5FPvgzOiuleCfdiD2vn7XEQ8qg5fQHtFbedRiB9lX28
	 1wtcv4bq5h3bUTn6TJr07Qeh9FCjgGEw8P6/xdMoiZDz0CBaiTW4t/FNCIl/LJsxm9Uir
	 l7pUWLWdmMDjJKg1AdEb1oCwslehHnQYYWzehk3fhiCCTjLBDlNqGhMuQpxgtH7jwPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTnkQ4o3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3441C606A32D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oTnkQ4o3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98BE1F00936;
	Mon, 14 Dec 2026 02:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217017;
	bh=NXgccnEaqmqxu0GAQEK9Ck9+df8wvygsCvUhc1xxWDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oTnkQ4o3AmnCInKiswhVSY11dfMIJFayGLz4nNcUVngiRZUVTZGLoeyLRt9cXATyo
	 prtfseEfi/eqzfvlAf3u/fh3TK+pxqFhkG3S7dpnqxELS5WzL+Tqhwt7UE+eCXDoTo
	 UYV4ycZcdoZKJoKn27s4PELuhyX2XRhixz9kwU7l+btXbhaqZYNV6WLdZpyytz0Crv
	 IbUjCVdbbKKZnOPjXbS3EN4A8yc4G9dd7fONmNO7a/2W9OggqJfm8Th9in1i+hDdzl
	 uKiLDETnsearmON3bSWSW7vTVGQQ1sNysbfuF0f00rqg0s5uWdZ0/WrBXUEj/xRvLl
	 Qyglsvljiy/2g==
Message-ID: <sashiko-outbox-267711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] tools/rv: Parse the mixed enable state of
 containers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009CD286453BD7F1660DAA1B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 02:56:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tools/rv: ikm_run_monitor() treats RV_MON_MIXED and errors as
  already enabled
--

commit d606d4e1c7f5aa4b5faeedf861552f059de5e8f6
Author: Wei Li <liwei391@huawei.com>

tools/rv: Parse the mixed enable state of containers

This commit updates __ikm_read_enable() to parse the "X" state reported by
containers with mixed child enable states, and updates 'rv list' to display
them as [MIX].

> diff --git a/tools/verification/rv/src/in_kernel.c b/tools/verification/r=
v/src/in_kernel.c
> index e6dea4040f8f4..2c54a9a5c03b6 100644
> --- a/tools/verification/rv/src/in_kernel.c
> +++ b/tools/verification/rv/src/in_kernel.c
> @@ -24,26 +24,52 @@ static int config_trace;
>  static char *config_initial_reactor;
>  static char *config_reactor;
> =20
> +/*
> + * Monitor state. A plain monitor is either disabled or enabled. A conta=
iner
> + * monitor tracks its children, may be mixed if only some are.
> + */
> +enum rv_monitor_state {
> +	RV_MON_DISABLED		=3D 0,
> +	RV_MON_ENABLED		=3D 1,
> +	RV_MON_MIXED		=3D 2,
> +};
> +
>  /*
>   * __ikm_read_enable - reads monitor's enable status
>   *
>   * __does not log errors.
>   *
> - * Returns the current status, or -1 if the monitor does not exist,
> + * Returns enum rv_monitor_state, or -1 if the monitor does not exist,
>   * __hence not logging errors.
>   */
>  static int __ikm_read_enable(char *monitor_name)
>  {
>  	char path[MAX_PATH];
> -	long long enabled;
> -	int retval;
> +	char *buffer;
> +	int enabled;
> =20
>  	snprintf(path, MAX_PATH, "rv/monitors/%s/enable", monitor_name);
> =20
> -	retval =3D tracefs_instance_file_read_number(NULL, path, &enabled);
> -	if (retval < 0)
> +	buffer =3D tracefs_instance_file_read(NULL, path, NULL);
> +	if (!buffer)
>  		return -1;
> =20
> +	switch (buffer[0]) {
> +	case '0':
> +		enabled =3D RV_MON_DISABLED;
> +		break;
> +	case '1':
> +		enabled =3D RV_MON_ENABLED;
> +		break;
> +	case 'X':
> +		enabled =3D RV_MON_MIXED;
> +		break;
> +	default:
> +		enabled =3D -1;
> +	}
> +
> +	free(buffer);
> +
>  	return enabled;
>  }

[Severity: Medium]
Does 'rv mon' still fail with the spurious "already enabled" error on a
mixed container?

ikm_run_monitor() was not updated for the new return values of
__ikm_read_enable():

tools/verification/rv/src/in_kernel.c:ikm_run_monitor() {
    ...
	retval =3D __ikm_read_enable(full_name);
	if (retval) {
		err_msg("ikm: monitor %s (in-kernel) is already enabled\n", nested_name);
		return -1;
	}
    ...
}

Because RV_MON_MIXED is 2 (non-zero), if (retval) still triggers and
aborts starting the container, contradicting the commit message.  A read
or parse error returning -1 also still falls into this branch instead of
being handled separately.

Note that if starting a mixed container is allowed, ikm_disable(full_name)
on exit invokes rv_disable_container() and disables all child monitors,
including ones that were already enabled.  If mixed containers should be
rejected instead, report a distinct error and update the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093467AB=
AEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D5
