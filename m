Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609548;
	b=v2YB0hOoR1gYxXF5GHzERWYqpp035lHMykxqr43Oq6qu9Jcqz2qumjxCpgoFv9UE5uTk
	 +s74sXVibTPDnehStlcDD0ykv0+0+8yR761Lcs7Q3Q0/vEc76CyCC7vE1pEs84owZfDO7
	 j7cGDBKaT1HvW5n9G4YCgSeCp0GgLtPqoyw5NNW1fUyrg8WSd+SgieMx3+N5LxtNwo6tB
	 Da2rBYfAhfPtM8EGCgdg9Iz0v0CNnhunuBK+qVUXtT/pKjUh3ikpR4X0pZwCtkD82yY/l
	 WSrDRs2MoUUXWwkqdUkrQoe8Hx6Ghn0UmogiAlnRWbXjLsJXGV68S9VLdsjhtjmTHhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q5ZMzLA0js13VOXPMregGIdXeWt7Drg5IxTkNeRsWgs=;
	b=1ALiOafs+p3m+aPmal+05GfzCsJzsufjMRM/8o1RcDHd7t5JEiSPWKEJlzzUoSv0eBF1
	 BdUO9eWyC9yvoe2tHleTh/0DtvR3AWH0zaV54SzT/8Jm9BTj1IPgo8TUc5DyMaq5t1J/1
	 BodBTDaKRuzO+qf2Ycqjl9w+gKWHpxU//9HiFwyfbM876Ze9/DZq30DiobWWdtwnTzWD0
	 PLIj3Ok72B078FL/fnblyWx+30Osgno4pqpMNpRbyhsQ2fMO2vD6Bp1Cu2y7QRxfudSxi
	 vFvw+9ztr5oGCtdH3MZOep0KNkl0kcnCl8oq+zJUhoDweThp+dGapuC1vtv02bh7j4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEA5Zwa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFAA606A686;
	Wed, 30 Dec 2026 05:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEA5Zwa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB3B1F000D9;
	Wed, 30 Dec 2026 05:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609548;
	bh=q5ZMzLA0js13VOXPMregGIdXeWt7Drg5IxTkNeRsWgs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dEA5Zwa5fKe9oc8u1ftaGFVozT40Tptq5ysVVYh2TRWqHAhkBECw8KWJNHLBCq5qv
	 W/HmE9HBLnULEHJb6M4cRf2/7E0opj7OQxaDXnUMI675VrWdoehQ9432fopYKMGkVF
	 inZi6qeamN1kI+N5AjmD2W86E+jPO/bPMyS/qdQSUl1yxbKs+nzagmpDpJuy34mHUa
	 3zqp+Chv8jS2wR3eYtjwttWEyrbjl+530IB6s7NqiCbGuJ2s6sJEn2X6QqHJxv0F+8
	 7U6nudKFWGFmzbG/bs/7N17Mx2dDFFAXSIUPl+r/siqBpERvjq8Lb8ILUQkUP6s+TH
	 bHM3cRXGhenTw==
Message-ID: <sashiko-outbox-292322@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] perf probe: heap overflow in the "$vars"/"$params"
 expansion when a scope holds more than MAX_PROBE_ARGS (128) variables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junzhe Yu" <junzheyu1@gmail.com>
Cc: linux-perf-users@vger.kernel.org, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261230053811.1289-1-junzheyu1@gmail.com>
References: <20261230053811.1289-1-junzheyu1@gmail.com>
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
Date: Wed, 30 Dec 2026 05:45:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] perf probe: missing Signed-off-by trailer in commit message
- [Low] perf probe: premature max_args check in copy_variables_cb()
--

commit 4f41fe31bfd2697001bcc58f70878bc56749941e
Author: Junzhe Yu <junzheyu1@gmail.com>

> perf probe: heap overflow in the "$vars"/"$params" expansion when a scope=
 holds more than MAX_PROBE_ARGS (128) variables
>
> Hello,
>
> perf probe overflows a heap buffer while expanding the "$vars" and
> "$params" meta arguments: copy_variables_cb() appends one perf_probe_arg
> per locatable variable of the probed DWARF scope into the fixed array
> that add_probe_trace_event() allocated with
> calloc(MAX_PROBE_ARGS /* 128 */, sizeof(struct perf_probe_arg)),
> without ever comparing vf->nargs against vf->max_args
> (struct local_vars_finder carries max_args =3D MAX_PROBE_ARGS since
> 7969ec7728ba, but nothing reads it). expand_probe_args() likewise
> copies normal arguments into args[n++] without a bound check, while n
> accumulates across all earlier $vars/$params expansions. Any probed
> scope with more than 128 locatable variables -- or a definition with
> enough repeated $params arguments, each re-expanding the same formal
> parameters -- writes past the end of the 5120-byte allocation. The
> command-line arity check in parse_perf_probe_command()
> (probe-event.c, "argc - 1 > MAX_PROBE_ARGS") does not bound the
> expansion.
>
> With a perf built with libdw (the analysis path is stubbed out
> otherwise), target any binary with debuginfo:
>
>   # target: bigfunc() declares 300 locals at -O0 -g
>   gcc -O0 -g -o poc poc.c
>   perf probe -x ./poc -D 'bigfunc $vars'
>
> On an ASan build of tools/perf from c44104f3642d (v7.4-rc3-803) this
> reports:
>
>   WRITE of size 8 at 0x522000002d08 thread T0
>       #0 0x630e62179fad in copy_variables_cb util/probe-finder.c:1215
>       #1 0x630e62192a25 in die_find_child util/dwarf-aux.c:596
>       #2 0x630e6217abe4 in expand_probe_args util/probe-finder.c:1266
>       #3 0x630e6217abe4 in add_probe_trace_event util/probe-finder.c:1340
>
>     allocated by thread T0 here
>       #0 0x7b7231ba6340 in calloc ../../../../src/libsanitizer/asan/asan_=
malloc_linux.cpp:77
>       #1 0x630e6217a914 in add_probe_trace_event util/probe-finder.c:1334
>
>     0x522000002d08 is located 8 bytes after 5120-byte region [0x522000001=
900,0x522000002d00)
>
> "-D" only analyses the definition and prints it, so no probe is ever
> registered and no tracing filesystem is involved. Repeated "$params"
> trip the same write (same first frame,
> `perf probe -x ./poc -D "pfunc $params $params ..."`, 128 times, on a
> three-parameter function: 384 entries for the 128-entry array).
>
> Patch below (against tools/perf); it bounds both write sites:
>
> The second check is not redundant: a scope with exactly 128 locatable
> variables fills the array without tripping the callback check, and a
> normal argument after "$vars" would still write args[128].
>
> With the patch, the same commands fail cleanly with
> "Too many variables (> 128) in this scope." and
> "Error: Failed to add events." (-E2BIG) instead of corrupting the heap.
>
> Tested on c44104f3642d; master ec4bfec84a86 (checked 2026-12-30) has the
> identical probe-finder.c. I can send the target generator and the ASan
> log if you want them.
>
> Thanks,
> Junzhe Yu
> junzheyu1@gmail.com
>
> Fixes: 7969ec7728ba ("perf probe: Support "$vars" meta argument syntax fo=
r local variables")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required by the
Developer Certificate of Origin before it can be accepted.

> diff --git a/tools/perf/util/probe-finder.c b/tools/perf/util/probe-finde=
r.c
> index f3f9a1573502c..dbd26e6932fac 100644
> --- a/tools/perf/util/probe-finder.c
> +++ b/tools/perf/util/probe-finder.c
> @@ -1209,6 +1209,12 @@ static int copy_variables_cb(Dwarf_Die *die_mem, v=
oid *data)
>  	tag =3D dwarf_tag(die_mem);
>  	if (tag =3D=3D DW_TAG_formal_parameter ||
>  	    (tag =3D=3D DW_TAG_variable && vf->vars)) {
> +		if (vf->nargs >=3D vf->max_args) {
> +			pr_warning("Too many variables (> %d) in this scope."
> +				   "\n", vf->max_args);
> +			vf->ret =3D -E2BIG;
> +			return DIE_FIND_CB_END;
> +		}
>  		if (convert_variable_location(die_mem, vf->pf->addr,
>  					      vf->pf->fb_ops, &pf->sp_die,
>  					      pf, /*tvar=3D*/NULL) =3D=3D 0) {

[Severity: Low]
Can checking vf->nargs >=3D vf->max_args before convert_variable_location()
spuriously fail with -E2BIG on valid probes?

Only DIEs where convert_variable_location() returns 0 are stored in
vf->args[] and increment vf->nargs.  Once vf->nargs reaches 128, any
later unlocatable DIE (such as an optimized-out variable without
DW_AT_location) trips this check even though it would be skipped.

This also contradicts the commit message claim that a scope with 128
locatable variables fills the array without tripping the callback check.
Moving the check inside the convert_variable_location() =3D=3D 0 branch
avoids rejecting unlocatable DIEs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230053811.1289=
-1-junzheyu1@gmail.com?part=3D1
