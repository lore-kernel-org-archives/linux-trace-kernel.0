Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742019;
	b=vaYym6R1gXTl/ZM9sxJMv0PQxtAGHtpxTenMh85HCSQIkExq6wCRSqH4JCE/gt9oG6Ro
	 aEk3AmqDwzDV/Rxzc2uXJOF6cDpTDa9Ng+uKSdP30ijSsHrVqcCsAqJWHdtiY9TVX9aw7
	 bjwrRdH+pxd+Rq2Lrl11c+7OAuO24cv5NqEA5V/uuNFODE4XLPPHJj3Q+z8gtCaRxt0Cb
	 hWcRazZrB9dheKZiDPa8ruD1vXM3l0VMTsNxgcvEguHsHYKPKyzKHaqsP65DE7FhUXGYa
	 AgQjzGRY50wDTUq6oIGdew73EQTS/jL3tMXtqG76eCm9lBzGpw+T1AYOitdInmZy0Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
	b=ru8G3qXSr90NdsQ9NeEoIJFmfdWQLMlNHvYawuxNF1A01pqE5FJROgbaQal7IVuxZW0K
	 O1D57BS9uyTwd4j3ZqJyDKMGwa+a8zdEV8boDGm+GW3eJClQXg8XijmbLu3WqzJh3bY3Q
	 2OjohEEvxXdvlNC7/9lns86h/1NlUTxfpDiYFM+NCZUQg1iZUMsMBx03uz/PttYZIvuaO
	 JGlUUtdL8OViFC/kNHZlbzxxSGOneavJ0/3SGHkAcOkT6mSgZFArEY5GiCWJ0rRvZhlnG
	 pSaSEqTPUSU5juzrRvIAWJI4feoaFqvXr/ufKLGJZaywmD79t/NkLsHCooUPIkHbLFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sciZ6fDo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72BB606A680
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72BB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sciZ6fDo
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso1222149241.0
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:00:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742018; cv=none;
        d=google.com; s=arc-20260327;
        b=shEcNSpvXKZzzZoQyfzxpLbOPUAnBvZeV3GUy4hgSceQefQm1CzU5P3Rp0Nj/cF3Ow
         oLRID2KkB8g/nVoasG6bFJ7S4vKbTV0c48qBgvYZAZjtMH/ZT926UyFzJhjji41NkBZV
         ah+AhI3nMfgS8vV/FvnGyXH4McQcGdXr4I9nWBaHxWvx5XDStnWttktWgBtWymXBvbq7
         EDmxkDkgG+OpBKfbDvRQ1VnhdfWvnjcmK3k2JZZum+rWwyZCF9LLi1/IjpSlmqA5ASw1
         0Z5Mfl/KUoHd/w55tmoW/GmkdVR7IZBOSsmfFg8FGV6ZKJE7xdRQExhR4sv2ttoHIMX7
         Va2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        fh=Tg09iwraMkEuFLzPVDvYDeCixVFYAm1aMnduxFPt+zQ=;
        b=bF1JZsw/KJDIZT5SdbFVaj85WSFJvwxWs1VAZerbEull07a+8xZuOS0V5Zd50C07bL
         rrox7rZ6icwsych9I6TR6QYzbOhvjVzJOIrAn4rLDOnC+K5YR7aPJ0RfF9lx2L6wZtPh
         FIefCeV1HwXzIllY7dc9oGdgAhGOcroarVC0Xoho2A+bbvGQFVy8Iru5+DzVoYzGcL7h
         tYTg4kUV7h8k2ogeOSwh0BsoxaHxy4/EAIUG3iB0GcJszyXxUkaeG0HKzVhcxEMLhqaq
         EonincG2URxCBB1dICElAkykumSoqMzTtiD8VjD2FTYuU50rZ3YWVqASfnB9RZ5AslSo
         gqDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742018; x=1797346818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        b=sciZ6fDokBPosuVzbiJ8p6u2YaYTJgIgrUq6l56w3ZFfkrMBNkGriyy3zMG8Z6NqM/
         rXwndtEwya+6FMI+AkfiXS6pFJ3Ns2pqfnLEBYb5aXtmADnU+41ZhITsx1PmtSXgBRi/
         /tTXgiZCmnij5JB9qCwdAC9tRgq7BEJ9Aw5rMnCd500w5gI+A/PC1prUlkXX/4haT8x+
         xD39YC28j/O+TSk89OLIZ+12kv7ycf8xujB77rticmlObrDj923hJF138FPAGJsrRYFG
         +0lkxgHoBy1wMcrUikuhWAUH2cdzDVPz/9x2kEgIooKf7lC/eXP4pQSK+mIfh6UqjoWZ
         p1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742018; x=1797346818;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTTr7O5ND4V7Ms6u0rGNkqX5XlCQyf6TJb/ZziCPG30=;
        b=AR4H1BoMC9R85XAHIF4eie8d55o8gvWjtpg+CbdG4+/8AGzJVX4c6L+lVU0pNeYXtQ
         ufrE5Rv14aVkAGrXEYps2+VKQJvUKfrepylAG4AfSWCgE2F0SYGZM7wtiawbhUxbhVw9
         ROkIOAg9PU+TgjxYMu1dc9F1ja3nHrP8/fjtLryVHgZlydv49a+sLc9DGkicB80j25D1
         ASrqh3O3lWXFffpkNnQbd+B6teNXh3n68Zb6+pGcQfCzuZzJWjFu9F43SvlYtjPw7MFp
         nu9GvLxpwPnQgGl1+qlFs3Q9M5wuY+7Ps+53aSLsk0dC/d2UIJjfC4x/7upzumILvWyE
         KbxQ==
X-Forwarded-Encrypted: i=1; AL+hErGILuruKKMOsopd8aD2opetLbjjfSgOO8o7GW2O7SlgOe41ewqJDPDg7OFZngL3sm9giXGfP1mHSZV7f14a0QcOO4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9/7POsiqX4c35gY7H5AEKlRisylLOySvNwlQqPJ8nj1YmRPt1
	cEjRK5QWo7daOOCcOavbOWB9ddyO8pJXVdjJv9BfNA5YW4Jxu9RVUmoPKvlr360/wVVWXAOvOml
	yQz8gb6KBveMME+Ensy6bF/VdvC3EgaUnyA==
X-Gm-Gg: AZFdTZc2rwMiY66iHyteGuNKMxcXcB6tucToIHZPaEgSenRD5lOaCKYPdnR69BHL3Bx
	nTYaEoVSXDN/3Nk+TwPNVXwLv1l/G9WGhGs2Im5lx3rDSxhyJpjxX9/ZCKh6fAP7DeQJJHLaM1U
	m1kKNGGRdJnUb+TsQUnzL3I6euL0vmMBZ5o8vhHatdIeWwBBctxxyi9fDtGgKBqoyL9W7Xl07Ej
	/kVkjYJlubwQ1buaIkCNMk1lFP5xPGFdSDyBhPz62g36FZBZ+NiTEL0Z30sErMl5v06M+xDRAci
	JaDnZ0H/o44oZbcp8A1RXzh5ZILkuSKc0+ty4h59c+pZJnFqGdM4A1pygOJ8jp5nPYXcTj/dKW4
	Tcpr3f2PCTTq1rAhbcmc0Lh/ZxKMOry6hcNfDPIpTElZ1WH/1XVRj5QHlk+8mnBV3lg+xbin4rc
	PM1tSfZRnSd47tIrBNoYfudgs12C5MXDoe6SKfl+WgHTtfIWQ1jAHXTIQv5gezU4D0LGIlyNLNi
	HsfSPXNA6WmE4zXd6Ifq0m2tMKeK3MEjGxzFB2hJOdB4C+dEG+lLiul3eqPt2VGQtMSz7PY
X-Received: by 2002:a05:6122:401c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f01d0e8d51mr12652738e0c.19.1796742017578; Tue, 08 Dec 2026
 07:00:17 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com>
 <9ad7345e3a5a51a572dbb35b0c8c2d452e34b71c.1796639569.git.edumucelli@gmail.com>
 <undine-1796741852166545366-9bc54e53dd81dc95@undined.local>
In-Reply-To: <undine-1796741852166545366-9bc54e53dd81dc95@undined.local>
From: Eduardo Mucelli <edumucelli@gmail.com>
Date: Tue, 8 Dec 2026 15:59:41 +0100
X-Gm-Features: Aa3M54oJ1MoIv8_WyJKopDCd9l9Tb3MChOTGmc-3v4O_G1GDv1RjHgOF548gv9Y
Message-ID: <CAK0NWSOgQoL1y9kM1fkedZCieFBS6MbjJPX2ZV2tMn9hntKRwQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] tools/bootconfig: Report stdout write failures
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

Makes sense, thanks for the clarification and feedback.

Best,

On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Mon,  7 Dec 2026 11:32:48 +0100, Eduardo Mucelli Rezende Oliveira <edu=
mucelli@gmail.com> wrote:
> > The display modes can return success even when their standard output
> > cannot be written. A small valid configuration sent to /dev/full shows
> > the same false success with compact output, -l and -C. Scripts can then
> > treat incomplete output as a usable result.
> >
> > Flush stdout before returning success from the display path and account
> > for errors reported by the stream earlier. Leave successful output
> > unchanged. Add regressions for all three display modes.
>
> I think this is too corner case. If this happen, your system is already
> full and may cause another issue. To simplify the code, Nak this.
>
> Thanks,
>
> >
> > Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> > Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> > ---
> >  tools/bootconfig/main.c             | 10 ++++++++--
> >  tools/bootconfig/test-bootconfig.sh | 13 +++++++++++++
> >  2 files changed, 21 insertions(+), 2 deletions(-)
> >
> > diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> > index c85e58fcb6b0b7..1a0ac55ba3eaca 100644
> > --- a/tools/bootconfig/main.c
> > +++ b/tools/bootconfig/main.c
> > @@ -560,7 +560,7 @@ int main(int argc, char **argv)
> >       char *apply =3D NULL;
> >       bool render_cmdline =3D false;
> >       bool delete =3D false, list =3D false;
> > -     int opt;
> > +     int opt, ret;
> >
> >       while ((opt =3D getopt(argc, argv, "hda:lC")) !=3D -1) {
> >               switch (opt) {
> > @@ -599,5 +599,11 @@ int main(int argc, char **argv)
> >       else if (delete)
> >               return delete_xbc(path);
> >
> > -     return show_xbc(path, list, render_cmdline);
> > +     ret =3D show_xbc(path, list, render_cmdline);
> > +     if (!ret && (fflush(stdout) =3D=3D EOF || ferror(stdout))) {
> > +             pr_err("Failed to write bootconfig output.\n");
> > +             return -EIO;
> > +     }
> > +
> > +     return ret;
> >  }
> > diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/tes=
t-bootconfig.sh
> > index a93a40d11d278f..05d88b20a251fc 100755
> > --- a/tools/bootconfig/test-bootconfig.sh
> > +++ b/tools/bootconfig/test-bootconfig.sh
> > @@ -280,6 +280,19 @@ for i in samples/good-* ; do
> >  done
> >
> >
> > +bootconfig_to_full() {
> > +  "$BOOTCONF" "$@" > /dev/full
> > +}
> > +
> > +if [ -c /dev/full ]; then
> > +  echo "Report errors writing bootconfig output"
> > +  printf "%s\n" "kernel.bootconfig_output_test =3D on" > "$TEMPCONF"
> > +  xfail bootconfig_to_full "$TEMPCONF"
> > +  xfail bootconfig_to_full -l "$TEMPCONF"
> > +  xfail bootconfig_to_full -C "$TEMPCONF"
> > +fi
> > +
> > +
> >  echo
> >  echo "=3D=3D=3D Summary =3D=3D=3D"
> >  echo "# of Passed: $(expr $NO - $NG - 1)"
> >
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>



--=20
Eduardo Mucelli R. Oliveira -- http://eduar.do
