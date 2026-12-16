Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440734;
	b=SK/eg7yIXztlsKApY6O3WBuzIRcE5SRAbVNOZvEFK5cGTJ2LqC+zsDY8c+0bQU9Sv0UP
	 91ORNYUuAk9l4d8qqTe2pGI3qGBBLU/Jt3Eh5IZXsotGglwkcF31oRA6/BlnuIgujo/n5
	 Q7wS8w7Az0bxjPQyfb7y1quEW6WZ9GodtHvyTUzyMoF8TettPZcWs3dBsOYBBtjcSsXbE
	 eSAcltAD+bNbah4jhHBHh0k2HMA7xexx8AjMw0FcmND34n3UP2MuG+Wg++Oqr8HtzKBv9
	 4/Rdk+WMBQWIRihihXAudc+wBw/LdJ0kcVN/LVivC8VUjPX6DyLLz2UDI9Z0sZQmoHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440734;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=IUB5bndjBT4xLKLCFz0P10CD2/chyL0+6w+RfnxqmY4=;
	b=m8tFZePVXj8KwFvdJxZ+suIPUNMrNqh36QnSAK0bDZAQ8e7Ls6QPVbQdmFPiw7NOvb7T
	 2JUdo4UUVjjHfbonjI3gBsv6UNXyDmyztlkWuHKCKynT21j5pcbBlXz2wd8T+/pJiU+5K
	 W4wOLdDFYGT/nOG8+9lq31pkkioUtQDrcuezqd5qUb6fgREXm2A9zM/eV8VUj7bz0vKYK
	 1UR8Art37As6LMDKMCC6lUy6RMsoJhMUT2v02LbQK1XK31KD5rIoG8exZCnGs8T3nAVCw
	 TcyptNJVuecw/J3SU2hu4QkWTLf2heRP//P7oY9ZFoRnzP8+A7hrmQSyusz11PhpYuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=i3q2PYgS;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA922606A334;
	Wed, 16 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA922606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=i3q2PYgS
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 51049160AB0;
	Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id BA9BB2000E;
	Wed, 16 Dec 2026 17:05:30 +0000 (UTC)
Date: Wed, 16 Dec 2026 12:05:29 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Alexandra Petlanova Hajkova <ahajkova@redhat.com>
Cc: linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
Message-ID: <20261216120529.5f92fa1a@gandalf.local.home>
In-Reply-To: <CAJVr-EOudcBqjOiBg+QRoiJdMXp2HnwW=vNQUyZzqSue5rd+VQ@mail.gmail.com>
References: <20261213184928.619969-1-ahajkova@redhat.com>
	<20261214092433.06a6cf0e@gandalf.local.home>
	<CAJVr-EOudcBqjOiBg+QRoiJdMXp2HnwW=vNQUyZzqSue5rd+VQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: kp9w5zray9fkdnncfpbwbhnugfhpt1n6
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: BA9BB2000E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+G6Regz+KZyOnfJBPHGwRfw94VP01X8do=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=IUB5bndjBT4xLKLCFz0P10CD2/chyL0+6w+RfnxqmY4=; b=i3q2PYgSh1Pu7FZnGtVc6Wzu7Guf2FyYtObDq96Ud5clV4anjwcnZDqSeN2q/mMVD6lVxMloSzdO3nRrSKXBGAPVT0qmHwhXRzXfr6OdOdEefLNByIwMHJeIS6/6RYwIlmCyTGl5tQxvDIC/p7p0tnzsOl8xCH5GppLIgQ57bpM=
X-HE-Tag: 1797440730-419974
X-HE-Meta: U2FsdGVkX19KVqWIUfJgJxSGcxmcq3hCqbuyPuyvlYVAJAFdvoomeFOJXWFTkIfLH5qb0N1zCTxRzH/ZC9y4HNJj4RyBBJk1lbU4PpHX7oMfXRsxpnkBvhC5Y1WSef9yKEPf4q4c27NvvmFP9bvpnWqiGVLTSPROXQIRPk3BMOXolxGrDJyvjW5fd8jHNpjPQBl4p6bL6TwIQDPa5EnyEM1pZG+P+UAGO70MoMh5eOgA0D+iqD5ZC+DIr3AuNCYe6CDGkYyXKb/26oC6/fLOzYBpEnMtt1C270ALBUXvwiPmCuknB1J+zbeMrucDAoge+ndJ8FpuaxWr47zj1RIOgjs/h221PWfy6ScJVOzOcSOXqLVoZpx28cnqvOUuzXlN8aZ1epKQl17driwPwKbYPBslzfHJ1dd5QIkGnAO21/T2orbwd7X2aoBF38rl5Hy5ZgFsDc2UbRvzCqhQkFsJJg==

On Wed, 16 Dec 2026 11:33:15 +0100
Alexandra Petlanova Hajkova <ahajkova@redhat.com> wrote:

> Hi Steven,
>=20
> On Mon, Dec 14, 2026 at 3:24=E2=80=AFPM Steven Rostedt <rostedt@goodmis.o=
rg> wrote:
> >
> > On Sun, 13 Dec 2026 19:49:20 +0100
> > Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com> wrote:
> > =20
> > > When debugging a userspace program in GDB, a failed system call shows
> > > an error but leaves its kernel execution path out of view.
> > >
> > > Add ftrace-next, a GDB Python command that uses the function_graph =20
> >
> > Hmm "ftrace-next" is an unfortunate name as it is the same name as the
> > branch we use for the ftrace "linux-next" tree. Well, it's
> > "ftrace/for-next" but still very similar.
> >
> > The name of the command is not really an issue, but it shouldn't be the
> > name of the director (more below). =20
>=20
>=20
> I wasn't aware of the branch name when I started working on this command.
> I have no problem changing both the directory and the command name. How
> about ftrace-syscall?

You can keep "ftrace-next" for the command and plugin if you like, but I
was more concerned about the directory name in tools:

 +++ b/tools/tracing/ftrace-next/ftrace-next.py

That should be tools/tracing/gdb/ftrace-next.py

> >
> > =20
> > > tracer to record kernel execution for the selected thread during
> > > GDB's next command. Report system call return values and call paths
> > > with matching negative returns. =20
> >
> > Hmm, you normally run gdb as root?  This feature is only available for
> > those with access to the tracefs file system, which is fo privileged us=
ers. =20
>=20
>=20
>  I don=E2=80=99t normally run GDB as root. The command=E2=80=99s help doc=
uments
> remounting tracefs with the user=E2=80=99s UID so GDB can run as a normal
> user. I realize this isn=E2=80=99t ideal either, since it grants that user
> broad tracing access. Would you recommend a different approach to
> permission setup?

It's perfectly fine to switch the UID/GID for tracefs (I do that on my
machines). But is that something the gdb community would be OK with?

I would suggest to use a group (tracing) and add users to it and allow the
group to have access. Just note that having tracing access means they can
see an awful lot of the kernel internals.

Hmm, we should make it so that they only have certain access. Perhaps with
sudo rules?

> >
> > =20
> > > I'm proposing an experimental GDB Python command called ftrace-next.
> > > GDB does not accept scripts integrating external tools into its repos=
itory,
> > > so I'm looking for a suitable home within the tracing tools. =20
> >
> > Are you familiar with the C libraries libtracefs and friends?
> >
> >   https://www.trace-cmd.org/Documentation/libtracefs/
> >
> > We could add a feature for gdb there too. Does it have to be a python s=
cript?
> >
> > I would also be open for python hooks to libtracefs as well. =20
>=20
>=20
> I haven=E2=80=99t used libtracefs before. I chose Python because it=E2=80=
=99s a
> natural choice for custom GDB commands. The tracing part doesn=E2=80=99t =
have
> to be implemented in Python. I=E2=80=99d be happy to explore Python hooks=
 to
> libtracefs and submit my command there.

That would be great!

>=20
>=20
> > > +def trace_next(instance):
> > > +    tracing_on =3D instance / "tracing_on"
> > > +
> > > +    try:
> > > +        tracing_on.write_text("1\n")
> > > +        gdb.execute("next")
> > > +    finally:
> > > +        tracing_on.write_text("0\n")
> > > +
> > > +    return (instance / "trace").read_text() =20
> >
> > Parsing the trace file is not recommended. We don't want to add an API =
to
> > the output of the trace. It does change with updates.
> >
> > Also, "trace_pipe" is made for reading and consuming the data as the
> > "trace" file is an iterator and it's also not reliable while the trace =
is running.
> >
> > Regardless, you really want to read the raw data from one of the:
> >
> >   per_cpu/cpuX/trace_pipe_raw
> >
> > files. libtracefs helps (using libtraceevent) to parse the raw data. Th=
is
> > is the most reliable ABI to the tracing data.
> >
> > If it has to be python, we should create a python equivalent to read th=
is
> > too. =20
>=20
>=20
> Thank you for the explanation. I'm going to explore reading the raw
> events through libtracefs and libtraceevent, using the Python bindings
> to keep the GDB integration in Python.
> >
> >
> > Interesting project none the less.
>=20
>=20
> Thank you for your feedback,

Thanks for doing this,

-- Steve

