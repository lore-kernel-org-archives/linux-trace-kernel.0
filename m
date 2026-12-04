Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373763;
	b=lxLJ+SRJioHRpTnzXS8yMfkzwKLP5RpccBNN6f+oA+MWlgUGabwUSZxk7btmpNGmiHXl
	 PKoJjRAEyrQOu3yXR36MT5cK8VHE6UPrE20CnzU06oSRUAfG4adImsBFa+XzwQ1QB52rg
	 RWWi3Xr4NkH2OdZ1yHI2Sfg24ziF4D9j8OX+8DU3aNqDmFKFGusCvGbEFarJTtqPT4CSx
	 /AuKq1mFmw+3feISsAnFdqHIbff/fzeF93XQ3nL43lw1zbwuJMz0Q5WKeic72rLtQtKce
	 g2hQ6NUQF52d+LDTP5BX38Nf6NcPHB1QeufhZMEV+MYAoh8ePXdn65h4RYFDUiWZRlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
	b=O0NF8WbvGlJQ1Kmv/W8TpyLWcluKF6v0bGNtoONQ2wMyKgAeUbSYU6UvQ26LNrv57EPV
	 tiLYZo1Qp760IqHjGrzi/GhsHbhsQrQzSIPlzCuon7rJQ3jWHHqB1zbhDNLJfjHCbnWGD
	 RHzsUqtjZUjAgxhOIGdPpISLRtYDex53Q15lEjWOUWS5O1208h4GPvXuHQO8POol32GEX
	 J2MzW6jwKK/jBdKxLbsysvwttJl86F0Z3wQfYp+1cg1RdHKeiZq4cdVa1Tb/6RA5o9Ku9
	 BeKGGBOCGRgUWVq1Tl9Mj4X+VVJj5toHIB5ItvWKLRM2M/R0VrZ2mkQ96mboj1uU0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250F5606A695
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250F5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WDY2iCyA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so545960f8f.3
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373761; x=1796978561; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=WDY2iCyAx8M7kfPWYy2WNW0mDjVysbM/1bieFkG/FiJFYcDitDPLKw0etDgI1Fifo1
         IBLnqdyFXvaAKKBhDVIjfLBoX/PEqP8jZBMsDKqZSvsNU9PAopiqwk2kH0135PEUv5oJ
         g32fq35UWEHQ+i6fYvMFZZELvMAqa7+m3o+XzSYd6PBwd4QoB6vCK1huUEWkT4N8zqlx
         qEjc3wBq1fqOpL21llUAjXgb3BQTWXIHV98y6L06+dgTCD19/Rhu2+Gli71yYrLeeNR2
         bIu3kXWpsYpiBEUjgj1bma3Sv9MpoGGm8rRu48oE7NDOTyGxlnpbJCte9F6NKFirausM
         Id7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373761; x=1796978561;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWMTE0n2+12tUB/lUTp8+x+Rs2JpRN5zOdbYrh3FLI4=;
        b=R3lAbs8DscolxDdaxBDn35601v9iipmcw1eMQzWdpekPMo2aAh+Lz/IXNraP0ixP+m
         WFrIiVXrvGlt8UhpXTeXPFaP7oq3XQwrI4bvD6JTjQibdlykWAFbEnK4o9AeWhvTTJPC
         y9qup/6+YrZAApCmaxfHvrvlzwjBxuR6NuZutdQoBg0dHk1wBtcdFl8aJ1sjW++2ol5G
         7TDu9PkWSIMwPaNUj18VlKbTmCJyGE6N0gTKp7wFVI7E37gp/PnLqcXGj2Vv+mecR40E
         eDAF0gY3OGEJOUN4Jh5jCTf1m7+A3TkJWqY7GEYo6WUCrOnayGO7dy5aEdlwpDdnnm39
         7qJQ==
X-Forwarded-Encrypted: i=1; AL+hErGZZA6jZ45eMSw5hnPQW3JlTnrKVn5H7Nca/lqu5gP3ntbk64nkRIt7ixz4qcTFk/miW8jxEMeGL06QxXbcoMDTfJg=@vger.kernel.org
X-Gm-Message-State: APuU4Z968Ed+TDyw42yHGKSwG70hM9VGY9mS4W0wWuPfnz94KVUOjYno
	2shUWXRPEo+ZvSZjjXVbqlGZfoejXdWQK4Qzu4poEvZtADmWTQUXFRjeh/xab/4BURM=
X-Gm-Gg: AZFdTZd0QNd50WE5YmtNr4H/vnyKWMA/nK9Yo2W8Q4NHBVVnO7DKVGaKLU/qphbhhXl
	NmgMKwOfnqLXgUcd1YStMZWFmpaD/zfIJqoWQLtKns3A2aY+9aHuWAmWk5hNNmeyY4MtiXfyY2u
	lkq7t79FXpt9xuo3QiPRhOx7qjJgeIDWYiSSQ7TEwlOd6tc095AHgiGM2Vopu7tnameeKQJLzAi
	UnxhYQtKZ6XXei3m4wqZYKLbMu5eeNBbIYczaWikhUBtLfKLHLyiWW1JDFgIg0liyNgxEBOsiJw
	yK3DWB/NH/twDh74/8HvA/R13GpAj3J3dMz9l21dRFe+qMwxgDHuh0jyncqpfisGHo+2U8OXI6R
	yuv56Cqre3cajMa49Vm7sK9LcVCe+KAbyg8bYrIiZxlo66SOlMEVeiC7bHu/afyjACnq+h2WrYw
	GLqB4tDa53rxl/zgAgsXyggWXwT/IaRMg7Gc3BzpR+qtAApT124pzUiiwdgUtSjuuU6bvcMa+e3
	dIsKhHHPJMB+FJaY9gSt/pAAojwXXr2ejv6JFDk8JFxG/FO2wLrUM7JZxEOMFxSXaaetICp329U
	UOtK8YeU3YZk0oMBBKUBCgX2i9tk3vqFboqnSTzQNXHpHCMKo5WjtcmoiFHCj5VdGoA2sNxpnyb
	WnZlAo8cTdr3Ca++EIgNw8j5LbwZioGvPekgpJw==
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr21078045e9.34.1796373761495;
        Fri, 04 Dec 2026 00:42:41 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbe008d0c8sm149028095e9.6.2026.12.04.00.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:42:40 -0800 (PST)
Date: Fri, 4 Dec 2026 09:42:39 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Michael Kelley <mhklinux@outlook.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>, "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-trace-kernel@vger.kernel.org" <linux-trace-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ84yCSVTs8rdqb@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j3pyhah672jtsd7r"
Content-Disposition: inline
In-Reply-To: <MN2PR02MB6863ECE0C9CC59979692D2ECD4782@MN2PR02MB6863.namprd02.prod.outlook.com>


--j3pyhah672jtsd7r
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 08:07:28PM +0000, Michael Kelley wrote:
> From: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com> Sent: Friday, Nov=
ember 20, 2026 3:11 AM
> >=20
> > Driver overriding is useful only in a very limited set of situations
> > and then only with very few drivers that are designed to support that.
> >=20
> > Disallow matching via driver_override unless the driver explicitly
> > allows it or the safe guard is disabled using the
> > "allow_driver_override=3D1" kernel parameter.
>=20
> The "=3D1" syntax is no longer accurate.

Thanks, will be fixed in v2 that I'm preparing.

Best regards
Uwe

--j3pyhah672jtsd7r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfP0ACgkQj4D7WH0S
/k41MAf7BqAhGgboMRAyMgs+w1NXdURsxNXGRWaVAFpvgUucqnS+l8ijNS7424PB
P/Hoh480z/pMwiTyBupw67XgULruuoVsUxorHzveciR+9g2zrzW6qHbaD2R1Q4mR
6M6OGqlnkCj+9m7rGjNgEe2vp+A/plMkNCdClAJuWjONk/SqkXWdebGle6KefLZ3
oJi/Ep/Qqn1EqiVtCoUTxyBMkM++Vj3NPiPvKupThXpc1VqA3yQVs7xGTXItIbi/
g4iq786rPsPyGEx32YNkykkmoCYsr0Zx8vYMri1ns1z5tKun0oq7uN0/FWY5Is38
2txI9n1jXgLLyXDU/nhMaFJuMr1nzw==
=fVI2
-----END PGP SIGNATURE-----

--j3pyhah672jtsd7r--
