Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293873;
	b=sk2FC/GXnCOu+b1HLxtsQd6G0Qy02CJxFkDNtrBoXlFY9xNBMU3VHZ2f2bFa16MsdoCt
	 IXAEg8JUEgvudE1Ko8DYfxlZ1ukO8G9+BaOXMi1wbALLD7d294kn7e6TK9cHxSYTrcbXI
	 1OJYES39K/J3WKDwuG2EkbY1s97cdQPfRWC9nS9j9TYLQ9wNZx7pY74ovUJ6z8YQxmAnR
	 qujNb9uojl6q/SAJS8TGgWqQnWf5Q5IFOgJUj/xjIKGkXh5pKDhR0kCp6E11IzHYUWUNG
	 A3VIJ3XEAJcZskbhg0eohQfz0nmmaTK4MqKQEMctv3wiJFsZvCC79KSrjrdqr1xqsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293873;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding;
	bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
	b=mCHKfX1x7Eh9kNOsn8+Y2KbrlbrtXig64FK2UhGmbXHmztOI7CnQgvnh4G36ehety2RM
	 CEH6wzmj4dCOE562Kc/KEWvwvuMGk+MVvHYWufBw1FYpZHhN+KghLY36l5gzy4DQ6MO3S
	 Jasd269C8SP/VCPEfkgC+mcBg2y9dcHfqH0BrLnJ8feFJ8RLYvfW2l3ldMF4/s6DpRRvG
	 sAJcrWwmPqIjnc5E4oudLJ4tE3pd6q7e7hJEkBHmnkobbPc9KE+OjHlNNM4Ph7p08PaWZ
	 S08d5srxn970fttSF8LzeA2bJjFNC+YOzc+oxgbKS0ZADxXYUKLZpkx6RQYihnXM5jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="C3nsg/jG";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9738D606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9738D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C3nsg/jG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293871;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
	b=C3nsg/jGA6hOcw5tn/FVG8jgtWm1MUosvg4Tq79L7Fo/huF9CnmxLom0S2W6RFqTwIZoXc
	Uqs2WGKxhVXygPOS6UMPn/oPl1d4puw9IodsRo0NIxIaUWqeOqparJkNjUO8C5x8HqHRr5
	4VJ96MtGSlah0i6PHaK40mUG7KLeBr8=
X-MC-Rep: binary re single
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-582-a_ei5zPLPRuMbbYRYWzT5g-1; Thu, 3 Dec 2026 10:31:09 +0000
X-MC-Unique: a_ei5zPLPRuMbbYRYWzT5g-1
X-Mimecast-MFC-AGG-ID: a_ei5zPLPRuMbbYRYWzT5g_1796293869
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so11193432b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:31:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293868; x=1796898668;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8V41Bq9cU+FHo/5Wa/m4P/sFh1d0yMCWOSN520uGAs=;
        b=GGoHLiL6sbUFB4xV0HePBLiEXY2bUl7RBCWU3MOGfUZmkPuDer1KdzqrQSj5WCOiie
         meW3GhJRVwhqr2UR9H9QSECMKI3c+DjBTvnRvOP7fOoVjug9Hz8CBp/tmInvP4gtG8MU
         sWtp5ot2Yl/hr537djpxz7FhJ3dcox0o1pC3hNBbPNaKKHsJTFeXdERT05JYgOIK4hXM
         uR/YWEnEP+A057/qiHiOVGNvNSxcds7JaB70RLmiHnwGdvvUg87GireFNMk7MejmClr2
         WDh+kuks7OrGfZr5p2FlqonV+MY+6ZpTa2CSM64nj7ScFsatwJvW4i9awF8h0GZujgI+
         /aYQ==
X-Gm-Message-State: APuU4Z8RuH852788MdcKuGSak95PJbnb7c5nykHWM2SGGWh9gxzGiqqt
	NUNty1ZGiCBVaFlC+qE+74zrSE+nO4R5b1UJ0wXCcOxPkicB5lXXCHenHhGZp/0PlQvCiES4C32
	J7rmzkwJWhUmYm6vL0yoKapogpwwfg7fsAYVoRO9HKctU7QYzwFt+4BGMLgbUK67bsyELTARxIt
	RWctJBXg6cFNQJnnjiWrIF0XRRxUJne57JJoJHbm8/CVOQDHIDQz7CuVLX
X-Gm-Gg: AZFdTZfpD83qvX/4Lq59RcERc1cIB7L21DsEkw1yXGrLLrc5ryc3rnJBB1svmX+8bS0
	Z2ARk/s6oKLNIQSn2EmyQDxDiaMVrqm8OI5aAi8yE/HtHCetVWdEaBNs7TK6OE6hc3USw70+Ul9
	gEEkqXas8HqayLQWFrge/PRH0G7D7Dm7B/iV7Ms3RAymp5tiqU2QiMA+vK
X-Received: by 2002:a05:6a00:2d8e:b0:8b5:c1f1:e94b with SMTP id d2e1a72fcca58-8c87d221e08mr45738545b3a.49.1796293868417;
        Thu, 03 Dec 2026 02:31:08 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:8b5:c1f1:e94b with SMTP id
 d2e1a72fcca58-8c87d221e08mr45738517b3a.49.1796293867867; Thu, 03 Dec 2026
 02:31:07 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com> <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Thu, 3 Dec 2026 11:30:56 +0100
X-Gm-Features: Aa3M54rbqMc-Hkl4pKVdPLU6ijiXp3v0cPYNI16EsU1P_oU3RvC6tVbTQhzaG6Y
Message-ID: <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] rtla/tests: cover cleanup on abnormal exits
To: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rJfhBiY6Zv__-qzWXl00bI8yNsLgI5EnSIZpmHkJy5U_1796293869
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 1:04=E2=80=AFPM Chaosheng Qu
<chaosheng.qu.linux@gmail.com> wrote:
>
> rtla creates a tracefs instance for each run and removes it on the way
> out.  Nothing verifies that, and a leaked instance only shows up as a
> confusing failure of the next run.
>
> Add a test for the paths users actually hit: SIGINT, SIGTERM, rtla's own
> -d timer, a failing --on-threshold action, and several interrupted runs
> followed by a normal one.  These need rtla running in the background
> while the test signals it, which engine.sh's check() cannot express, so
> cleanup.t drives a helper script and emits TAP itself.
>
> The instance directory is created before set_signals() runs, so the
> helper waits until /proc/<pid>/status reports SIGTERM in SigCgt before it
> signals; waiting for the directory alone races startup.
>
> The test needs root, tracefs and CONFIG_OSNOISE_TRACER, and skips when
> tracefs is not writable.
>
> Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
> ---
>  tools/tracing/rtla/tests/cleanup.t            |  70 ++++++
>  .../rtla/tests/scripts/check-cleanup.sh       | 219 ++++++++++++++++++
>  2 files changed, 289 insertions(+)
>  create mode 100644 tools/tracing/rtla/tests/cleanup.t
>  create mode 100755 tools/tracing/rtla/tests/scripts/check-cleanup.sh
>
> [cut]

engine.sh's check() already uses the timeout command, which sends a
signal to the child rtla process after a set time elapses.
set_timeout() / unset_timeout() functions set the TIMEOUT variable,
which determines the exact timeout command used by check(). An
extended function, e.g. set_timeout_signal() taking the signal as a
second argument, can be used to pass a different signal to timeout.

I suggest checking for the instance clean-up unconditionally for all
test cases in check(), to make sure all kinds of combinations clean up
the instances (this will not catch instances left over from before the
tests run, as check() cleans up instances in the beginning with
reset_osnoise()). All of the paths you mention will then be testable
using check():

- SIGINT will use set_timeout_signal().
- SIGTERM will use a run without -d/--duration and with a lower
timeout (e.g. 10s, just to make sure rtla gets to starting the
measurement).
- for rtla's own -d timer, a general test case for the -d/--duration
option, combined with a timeout slightly larger than the duration,
will now also check cleanup automatically.
- a failing --on-threshold action is covered by "... stop at failed
action" tests.
- Several interrupted runs followed by a normal one should already be
covered by reset_osnoise().

Overall, this should cover all of your cleanup cases and more, without
duplicating functionality that already exists in either the test code
or the timeout command. The only downside I can see is that relying on
the timeout might be racy, but that is unlikely in practice, and a
small price to pay for much simpler test implementation. This should
be doable in three steps / patches:

- Test instance cleanup in check() - covers cleanup in existing test cases.
- -d/--duration test.
- set_timeout_signal() implementation.
- SIGINT test using set_timeout_signal().

Does that sound reasonable?

Tomas
