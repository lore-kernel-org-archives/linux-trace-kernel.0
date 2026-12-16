Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434826;
	b=CFQI+SKnP2pGyZyGsmDxNy2sqSSDsU+FI3blxkosPlGyHVIjAdSQzWHqaRsrqKWCVRWr
	 QPMkuvznmVVxz+Lr2rAqCspFi4FJhJCfui0mycJI60Fb3SGsttwlw/Jys0ZoYWcKgBvHk
	 n9VUKnWJDjJaoLArzNRIKgAVsAx1uYmXP0tkzrjdgf+1OlygHL2QdL+bnzKAicpO4nt9z
	 QtDL0MyQvjJeK5pFNyt0/9WRvOx1J/kZEP3MMFBDuAajDC9hGozPmXX2OImLh0jI4G4Qe
	 39nH4Vw13lvKy88npbtXZja1Xh7Xlas57P+F5XW3URk1TsFaOhurh3yvLL6e1lByDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434826;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
	b=iBcz4B4hgxmM+S7P/WWjbR1bJpSCdfUsY85aFPVqD1/38gRCkn3M2NB+Gup46SYG/tU2
	 wrTDqBI09J70iigtvSaAjSvFYM4wT8hQ3aejWHqZov8zpaNmqIH86RscZyMdd9UPQRDpS
	 M7VnM1BNWm3jqHJQvFKMR4V5NowrnsQ3LRci6TzI9kXQJK+5uR7pxY92dB0mgdKQztkAL
	 EWHWcO67sSFViGlkoylvZ9gJbj9mafoqETsKbO1u3HWcT3FVBvkrXT3S7sDZ4vyjEx4Mw
	 DqJnbdiPP8BvI/IOQAebeIiIN0tmtEQrDxR/TmndU+K5uiYsDWhJOHbLhH36kdbCKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRVx5Cl5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE3A606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:27:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRVx5Cl5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797434824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
	b=eRVx5Cl5yDPH38UNGa9n5pKEj2otPJrmgaiFsgdWZkOyA2uFconXlWDsXuNJUUvSjUBtu2
	pZ28ITWHrVCl639fd++BRl7Iu2sONXc6lLlICqy0NQThw9w4UWfIH5RudfxuNZigUD7I88
	mWu4WcddxD+2T8zf6eMF3wSlCqQNO9g=
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-578-oLOXtTdgO2CGP04JbVYq3A-1; Wed, 16 Dec 2026 15:27:02 +0000
X-MC-Unique: oLOXtTdgO2CGP04JbVYq3A-1
X-Mimecast-MFC-AGG-ID: oLOXtTdgO2CGP04JbVYq3A_1797434821
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1333164b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:27:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434821; x=1798039621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ts0rs+3H8JIRYCd54ysB6IRx8CeYmFwo75QVdRNPRMY=;
        b=LYpp4vI5nggjroUaah98UsMDDPgVMP1G52T5h0OVDRJqG0mrEsgPy/JnUkUiOUp0L0
         qYHgOKUahbtU1FiEio+gsH+LG4p+IHzYUBtzwj/5C0f33KDGGinSBWPz9VqyTLpM1C00
         V8vuLUfQrb2LyfOczgNG+La7q2TlMkVsLyYEb6bl0EdgDXW6SjZmC38KZg0ew9Gh7z6j
         1shuOgYRfhnDZckHEVuyrRngniZkTTKJHYb+yEgsOKe0WynhdyUI4vt6DPLhTXEXd3bQ
         szCIx4uQ5BLy2FTkYs4v/bnG0bqpBHhFLtERaUJNa/ukwaL4zz84XeRqzAahFWBHtyDi
         6Y2w==
X-Forwarded-Encrypted: i=1; AL+hErHKihY3FFiqzJzH5yDEsU/Aq3braDh9WP0q/szs3ZW2OqEzQXJ/uka+/rvwzWqFW6jjM7azfaEkb3IizP8lHup+T0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFE9nfZLXiSJdbTcwBVZUDg23GQVSDeJG48QXkO4qmHUjbh5xxv
	8XtFR25myrJjqgH+gVW2wD+17R7O8OwaG6tt/SDjTs7qW0qQWYu+fzsm21yFHJHPhW0M4DfVOXm
	vDq6sdtoVFT5glZcScmBLE14T2xyCTMa1vSa73Ie0X5YX0B4Eiu4plYDADVC8FTSgWJtuRLkcqu
	+r8sfJZjyu0rc0Bi/obYymyQfZ1F9Y02eb5KpHd1MEWhANaOPQ
X-Gm-Gg: AZFdTZf8o6vLLS6qG+6CfCsrLMGpslmnQa2YjsDkarVm1wJs6QkXkM+Tz4D23oOxGxb
	dSBl1rBUnbbrQHeFOI5OUeYRdnTG6UusPQUDRVhMq6mxhf8KweJCZCDvkoFkS1vE1NzjCiJHo1K
	LHcljfevTaP7m3j7aw7hbZKowr6o+iy5Sd6OKfj5Yg0hhSvynLa5k9N1hExb8S6hq4bGTmXeG5H
	/iCSr+88hHGEKwsLsSSMBQv2A==
X-Received: by 2002:a05:6a00:1746:b0:8e1:3ccf:bc40 with SMTP id d2e1a72fcca58-8f08d3e6ed0mr2510499b3a.46.1797434821396;
        Wed, 16 Dec 2026 07:27:01 -0800 (PST)
X-Received: by 2002:a05:6a00:1746:b0:8e1:3ccf:bc40 with SMTP id
 d2e1a72fcca58-8f08d3e6ed0mr2510476b3a.46.1797434820885; Wed, 16 Dec 2026
 07:27:00 -0800 (PST)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795262546.git.chaosheng.qu.linux@gmail.com>
 <b52251473d0f5f87e7041d2d2de7a7db8319cff2.1795262546.git.chaosheng.qu.linux@gmail.com>
 <CAP4=nvTHmH9tiDa2eN+WED0jgTzCACe0GjGzxpgtfN4N_+SZ5A@mail.gmail.com> <1797343270.110852.5498857502380@163.com>
In-Reply-To: <1797343270.110852.5498857502380@163.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Wed, 16 Dec 2026 16:26:49 +0100
X-Gm-Features: Aa3M54plKuOCuxlDkYT16uITfQxYj73gJvLkaU98H8V51vVn3NRYXYR6YkWv5D0
Message-ID: <CAP4=nvQikUm9mQhLa=cZbYBOY7KNvA=8xE_Ynp=1DOP+X4FOEA@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] rtla/tests: cover cleanup on abnormal exits
To: Chaosheng Qu <quchaosheng000406@163.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-trace-kernel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: SEZb5Lr_7kSVajvVfsPgPoynlJFCreITihE5SBqFN6o_1797434821
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:01=E2=80=AFPM Chaosheng Qu <quchaosheng000406@163=
.com> wrote:
>
> Yes, that sounds better than a separate cleanup.t.  Reusing check() and
> timeout keeps one harness, and a 10 s timeout is long enough for rtla to
> install the handler in practice.
>
> One thing to keep in mind for the SIGTERM case: the instance directory is
> created before set_signals(), so a timeout that fires very early can stil=
l
> race the handler.  The /proc/<pid>/status SigCgt wait in v4 was there for
> that; with a 10 s timeout the window is small, and if it ever shows up th=
e
> fix is to wait for the handler instead of the directory.
>
> I can send a v5 of the test against your tree once the SIGTERM patch is i=
n,
> unless you would rather fold the test into your series.  I will keep the
> stop_tracing_us reset test out of it, since that belongs with your reset
> fix.
>
> Thanks,
> Chaosheng
>

Most likely I will not get to sending another pull request for the 7.5
cycle, so feel free to send the tests as a separate patchset based on
rtla-for-next [1] which has both your SIGTERM fix patch (without the
tests) and my stop tracing fix patchset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/tglozar/linux.git/log/?=
h=3Drtla-for-next

Tomas
