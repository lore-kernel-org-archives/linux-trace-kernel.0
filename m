Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742495;
	b=Bvir0GOuSsOkXcGlIL4KOri2shBg6m7LLi65zef5WGAx3D+oFet4msceEEKe3HtrjHle
	 b8HCdTmwyX+ZCg83r4XE9i0UDAsvf4H0k0XL/fsuA3GnASMkAy1uf2kcQcAfpakKo+nQY
	 JAXsdEJWxoyxvaRdO91i1AHpKA+VtYmuI54Ouadw4/OIX8WThy0Lha/1oeoLrk2+aEOXS
	 v5pYXLu+2BJ+xS44kdu1kgT/IvJ5Z7MGsyqLChgxdoQ3CyMTtYMKEGepH9NcHJCPbZViG
	 WCkn1UvHIeyJu+4nzvALXG9tQ3iuMPDwQCdocidHqnOQESnT4KAFqfx45RRzh2ImaVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
	b=QShjkCJBAdt7fbzM3BBfszZ0hvgnX/LG0wQErRzTnPVFQp5tVx1WYfdanFtk8TK8MDk7
	 5NhixMnAq5kaPpqpnVOIFNuueuZ63RjbrTkhqgHY9r18Uw8C1Oi9e6JeA9xJs+UfT2FXQ
	 HkxS/QXJDGbsH5bx5ZJDaIIPoLgpka47N081C9+NrBA6TgQcMm9eoeBrtNbX+ODsAc01U
	 ZRo0cXM1OLbZJvqDxHetHI6Qnxidkjsp8B2xlwb0hp3SvL4/L2Kc6grCqoeVisHAEoaU2
	 4Xd9OKBQxGKFBpElWn7/ecWqtybghY3TG1RhOFkUVSEwPvjGL/60yt254UV0inwHDYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mf4H7yCF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D4F606A31D
	for <linux-trace-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D4F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mf4H7yCF
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04cf66b67so163164e0c.3
        for <linux-trace-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:08:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742494; cv=none;
        d=google.com; s=arc-20260327;
        b=SgZarurJARG00seys8yY3eSWcsJxmcM2UffRUcTwdKopF5Y5rR5WP6j6QrbBsJrY8+
         IJ8XRXmt+bYGyH5RL5WO6S8v0HXcLGfq777vDmpBW9RlIFuwZpOIogTu3idkAN6v//TF
         Wsu4PnNXqLIE9qiZ9Fzl3PDJvRh5asrgm7MQRTx56JET3E4qdn54PQqmeSwczxk2JWGC
         /bdHlwRy9Vq8CXrMfzq3ACjgJA3HZqauc+aVBj6hcmPABGdhUlMFzgKpHLnsYXzDE6/2
         X37Slq7o6C3aUCXTCdgrg9GBp2FGwWBkPLHotTSST9NmSl2JUCSPyE81KO09EnlvQICH
         /qsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        fh=k7DnesuKQNB0b4HS40QTMgoZ6zA+T2FXYXbCr2gYusc=;
        b=hvVtoC9uYb5sSzaXG4a8EOWu9DLic3bWLV9C0Xyqk9GbFFgYzCRRWSt+akUZ10Kszs
         t/VwGNt6U5wkBW5khgNCByyzbDF4MZDI1aXZDOtNr6+ixIZfMJMQttmLNnABkoTMUP8e
         ipR8Cea4TrlYm0gJ6JujIPsztI1zSrIBDWlgGWUNAXGkMj0D3/AhjIsHKA5HkhEklMnM
         s/a+Z6G2c4EYjd0NmP6k0SAJj89ZwPGaU1zHL3EdhIpd+cOBuo9kFY/jkE9xtTIDrdOe
         e709MmgSL0fC0TRUTfzmcK7w11b3DKFq9hgS7qOm/BeJvhf+P/h5wJaKwqU3lXgo7R5l
         X9fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742494; x=1797347294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        b=Mf4H7yCF5Iv94UxP1oe85qU++uf5WHqNJP63J36ryAzbCGN5p0m7hJBVyA69UczPo7
         B3xlmZLpGMeuR6Jw7tE3BAaE8eQ4Eh2BTyA3+4vw+LGmsHgt2jqQJbD6bVpnKBvy6Qrb
         l3xreT311vT9btpOWTWCuna5MGf9IqvjwTFDnv2OrjRChtHhiDWLv4S6wxB2ODa5ATUn
         MifAVThmeBu4JdArNb0B3tNq7xAhSTg1/BGWsXqHRSXT5sVQBOqiZAHTeqxb6Z+eSiI8
         3Ou384gzED8YdMXq2r7xQSLggCvIIeDobXy716DsP01EZgfZyRZ+DSInBEtJ96RWnMbk
         MWUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742494; x=1797347294;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RSNA28cnu96i9Xn+oZzp8R4Clo9XjO4+8tZik66NPE=;
        b=OaalAF5SgzrP/2KTUFYK3t7faJjNUcG6+FdYlTRZc+8kzr1+5RWU0LSlY1E3OOQyFj
         63IKMIe4FG6thPyohkb3/N0ILr1F6sOGR1eXszMrnmghndwXZoo/Fs+nURNQKPyHsHxJ
         0oC8ggqvngAt+TgNh8VqPFjL1+ZDlGShKsOh1fkPv+aM7mIipt+OoEhCuWLAr41Fg/bd
         QDuOl3fvtLec+Ffix1YsEbt5SYghGT38A8v+u9lSKmWHBZl0xMMCsJ5Paxy/QbQfkBnA
         L4OBh17VoPpeP0T/mJq/kMML8rsc2FTjuAYMkPeaJZc5gnx88zepbigDMiN4cpsFp7zZ
         RkEg==
X-Forwarded-Encrypted: i=1; AL+hErFISuC6ziDdYRWWIHChZTpGrH5fWI5o51V0Wr1JA1hV3m3WvqStiJ74CtcRIakUhK9TY3zi1MMy8dim8qCxTJBf6to=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAqlOajbn+Opcz5G1t5AIROOU3BtPG1XC1FN6IkyG0Bgjjmee+
	M4MPZIIN+nttrN3iObtaQ6VHiqh+CpqcJL36nnWgG6jLFt6iBpYTZMDXB6VVVxy/cUfoMxzRFe8
	Qbbsyth+ZNkQWD/5R1FppSzZSvQAiI6eRIQ==
X-Gm-Gg: AZFdTZccoiNPPOuBByxWn/4yORN0scFo+we3Y09fgTpBMjUxYoWD+PttacARj7IUzMS
	XtQ0ACnuh6dXmVP5saJnSt5ofH8aiwMw3ARq16CJaBpNs0nXwIsb/Q7mg/F7wT8Xl7Sq9gU6jo0
	nD8q+UkXRNp3IPCIALyHO5jJ9EMvBqn8bH4LkWH8mcNEmIbGJyuFPgg6UaC5q0UCzrESZt+U+Ov
	9+KgxmmwavqdUnDq5LfQGW7PvKYeVw9sMqiKn4qbgEqn6cAznLgAujHxeIT62vHptkNga/f3oP0
	qaWYur1YXf/8NkDkO1ZUW+zD1q3DsOWbwZ/iAhEulsEsx0ITv6enWjAvevwI+59T6tt1281vbir
	wWB18acpg4KSJZ8sqe5mWkzszJGbRVBGuPAH+ozAd3y6IoZ11+dt1squ/XDGC8XVG2btAGZC37I
	sS9DkvEqHY9NuZPK/x5/hDd9qRdUizdEBokAIyrsfQRuZr91+VMwaPHCYGczN40NF2Ntr3lG3Sm
	UO20gplFeDKu5llDZcWgI1SHwjdNHaSg5LJwcrZ0r1CrbhEAGyPCaeXv4J+YdRsr7cGG8dO
X-Received: by 2002:a05:6122:3402:b0:5eb:2a6e:d3a7 with SMTP id
 71dfb90a1353d-5f01cfade3cmr12382070e0c.12.1796742494028; Tue, 08 Dec 2026
 07:08:14 -0800 (PST)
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
 <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com>
 <undine-1796741964365578949-89ac709a399787cc@undined.local>
In-Reply-To: <undine-1796741964365578949-89ac709a399787cc@undined.local>
From: Eduardo Mucelli <edumucelli@gmail.com>
Date: Tue, 8 Dec 2026 16:07:36 +0100
X-Gm-Features: Aa3M54rsfTkWwvkmfZhvCzUR3O2JX28JVbgdsFseebZ72tlf7kDss4NPsUIVE-U
Message-ID: <CAK0NWSOnw-gtp4+YtWpfbokzdqpx+1em4cjBJ2ceEf643gX4ug@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] tools/bootconfig: Return success for -h
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Masami,

No problems, appreciate your review.

Thanks,

On Tue, Dec 8, 2026 at 3:59=E2=80=AFPM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Mon,  7 Dec 2026 11:32:49 +0100, Eduardo Mucelli Rezende Oliveira <edu=
mucelli@gmail.com> wrote:
> > An explicit request for help prints the usage text and exits with the
> > same failure status as an invalid command. Shell scripts that check
> > whether bootconfig supports -h therefore report a failure after it
> > prints help successfully.
> >
> > Advertise -h in the usage text and return success when the output is
> > written. Share the stdout check with the display modes so -h also
> > returns failure if stdout rejects the help text. Keep the existing
> > failure status for invocation errors.
> >
> > Test a successful help request, a missing operand and a help request
> > redirected to /dev/full.
> >
>
> Also, NAK. I think this is over-engineering.
>
> Thanks,
>
> > Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> > Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> > ---
> >  tools/bootconfig/main.c             | 21 ++++++++++++++++-----
> >  tools/bootconfig/test-bootconfig.sh |  5 +++++
> >  2 files changed, 21 insertions(+), 5 deletions(-)
> >
> > diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> > index 1a0ac55ba3eaca..4f736934805ce3 100644
> > --- a/tools/bootconfig/main.c
> > +++ b/tools/bootconfig/main.c
> > @@ -538,12 +538,23 @@ out_rollback:
> >       goto out;
> >  }
> >
> > +static int flush_stdout(void)
> > +{
> > +     if (fflush(stdout) =3D=3D EOF || ferror(stdout)) {
> > +             pr_err("Failed to write bootconfig output.\n");
> > +             return -EIO;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> >  static int usage(void)
> >  {
> >       printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
> >               "Or     bootconfig <CONFIG>\n"
> >               " Apply, delete or show boot config to initrd.\n"
> >               " Options:\n"
> > +             "\t\t-h : Show this help\n"
> >               "               -a <config>: Apply boot config to initrd\=
n"
> >               "               -d : Delete boot config file from initrd\=
n"
> >               "               -l : list boot config in initrd or file\n=
"
> > @@ -577,6 +588,8 @@ int main(int argc, char **argv)
> >                       render_cmdline =3D true;
> >                       break;
> >               case 'h':
> > +                     usage();
> > +                     return flush_stdout();
> >               default:
> >                       return usage();
> >               }
> > @@ -600,10 +613,8 @@ int main(int argc, char **argv)
> >               return delete_xbc(path);
> >
> >       ret =3D show_xbc(path, list, render_cmdline);
> > -     if (!ret && (fflush(stdout) =3D=3D EOF || ferror(stdout))) {
> > -             pr_err("Failed to write bootconfig output.\n");
> > -             return -EIO;
> > -     }
> > +     if (ret)
> > +             return ret;
> >
> > -     return ret;
> > +     return flush_stdout();
> >  }
> > diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/tes=
t-bootconfig.sh
> > index 05d88b20a251fc..262a379742219d 100755
> > --- a/tools/bootconfig/test-bootconfig.sh
> > +++ b/tools/bootconfig/test-bootconfig.sh
> > @@ -41,6 +41,10 @@ xfail() { # fail test command
> >    NO=3D$((NO + 1))
> >  }
> >
> > +echo "Help command test"
> > +xpass $BOOTCONF -h
> > +xfail $BOOTCONF
> > +
> >  echo "Basic command test"
> >  xpass $BOOTCONF $INITRD
> >
> > @@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
> >    xfail bootconfig_to_full "$TEMPCONF"
> >    xfail bootconfig_to_full -l "$TEMPCONF"
> >    xfail bootconfig_to_full -C "$TEMPCONF"
> > +  xfail bootconfig_to_full -h
> >  fi
> >
> >
> >
>
> --
> Masami Hiramatsu (Google) <mhiramat@kernel.org>



--=20
Eduardo Mucelli R. Oliveira -- http://eduar.do
