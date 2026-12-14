Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222973;
	b=BNbO6Ov3mCEojAWF3WZokhf/8dEv+W8vIzmJxSOitMAcSNqaXURYKyFBHYiG1BOGqvDw
	 /MzrhvYmaNkz0WUnqkRnKadJTZh41A1YjHO8IKf1EeiKKrLNY8oZ7dgHaDSaa8jMaVb5f
	 0fFrk3W59VPWRM5Frp9eikhSHZuwV9XTIu8WYmWUUvcdfgDdeGZBcrWPhwGgjgs/3prNr
	 Keg+Qp9lDFN4NMgw5y/LA/0oqrOB4AV9QTAcGRChx2UPuANSr+NE/bftLqHbadIOP460V
	 pPjvmgi+EpaJTqhr4RAt4IqHbCoS2nD9rDiytV3JdPmiC1iHAKvhMgo03Z8kv/Yl5Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6aFybmta8YdCoMUjE1Sm4S5F1JEtfhT2f+0b5vs6EEo=;
	b=eByxmUEajJkicf3Gjsp2vTnngCTYgdcwnASgqhJMvwnJknOKf+jF2m3ZQqYMJAX/u+xz
	 pPRp27P29c9Z6VobzTc3sP+dA6LOF57z1KoMWVhBLZqnPxZFSMwRyi1mh6wCdwfsoVrnN
	 S/YAkkNK0zw7Y1NkiX6p7TvShWoBIJmm7tacnNKuwO+PS+OwakQHWkYaSGp0GiXRvy1JJ
	 XCpHQmahLBMsWPZ0uElt26Nm+gi+cBztpWCUYrrcKiA9sxhHCjw+q/jWIoM5H9Uz+r6rZ
	 o7u9LnS2eTMF9J++KECQ7lI6caSURpoSISYg0n3dwWaReymq+HtU4M/7j3bPWKKXecg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHJY5FT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC96F606A31D;
	Mon, 14 Dec 2026 04:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHJY5FT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747121F01564;
	Mon, 14 Dec 2026 04:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222973;
	bh=6aFybmta8YdCoMUjE1Sm4S5F1JEtfhT2f+0b5vs6EEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHJY5FT6sfNbfwfP1Dtl0I7szRJt+nBGgEPn1tvlGwtwG8wwknc358zllMN/FFBFJ
	 FQNaC6qmrbXDWMKSr/r67zvy3DA+ApiZ5DU2tmbSWPHtp3fXBhwhBbzkRq7ZWU5ckq
	 eEjX3G1jpyrFOebWvaeLv9gD8sve1pdq972/vfHCvRvSu9uVYihqFKZ5XYXS4Xxe6J
	 e0K38T6Obukt0jPsq/9zVH2o5dP4EqdYOGPs4mG3ToiyXF2caUZ2vh95t4o3a9hKuD
	 yj8O+hA/fUL3Y1+zVZ2Gdyp2Oi5LKlqCnMAZrDVYWPESyeUNIs/SQWyRBSTKmSPmkr
	 CG0lGOPNCJepg==
Message-ID: <sashiko-outbox-267805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] ftrace: Skip the weak function check when
 enabling a module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lawrence Lin" <deduce@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Petr Pavlu" <petr.pavlu@suse.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>
Cc: "Luis Chamberlain" <mcgrof@kernel.org>, "Daniel Gomez" <da.gomez@kernel.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Stanislaw
 Gruszka" <stf_xl@wp.pl>, "David Laight" <david.laight.linux@gmail.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Yaxiong
 Tian" <tianyaxiong@kylinos.cn>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Mitch
 Hen Chez" <mitch9654@gmail.com>, linux-modules@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
In-Reply-To: <20261212-ftrace-mod-weak-buildtime-v1-2-65531f7459df@gmail.com>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
 <20261212-ftrace-mod-weak-buildtime-v1-2-65531f7459df@gmail.com>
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
Date: Mon, 14 Dec 2026 04:36:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ftrace: skipping ftrace_mod_rec_is_valid() leaves invalid
  records enabled
- [Medium] ftrace: skipping validation exposes uninit offset read in
  lookup_ip()
- [Medium] ftrace: repeated O(R*S) symbol scans under ftrace_lock for
  stripped modules
- [Medium] ftrace: extra text_poke IPIs and tracing of stripped module
  local functions
--

commit bc4e6f9882fda97c4a63644e6d5cb5389468f289
Author: Lawrence Lin <deduce@gmail.com>

ftrace: Skip the weak function check when enabling a module

This commit skips the per-record symbol validation and sorted symbol table
allocation in ftrace_module_enable() when CONFIG_BUILDTIME_MCOUNT_MODULE_WE=
AK
is enabled.

> diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
> index 958dd7c9bc8c0..21aebc20d4ed4 100644
> --- a/kernel/trace/ftrace.c
> +++ b/kernel/trace/ftrace.c
> @@ -8157,8 +8157,10 @@ static inline bool ftrace_mod_rec_is_valid(struct =
module *mod,
> =20
>  void ftrace_module_enable(struct module *mod)
>  {
> +	/* Were the weak functions already dropped when the module was linked? =
*/
> +	bool check =3D !IS_ENABLED(CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK);
>  	struct ftrace_mod_syms *syms __free(kvfree) =3D
> -		ftrace_disabled ? NULL : ftrace_mod_syms_alloc(mod);
> +		ftrace_disabled || !check ? NULL : ftrace_mod_syms_alloc(mod);
>  	struct dyn_ftrace *rec;
>  	struct ftrace_page *pg;

[Severity: High]
Can skipping runtime validation based solely on
CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK leave invalid module records with
FTRACE_FL_DISABLED cleared?

In addition to modules stripped at install time with strip --strip-unneeded
(after scripts/mod-weak-mcount has already run), VERMAGIC_STRING does not
encode CONFIG_BUILDTIME_MCOUNT_MODULE_WEAK and there is no per-module
marker, so unprocessed external modules still carry overridden weak entries.

Even on unstripped in-tree modules, scripts/mod-weak-mcount accepts any
__mcount_loc entry in [st_value, st_value + st_size) without enforcing
FTRACE_MCOUNT_MAX_OFFSET or skipping unnamed and is_ignored_kernel_symbol()
symbols that find_kallsyms_symbol() ignores at runtime.

Clearing FTRACE_FL_DISABLED on any such record triggers WARN_ON_ONCE() in
t_show() (panicking under panic_on_warn=3D1) and ftrace_match_record(), and
lets active tracing patch invalid callsites via __ftrace_replace_code().

> @@ -8197,7 +8199,7 @@ void ftrace_module_enable(struct module *mod)
>  		cond_resched();
> =20
>  		/* Weak functions should still be ignored */
> -		if (!ftrace_mod_rec_is_valid(mod, syms, rec)) {
> +		if (check && !ftrace_mod_rec_is_valid(mod, syms, rec)) {
>  			/* Clear all other flags. Should not be enabled anyway */
>  			rec->flags =3D FTRACE_FL_DISABLED;
>  			continue;

[Severity: Medium]
Does skipping ftrace_mod_rec_is_valid() expose an uninitialized stack read
in lookup_ip() for unresolvable module records?

When a stripped static function precedes the first surviving symbol in
MOD_TEXT, clearing FTRACE_FL_DISABLED allows it to reach
ftrace_match_record() -> lookup_ip() during a filter write or
process_cached_mods():

kernel/trace/ftrace.c:lookup_ip() {
	unsigned long offset;

	kallsyms_lookup(ip, NULL, &offset, modname, str);
	if (offset > FTRACE_MCOUNT_MAX_OFFSET)
		return -1;
	return 0;
}

find_kallsyms_symbol() returns NULL without writing *offset, while
module_address_lookup() still sets *modname =3D mod->name.

When the uninitialized offset is <=3D FTRACE_MCOUNT_MAX_OFFSET (always true
under CONFIG_INIT_STACK_ALL_ZERO), lookup_ip() returns 0 with an empty name
and silently matches :mod:<modname> or wildcard filters.  Otherwise it hits
WARN_ON_ONCE() in ftrace_match_record().

[Severity: Medium]
Won't leaving stripped local-function records enabled regress filter update
latency under ftrace_lock?

Previously match_records() and ftrace_graph_set_hash() skipped those records
in O(1).  With FTRACE_FL_DISABLED cleared, every filter write runs
ftrace_match_record() -> lookup_ip() -> find_kallsyms_symbol() on each
stripped record, doing repeated O(R * S) symbol scans under ftrace_lock.

[Severity: Medium]
Will clearing FTRACE_FL_DISABLED on stripped local-function records also
cause extra text_poke IPIs and unfilterable tracing overhead?

When global tracing is active at module load (via referenced_filters()) or
later toggled via __ftrace_hash_rec_update(), skip_record() no longer
excludes these records, so all stripped local functions get queued into
smp_text_poke_batch_add().

Every TEXT_POKE_ARRAY_MAX extra records triggers smp_text_poke_batch_finish=
()
with cross-CPU broadcast IPIs while holding ftrace_lock and text_mutex.  At
runtime those stripped functions execute ftrace callbacks that cannot be
excluded via set_ftrace_notrace because lookup_ip() rejects them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-ftrace-mod=
-weak-buildtime-v1-0-65531f7459df@gmail.com?part=3D2
