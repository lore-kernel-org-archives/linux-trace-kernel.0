Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258283;
	b=D+o/RNGa2+zA2PUvDtHzLmRyGzmyCYY9k9XYx+KNrAO7g/xi682Gdcx48hveiRR8xL/O
	 orRWWx5EZYxTrKnDJ+7JV5NT8R6sW4Ub1A6BN7ZOzQUkFBh3g8xHrQnD9Uu4V3Nffr3mb
	 Mswr7n4AqMcllYzzpy/878vo1PSmmL2EoKY8TcgOxMvClK+gtqe/Yc/mZ9IQcUt0AQERY
	 LfzR/DRLkvqoyMwlQwveb8GLJpk0Du+7nYjB3ZyNZi25XB5ehgv8Wj1F1Klq90R+ilJRp
	 lyqiHRDsAM+xv8LnH7hCCLWj6/YcbF2kilO/r0MFbqArBWIS9pkcHV9u/sBeN9QG0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258283;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=PbnoprYdzQXIN3PuB/1vy5xLhBJlzaSJDoCqXovRRxM=;
	b=c2crVc09YTSObPT5RhtLRzLcI7idSiX/fA7UE08wsrodT5oU7DNIRQhrYiUq8wEnvVWp
	 xBLiyw9amZj9fpLV1kpgLgKB/Hug0DSoG1T+UAqTzlMo/QhVM/Ogftrag6bX+CewLiiul
	 hmwHHRLZzdhjLGCmREvd25xstj02as3aqus3py+EbRppfBOq7dyNGEbqmpyWNtggNv4S/
	 63aWahWi4NzarZMxYn2X6ucMZK1Hz3OK86sSokOwPD2Ms7N67J16Grnj6AEjFwmnZtJiC
	 oUrnLcwqeRrrqH1LID6W4f57APiMg6VrS4MeX7LSN7GZ2LqkUZ90nzJ+CMR3wYs/0vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BxAjkgIW;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196FF606A327;
	Mon, 14 Dec 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BxAjkgIW
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 367C4A03BD;
	Mon, 14 Dec 2026 14:24:36 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 4153C18;
	Mon, 14 Dec 2026 14:24:34 +0000 (UTC)
Date: Mon, 14 Dec 2026 09:24:33 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Alexandra =?UTF-8?B?SMOhamtvdsOh?= <ahajkova@redhat.com>
Cc: linux-trace-kernel@vger.kernel.org, mhiramat@kernel.org,
 linux-kernel@vger.kernel.org, Andrew Burgess <aburgess@redhat.com>, Florian
 Weimer <fweimer@redhat.com>, Kevin Buettner <kevinb@redhat.com>, "Frank Ch
 . Eigler" <fche@redhat.com>
Subject: Re: [RFC PATCH] tools/tracing: Add ftrace-next GDB command
Message-ID: <20261214092433.06a6cf0e@gandalf.local.home>
In-Reply-To: <20261213184928.619969-1-ahajkova@redhat.com>
References: <20261213184928.619969-1-ahajkova@redhat.com>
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
X-Rspamd-Queue-Id: 4153C18
X-Stat-Signature: sk6bii4byubbmodiotp11ney4o17gc1z
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX183Oi0lmcDtE/TNYmwfQ2BFhhjCikgmIvI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=PbnoprYdzQXIN3PuB/1vy5xLhBJlzaSJDoCqXovRRxM=; b=BxAjkgIWlCpivJv4+20RBm0fIfZ4+I6T+7ff36qen/ZIH/M+HWAEzME2reWdYWV0aHkrS7OlK9INzCxhwKLJJkTP9/MSGnYE6MVqoU0021yDDjoo2jjCZlJbPFE9S8HzhhXOh4OceOej8Z+DVYLXL39tyyFngHJWTiNH/PSXEcg=
X-HE-Tag: 1797258274-763315
X-HE-Meta: U2FsdGVkX18qrVdN7yBowY9pS9Qsyl0OStjTeDSHwLlzJ/Zf2pxgtmL2JeZCNsSxGO2zlhshch7otekwRG0KKBCSCJdndMQNGSDD6HOVLjhNc/KLXBRtauNAJFlyB4zUgo57BYK9H9pR0DdNoZVALvieE6WCy5I/44H9J9ItGu1YxfplamRrW6TLsyDuVmemyIRHbwV3O/BYRf1JkAUUeOo8hQOdCgIOA/nJMQqdMQyKIl/YjUvdsRgUH2vq1oDjWvBqRD5sGMTmnPL0pMP5o3w6bqqoKZzsourdh51dN5iE1ejV34nDR96QaJNMS6PmawblAImaXuP5aCtWSbeC9waTZfA/DzsTtyKXmYciDA6hvxmcz36fvp/DL/Idgd20CyoNJnHDSzuszyBCIjQruQ==

On Sun, 13 Dec 2026 19:49:20 +0100
Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com> wrote:

> When debugging a userspace program in GDB, a failed system call shows
> an error but leaves its kernel execution path out of view.
>=20
> Add ftrace-next, a GDB Python command that uses the function_graph

Hmm "ftrace-next" is an unfortunate name as it is the same name as the
branch we use for the ftrace "linux-next" tree. Well, it's
"ftrace/for-next" but still very similar.

The name of the command is not really an issue, but it shouldn't be the
name of the director (more below).

> tracer to record kernel execution for the selected thread during
> GDB's next command. Report system call return values and call paths
> with matching negative returns.

Hmm, you normally run gdb as root?  This feature is only available for
those with access to the tracefs file system, which is fo privileged users.

>=20
> Use a temporary tracefs instance and remove it after capture, including
> on errors. Document setup and use through GDB's help command.
>=20
> Add an installation target supporting DESTDIR and a configurable
> GDBINIT_DIR for explicit sourcing or loading at GDB startup.
>=20
> The initial implementation supports local Linux x86-64 debugging.
>=20
> Signed-off-by: Alexandra H=C3=A1jkov=C3=A1 <ahajkova@redhat.com>
> ---
> I'm proposing an experimental GDB Python command called ftrace-next.
> GDB does not accept scripts integrating external tools into its repositor=
y,
> so I'm looking for a suitable home within the tracing tools.

Are you familiar with the C libraries libtracefs and friends?

  https://www.trace-cmd.org/Documentation/libtracefs/

We could add a feature for gdb there too. Does it have to be a python scrip=
t?

I would also be open for python hooks to libtracefs as well.

>=20
> Would tools/tracing be an appropriate home for this command?
>=20
>  tools/tracing/Makefile                   |  17 +-
>  tools/tracing/ftrace-next/ftrace-next.py | 295 +++++++++++++++++++++++
>  2 files changed, 310 insertions(+), 2 deletions(-)
>  create mode 100644 tools/tracing/ftrace-next/ftrace-next.py
>=20
> diff --git a/tools/tracing/Makefile b/tools/tracing/Makefile
> index 95e485f12d97..38efd2103221 100644
> --- a/tools/tracing/Makefile
> +++ b/tools/tracing/Makefile
> @@ -1,11 +1,18 @@
>  # SPDX-License-Identifier: GPL-2.0
>  include ../scripts/Makefile.include
> =20
> +# ftrace-next install: override GDBINIT_DIR with a directory read at GDB=
 startup.
> +# The default is a tool-owned directory for explicit sourcing. DESTDIR s=
tages
> +# installation without changing the runtime destination.
> +prefix ?=3D /usr/local
> +GDBINIT_DIR ?=3D $(prefix)/libexec/ftrace-next
> +INSTALL ?=3D install
> +
>  all: latency rtla
> =20
>  clean: latency_clean rtla_clean
> =20
> -install: latency_install rtla_install
> +install: latency_install rtla_install ftrace-next_install
> =20
>  latency:
>  	$(call descend,latency)
> @@ -25,5 +32,11 @@ rtla_install:
>  rtla_clean:
>  	$(call descend,rtla,clean)
> =20
> +ftrace-next_install:
> +	@test -n "$(GDBINIT_DIR)" || { echo "GDBINIT_DIR must not be empty" >&2=
; exit 1; }
> +	$(INSTALL) -d "$(DESTDIR)$(GDBINIT_DIR)"
> +	$(INSTALL) -m 644 ftrace-next/ftrace-next.py "$(DESTDIR)$(GDBINIT_DIR)/=
ftrace-next.py"
> +
>  .PHONY: all install clean latency latency_install latency_clean \
> -	rtla rtla_install rtla_clean
> +	rtla rtla_install rtla_clean \
> +	ftrace-next_install
> diff --git a/tools/tracing/ftrace-next/ftrace-next.py b/tools/tracing/ftr=
ace-next/ftrace-next.py
> new file mode 100644
> index 000000000000..ccf6ddafe892
> --- /dev/null
> +++ b/tools/tracing/ftrace-next/ftrace-next.py
> @@ -0,0 +1,295 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright (C) 2026 Alexandra H=C3=A1jkov=C3=A1
> +#
> +# GDB 'ftrace-next' command.
> +
> +"""Implementation of the GDB 'ftrace-next' command using the GDB Python =
API."""
> +
> +import os
> +from pathlib import Path
> +
> +import gdb
> +import uuid
> +
> +
> +def configure_trace_instance(instance, lwp):
> +    (instance / "set_ftrace_pid").write_text(f"{lwp}\n")
> +    (instance / "current_tracer").write_text("function_graph\n")
> +    (instance / "options/funcgraph-retval").write_text("1\n")
> +
> +
> +def create_trace_instance():
> +    tracing =3D Path("/sys/kernel/tracing/instances")
> +    instance =3D tracing / f"gdb-ftrace-{os.getpid()}-{uuid.uuid4().hex}"
> +
> +    instance.mkdir()
> +    try:
> +        (instance / "tracing_on").write_text("0\n")
> +    except:
> +        try:
> +            instance.rmdir()
> +        except OSError as cleanup_error:
> +            gdb.write(f"Failed to remove tracefs instance {instance} wit=
h {cleanup_error}.\n")
> +        raise
> +    return instance
> +
> +
> +def extract_call(trace, root):
> +    lines =3D []
> +    recording =3D False
> +
> +    for line in trace.splitlines():
> +        if not recording:
> +            result =3D parse_return(line)
> +            if result is not None and not is_nested_return(line):
> +                name, value =3D result
> +                if name =3D=3D root:
> +                    return line
> +
> +            if parse_entry(line) !=3D root:
> +                continue
> +            recording =3D True
> +
> +        lines.append(line)
> +
> +        result =3D parse_return(line)
> +        if result is not None and is_nested_return(line):
> +            name, value =3D result
> +            if name =3D=3D root:
> +                return "\n".join(lines)
> +
> +    raise ValueError(f"No complete call to {root} found")
> +
> +
> +def show_return_paths(trace, wanted):
> +    stack =3D []
> +
> +    for line in trace.splitlines():
> +        entry =3D parse_entry(line)
> +        if entry is not None:
> +            stack.append(entry)
> +            continue
> +
> +        result =3D parse_return(line)
> +        if result is None:
> +            continue
> +
> +        name, value =3D result
> +        nested =3D is_nested_return(line)
> +
> +        if nested:
> +            if not stack or stack[-1] !=3D name:
> +                raise ValueError(f"Unmatched return from {name}")
> +            path =3D stack.copy()
> +            stack.pop()
> +        else:
> +            path =3D stack + [name]
> +
> +        if value =3D=3D wanted:
> +            gdb.write(f"{' -> '.join(path)} returned {value}\n")
> +
> +    if stack:
> +        raise ValueError("Trace ended with unfinished calls")
> +
> +
> +def show_call_error(trace, root):
> +    call_trace =3D extract_call(trace, root)
> +    last_line =3D call_trace.splitlines()[-1]
> +    name, value =3D parse_return(last_line)
> +
> +    if value >=3D 0:
> +        gdb.write(f"{name} returned {value}; no negative return.\n")
> +        return
> +
> +    gdb.write(f"{name} returned {value}. Matching return paths:\n")
> +    show_return_paths(call_trace, value)
> +
> +
> +def trace_next(instance):
> +    tracing_on =3D instance / "tracing_on"
> +
> +    try:
> +        tracing_on.write_text("1\n")
> +        gdb.execute("next")
> +    finally:
> +        tracing_on.write_text("0\n")
> +
> +    return (instance / "trace").read_text()

Parsing the trace file is not recommended. We don't want to add an API to
the output of the trace. It does change with updates.

Also, "trace_pipe" is made for reading and consuming the data as the
"trace" file is an iterator and it's also not reliable while the trace is r=
unning.

Regardless, you really want to read the raw data from one of the:

  per_cpu/cpuX/trace_pipe_raw

files. libtracefs helps (using libtraceevent) to parse the raw data. This
is the most reliable ABI to the tracing data.

If it has to be python, we should create a python equivalent to read this
too.

Interesting project none the less.

Cheers,

-- Steve
