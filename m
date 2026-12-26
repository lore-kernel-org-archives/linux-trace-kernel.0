Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304689;
	b=euFBgW1yMVdEOmkJ4Sl8y83CfrDSG7Wd0woty7wDj2VQx/q4Yn2eT4Qd1kwozOY46bE9
	 ZsSj7MmStWfIa1DJZv9M7hyN6MSoQYsOQMBrGdhNWAiPdyMwW/vEr9tCsZvAJ+9cykd+j
	 GguQXBChuAaK+pPSWw5mtTgcJAU9zcdkX+q1SJncPVEJvTADRtMKPlOKmuvbqIcz7nUdo
	 HUiu0PB7CkDuyqoFlOvkJQgC5le/1ghrR/Guy4t7nuC2L+3ZnxLIzCDdsetAyWHezG4Gh
	 mwzDkktEnTV9tjCspfDs3QRS0C1Rr04kR8KpJqb5KWPrR/3iGasc2lHwA7miHRy93og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yf4Y48FoqvYIOHuxzqegemh75qXul/ZmSp7GrJ7s75k=;
	b=H0Yp7f6dtkUzHKly23tbJICkns5c9yfZIFXmE81Q9kIdDzZ6g45lxZ17s1YNkpNIRLJc
	 MCy2+Z1ZaPARsQcq1dSQLG8O41iSpzre1qmm/QvxZ5kQkZbtcrLolt5iUEe2ZHqd9La22
	 SFg750rXFLJucRc7zty6gkhwEnqha6Nsax4WHpn0xk6p7OQWTOot0icVEG2B2J83jxCXD
	 A5cFSX+gdn/tpU4D9MyPdUwxkaP1AzMbG2Z9Y83oH0Z3Xsa1fL1nAwytO8qB3YlwTBUVE
	 A5D7uO08IIuUZ3Xw/aUjrlReQPD1Nsu5ETz5c4OHkX158021OwiqLzUWrtL4Z9T3NbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNEL5ZVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57107606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNEL5ZVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5171F000D9;
	Sat, 26 Dec 2026 17:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304689;
	bh=Yf4Y48FoqvYIOHuxzqegemh75qXul/ZmSp7GrJ7s75k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNEL5ZVLHNF6Rhjf0OTwfIH8dPXxfjarZ3Kjg6bSZRFlxyyz7ozRwCys+Bnl5T/6D
	 sIvNlFBnUjPGi4mUg11FRewBAteng7h6j5ojVASIv0aOsgVXU0p4OAeWIsPlIEnpiX
	 S2pGeeCsKxfC2cOidb0wY0yAY9nj/9qfTr5kgXMiMGc1Blu7ntpO6h1wV1E+XxtEEb
	 YOuOXDE3GQvNW74QQAI4gSmvs3HQbAW49sfBvYNE9aH+LU4Kdn995kGHUWK/FodEx0
	 T9rubz24UdcewzymAwWWU0v0vXBZYgWlgnbgiiT+XHgV8OMHPYizEYtR7nhLeUck6K
	 cGw5hkSqmAmXw==
Message-ID: <sashiko-outbox-289106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Fix NULL deref in cond_snapshot_update()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Carlier" <devnexen@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261226165557.673095-1-devnexen@gmail.com>
References: <20261226165557.673095-1-devnexen@gmail.com>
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
Date: Sat, 26 Dec 2026 17:04:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tracing: cond_snapshot_update() guard leaves snapshot
  contract broken
--

commit 2192e0e00092998d9cc42446b4640ddba48bb157
Author: David Carlier <devnexen@gmail.com>

tracing: Fix NULL deref in cond_snapshot_update()

This commit adds a NULL check for context in cond_snapshot_update() so it
returns false instead of dereferencing a NULL pointer when invoked without
a snapshot context.

> diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events=
_hist.c
> index 33d4292b4b6f6..4f463c2cbf459 100644
> --- a/kernel/trace/trace_events_hist.c
> +++ b/kernel/trace/trace_events_hist.c
> @@ -3472,7 +3472,7 @@ static bool cond_snapshot_update(struct trace_array=
 *tr, void *cond_data)
>  	struct action_data *action;
>  	u64 track_val;
> =20
> -	if (!track_data)
> +	if (!context || !track_data)
>  		return false;
> =20
>  	action =3D track_data->action_data;

[Severity: Medium]
Does guarding only cond_snapshot_update() leave the snapshot contract
broken in kernel/trace/trace_snapshot.c?

tracing_snapshot_instance() calls tracing_snapshot_instance_cond(tr, NULL),
so update_max_tr() invokes tr->cond_snapshot->update(tr, NULL).  Since
tracing_snapshot_cond_enable() is exported, other cond_snapshot users
still get a NULL cond_data instead of one from tracing_snapshot_cond().

Returning false here also silently drops plain snapshot triggers while a
hist snapshot() action is active, because register_snapshot_trigger() does
not return -EBUSY the way tracing_snapshot_write() and
tracing_set_tracer() do.

For counted triggers (snapshot:N), event_trigger_count() decrements
data->count before the snapshot is dropped, exhausting the trigger without
taking a snapshot.  ftrace_boot_snapshot() can similarly skip the snapshot
and still log that a boot snapshot was taken.

Should this be fixed in trace_snapshot.c by distinguishing unconditional
snapshots in update_max_tr(), or by rejecting conflicting snapshot trigger
registration with -EBUSY?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226165557.6730=
95-1-devnexen@gmail.com?part=3D1
