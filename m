Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373877;
	b=lI7mplonuj/ElOGVUwEowkTKqU1GJGe90cS7l6DYrQtxE9WFa+JDyX5Mpg9VDrCLPB3p
	 tPbhdAVWDCpoFZbLSsqtKvE6FzfR7cEgpsnD7l+unHFDhCBXJWFfpT8r88O2S3SoISA9z
	 tWq/Sk8xx7qOCplLmst15oo/N4CVgLJia6s09/rUv1noUrU0xA9akd5MW2oM7P2WxV1po
	 Zm6RM8Q8WJOcSXoYk7wh92IqiiOUC0J+a3g+esSquUeKKJGwDh4HDo94gyfuBh9o8PRhD
	 XOCnI0s4nlE3zkK0/2woOQOp3knsZDlD6bXHHHnBw3od3cheptiBU/sc3QIvh7b9IHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
	b=yUXEh4ChNjAXq7tX7vemRrZxMhU6TEjuXHFowM3bDKOUWBgP3rzus7XZrwVNZHky+wzD
	 PpfJGaxJBozyIAvjiU/xNj8bgzZmVFw6P3taTS+N8PssDr5kycmXpKCg2YxY1clSf9QD4
	 DmeUjehOh0hlgLLwOZ9Gb8QcCHk5EewsbI8FjkPjd4ap1y8Sdq8m3X/tnOQOzBW4TuHgt
	 +mgedjoq7m6bExnYQS9VzfkKiCWOyvXhBdI5H4EAL3KvXUd1TFpvPyrQarbTqrZd42cZN
	 YDjYhPG2oxvqbj0IcCpPY6GxyfIzHvJTXjqsV9zTnk1HGUjRRZqg/q/kUtyClg8BBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="jE/rTXir";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF120606A682
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 08:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF120606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jE/rTXir
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1207972f8f.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796373871; x=1796978671; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
        b=jE/rTXir82NgKpuZE/dG+VKVq3TnqguHqJrvxXEr2Ex8DS7Wt31WAlR78o3OeXjP8g
         wh97ixtNEPRZsLaYVv/7z6BWbukN5lipRjEzhmHVTOBck5Rupm2q6Ty2MlfykVAXIzgh
         GzhTJIqt4haGdOEyKNpZiHqltPROg4SIkq552K6TLzdVNqhdhLzoaR4L534ZcdZU7IYe
         t/PkiWMOaVPs7YYbMF5LaIm6AID3jA9HoIGGGXKZE8B7/8c64Q4FwIWBdZ9ufsv5yNtW
         rGKk6ZEQKOGs+owdl1rr8ktzjSExD3oSbjHkIptSEvxXOlvXCwBiH+C1eaEkkYKDZBqW
         Teqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373871; x=1796978671;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6NGg5Qy5Gg6lk36vCGoD6wJS2mG0kZby0cBjCftpME=;
        b=DQKGZ78uSMcu2Vrw/AtNShA8bHQvJe376yoS1hIyg7ZSGlSjzsv1n5cwm/f5oHC9ct
         /smPJUnBfW34fHOJQpzkVKOVZ5+03p4jw1jqFCUJdE5N1IBz97Y9m1CW9Uhfevwdggyf
         5dxm/92jGhGSKw1BOxN2N6hDWlhKt9FLVhCY/TexCk0SxT335xNrPTWdqgzo0885SH5o
         sQaEsjCtqmpqOOlNd1/vDhAsuMJ6psJfHFAd8EFKAoSqmhIJEc2v+RPj70UyCPTW1NKs
         zy+y7lP9KJUI5IX7YGp2wR47HK6stUniNd7XyzTK1kcfKU4MxwUqQT7+tjv8GK1Gwrr1
         PEXw==
X-Forwarded-Encrypted: i=1; AL+hErEPBo4ujFFDwZvRFSPBrbK9VgpD7EE2un8qByfiCw8GMqCKGNwQg0EDtx9bP742FfPFEh+zk8xRaGohuQkvLB1wQ8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6XvS4RxR6UxOHL67slHG/0RiaTZFtaZ/JwLeftCirLtkyF0N3
	HWjrihsCnn7W+KKChf/kWi7EP6b724dNoIqDWJM7k92ZW/u+ZRygEC2fwdxVrC64YpQ=
X-Gm-Gg: AZFdTZe4mYLAGX63+Q8EIiwP+Z8iK8iF4YbeUhUC/7qX2b65+mrqq89HO1NfL0MEKaW
	CVg+FQPo3yuAoQ2nYyDxCIyJy93lJzaPTYIATtct5fZnBnC8wNFanImAujtbqBWriP4EQYYN34o
	L30FggapkERludls85MYlygbXngGgJv8MRQQlssh4GXegYbrkWW7TzvkoIJotg4zal/OOyPM0cb
	8R0Am8rzf1cDR29DjOYXpsvWXhBZotk9plQ22x5WiYVYq1yPEi0pkTV5ifBSoLFMofotUuKAg1b
	dYQwHtJH8g3FQMzu2c7zg2RdkCTVfdlMEbAu+pGdHNMz8paG5qPbqGsK7cnCabPcKwM/tH/0Abc
	F8AfHbOEseNQrFj4j7Ux5HqxTEbg4i2FMLZ7fTIobs2jqPtShL3Ol+i/ivoFR8pzCEVjAyhI3jL
	usEnYpPbl/KyZ3z4jZGY6uul2pS99wTu1zegMYz2U9WBoxKcKHLxRRP5bKc/0nDUltDQiVVqdv7
	bTWxkp7JrpD5HHWPI3qwED8rPmcKbD0n8Kpjy3jjv5zjS+aXohIDrKDSJQx4XLc8VQOVSMbpEju
	GnJRnJ+rhT+wo31/O9YAZJvtZ+ToiRyAJOhdtWB+Eqs/Nze2d4p1vXmm1vIKqvuRVFCwpaVLoaq
	0Rwmti5AzjyQCPLU=
X-Received: by 2002:a05:6000:27ce:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4d1e2bfc5cbmr1868490f8f.3.1796373871290;
        Fri, 04 Dec 2026 00:44:31 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d174fe6fc7sm4295352f8f.57.2026.12.04.00.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:44:30 -0800 (PST)
Date: Fri, 4 Dec 2026 09:44:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Bradley Morgan <bradley.morgan@linux.dev>, 
	Armin Wolf <W_Armin@gmx.de>, Masami Hiramatsu <mhiramat@kernel.org>, 
	linux-doc@vger.kernel.org, driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
Message-ID: <axJ9BQQnDju68qws@monoceros>
References: <cover.1795171088.git.u.kleine-koenig@baylibre.com>
 <f7b5c6319203d288a166e6f811c6ea07e12d5f4f.1795171088.git.u.kleine-koenig@baylibre.com>
 <20261120185909.GB1133597@ziepe.ca>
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
	protocol="application/pgp-signature"; boundary="yfam34rbw4elygdb"
Content-Disposition: inline
In-Reply-To: <20261120185909.GB1133597@ziepe.ca>


--yfam34rbw4elygdb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 01/10] driver core: Disable driver overriding by
 default
MIME-Version: 1.0

On Fri, Nov 20, 2026 at 02:59:09PM -0400, Jason Gunthorpe wrote:
> On Fri, Nov 20, 2026 at 12:11:02PM +0100, Uwe Kleine-K=F6nig wrote:
>=20
> > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Document=
ation/admin-guide/kernel-parameters.txt
> > index 8228c9acc530..ed505e362b1d 100644
> > --- a/Documentation/admin-guide/kernel-parameters.txt
> > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > @@ -424,6 +424,12 @@ Kernel parameters
> >  			do not want to use tracing_snapshot_alloc() as it needs
> >  			to be done where GFP_KERNEL allocations are allowed.
> > =20
> > +	allow_driver_override
> > +			Allow matching drivers without
> > +			.support_driver_override =3D true to devices using
> > +			driver_override. This is a dangerous operation in
> > +			general allowing root to oops the kernel.
> > +
>=20
> I feel like this is more appropriate as a lockdown level than a kernel
> command line?

Not sure what a lockdown level is, but I think a kernel parameter is
appropriate as a shortliving workaround for a driver that lacks the
required flag to be allowed to use driver_override without a taint. So
I'm keeping that mechanism.

Best regards
Uwe

--yfam34rbw4elygdb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSfWsACgkQj4D7WH0S
/k6NCgf8Cpz7JOR35137PD8kJ8ARREuHcuaCxU7n9tSDngKRcjCCGP5MftDwCyWK
t1MyWwiNTXTdhh4kykkaucZT8pUjV+h3SmJC6tnFCDOnw5Vdhi6QDAcfYYzDijNZ
OLEs/Np2gA7j/keH9mXK9hxDGc6ofkNEntbhcrBuUyHf07c8NhR9dwhG53sQomKy
3PaZWa5wkFOgk0nad2h/sCEk+FRuB2Ol87gIZ240ayhDN1KhE2L4PDEJ5Lf2iizt
IBhskyD15aXLBWA00VfP9w9Muxcj2y41NmkatRD6kDbVhrQUbc/AbaGFscnrqp/C
hNt+YQmVYi2LrpJYRfnfQD/iy8pZ+w==
=Y/k5
-----END PGP SIGNATURE-----

--yfam34rbw4elygdb--
