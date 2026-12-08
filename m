Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745465;
	b=hFyn94YIsJ66MoYep4FiWo1o5mSOkLCEw5JRtf1AgmVrduzBqaQdo/sohrnVh7Z8UhJB
	 FuXMqGcTq4cbdnFVBP7OpU1QtQmXDX7gb+OXWmVityde6PWGTr42lOFmUqljKVwzWDG6Z
	 0q8ll0A+bLCnruVBY/keTXm4SRIFN/gaQm1tyKaLYZEZz7iexEg/e17D58DXXkAH27UPN
	 xctCzhnWtP4Zg9KxnDbU/oMmreqNO2QYSF3tJwE0KGtuMHJiyK0asoiI8iEXMYrIdl6gc
	 ea7xl9Og8qNZlsfG68dyb4HWUL2t+UZ+SHuXDPL8ysy8Vsx2glRd1XCAiM8qD2BX4rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fYvbomiGtIUGcL+zkW3pKu6eLf5x2ccUx8dIWs6XIvo=;
	b=IT939/T3Q+fEibyVX+B3ipBPNQllngXmmEmZtvETk27s+2wnGh3peEbYnXoqhkm/X1fY
	 SNgx2TpsOiJwQo/rwJTzgFfsqSwuendWQ3YQ/a757YnllA1V27K8ZSpH78CKt5h6CKJ36
	 jdVaZ3IXyvN1NmSW8rPVPHyAWgsGrzu02QNNZZLDwux4kzQHcN+tJJt6veJqNAlem6iMO
	 Y+tAdvNDxE2gYcFEAj/Cp4JEuT9A6SjQpovT1ENuDmwC3genXNrcTm5RoW/4z9sgsxUC3
	 HQDSmFSKo0Ik2XrMaLTPI+ezEE2YbNHOZ2S+zE+zQ77opxIoVjWchvRMc71rnKAvbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGSlsBkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD0A606A31D;
	Tue,  8 Dec 2026 15:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGSlsBkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5D191F00936;
	Tue,  8 Dec 2026 15:57:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745464;
	bh=fYvbomiGtIUGcL+zkW3pKu6eLf5x2ccUx8dIWs6XIvo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LGSlsBkBQ1+HPCkTCff0DSQRz5nMtX0+6mSLJxeiwFCslZGgu4tNtoJJWeXQVjAHD
	 GDPFOumtHS1lq+8kt7LvtwxD91RrwBAfqBoYSddeeUZEicaAYNuGg2uypaDD489RhB
	 6tDTW9UkBioijRGz81+7oLFTeEOQNuZ+17qjfrpHFlhSdLo4PVQvm3vTbc7Nb+pNiw
	 TwHRiglKbfLhtwwisSMv4L0YNbOJTIKBRtDuGU+82PpBpG0Qu0GwGnCGkB2DGP5qGJ
	 H9vvY3FMZQGU++O1QxAo9z5bcu5yMWB8TX4xMcWWwsi5v1Pr3vSjWkZrKcbvePK1J2
	 UEGsi25IWRAjA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eduardo Mucelli <edumucelli@gmail.com>
Cc: rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] tools/bootconfig: Return success for -h
Date: Wed, 09 Dec 2026 00:57:42 +0900
Message-ID: <undine-1796745462459730769-c5e130d0e830b25b@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <CAK0NWSOnw-gtp4+YtWpfbokzdqpx+1em4cjBJ2ceEf643gX4ug@mail.gmail.com>
References: <cover.1796599025.git.edumucelli@gmail.com> <cover.1796639569.git.edumucelli@gmail.com> <075c4754f9116b96487b72f48d7df3929151550f.1796639569.git.edumucelli@gmail.com> <undine-1796741964365578949-89ac709a399787cc@undined.local> <CAK0NWSOnw-gtp4+YtWpfbokzdqpx+1em4cjBJ2ceEf643gX4ug@mail.gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Tue, 8 Dec 2026 16:07:36 +0100, Eduardo Mucelli <edumucelli@gmail.com> wrote:
> Hi Masami,
> 
> No problems, appreciate your review.

Note that other your patches looks good to me, and are picked.

Thank you!

> 
> Thanks,
> 
> On Tue, Dec 8, 2026 at 3:59 PM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
> >
> > On Mon,  7 Dec 2026 11:32:49 +0100, Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com> wrote:
> > > An explicit request for help prints the usage text and exits with the
> > > same failure status as an invalid command. Shell scripts that check
> > > whether bootconfig supports -h therefore report a failure after it
> > > prints help successfully.
> > >
> > > Advertise -h in the usage text and return success when the output is
> > > written. Share the stdout check with the display modes so -h also
> > > returns failure if stdout rejects the help text. Keep the existing
> > > failure status for invocation errors.
> > >
> > > Test a successful help request, a missing operand and a help request
> > > redirected to /dev/full.
> > >
> >
> > Also, NAK. I think this is over-engineering.
> >
> > Thanks,
> >
> > > Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
> > > Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
> > > ---
> > >  tools/bootconfig/main.c             | 21 ++++++++++++++++-----
> > >  tools/bootconfig/test-bootconfig.sh |  5 +++++
> > >  2 files changed, 21 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
> > > index 1a0ac55ba3eaca..4f736934805ce3 100644
> > > --- a/tools/bootconfig/main.c
> > > +++ b/tools/bootconfig/main.c
> > > @@ -538,12 +538,23 @@ out_rollback:
> > >       goto out;
> > >  }
> > >
> > > +static int flush_stdout(void)
> > > +{
> > > +     if (fflush(stdout) == EOF || ferror(stdout)) {
> > > +             pr_err("Failed to write bootconfig output.\n");
> > > +             return -EIO;
> > > +     }
> > > +
> > > +     return 0;
> > > +}
> > > +
> > >  static int usage(void)
> > >  {
> > >       printf("Usage: bootconfig [OPTIONS] <INITRD>\n"
> > >               "Or     bootconfig <CONFIG>\n"
> > >               " Apply, delete or show boot config to initrd.\n"
> > >               " Options:\n"
> > > +             "\t\t-h : Show this help\n"
> > >               "               -a <config>: Apply boot config to initrd\n"
> > >               "               -d : Delete boot config file from initrd\n"
> > >               "               -l : list boot config in initrd or file\n"
> > > @@ -577,6 +588,8 @@ int main(int argc, char **argv)
> > >                       render_cmdline = true;
> > >                       break;
> > >               case 'h':
> > > +                     usage();
> > > +                     return flush_stdout();
> > >               default:
> > >                       return usage();
> > >               }
> > > @@ -600,10 +613,8 @@ int main(int argc, char **argv)
> > >               return delete_xbc(path);
> > >
> > >       ret = show_xbc(path, list, render_cmdline);
> > > -     if (!ret && (fflush(stdout) == EOF || ferror(stdout))) {
> > > -             pr_err("Failed to write bootconfig output.\n");
> > > -             return -EIO;
> > > -     }
> > > +     if (ret)
> > > +             return ret;
> > >
> > > -     return ret;
> > > +     return flush_stdout();
> > >  }
> > > diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
> > > index 05d88b20a251fc..262a379742219d 100755
> > > --- a/tools/bootconfig/test-bootconfig.sh
> > > +++ b/tools/bootconfig/test-bootconfig.sh
> > > @@ -41,6 +41,10 @@ xfail() { # fail test command
> > >    NO=$((NO + 1))
> > >  }
> > >
> > > +echo "Help command test"
> > > +xpass $BOOTCONF -h
> > > +xfail $BOOTCONF
> > > +
> > >  echo "Basic command test"
> > >  xpass $BOOTCONF $INITRD
> > >
> > > @@ -290,6 +294,7 @@ if [ -c /dev/full ]; then
> > >    xfail bootconfig_to_full "$TEMPCONF"
> > >    xfail bootconfig_to_full -l "$TEMPCONF"
> > >    xfail bootconfig_to_full -C "$TEMPCONF"
> > > +  xfail bootconfig_to_full -h
> > >  fi
> > >
> > >
> > >
> >
> > --
> > Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> 
> 
> -- 
> Eduardo Mucelli R. Oliveira -- http://eduar.do
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
