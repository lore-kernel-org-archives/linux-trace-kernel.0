Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232170;
	b=QqcOENZ9XcEWBoRbK3+dy7eBTWNw8a5cGsuVvn1qBks8Mwkt8d1g08uALPSGOkXkAKkK
	 n1puf4byM9XQ9oXPogEHFGpCWeqocHDMLrdRv6MpuCOkQs0qrf4zIZdU+o/c1H7IQlBKV
	 yq9S5OAS6a2tS6F8f28e2A0uHiAC2JRE/59yPcOWFbBdxqamQtiP/shfWhgv8WSWl16ly
	 iJPLwfH2LhfQCocgu6TI8W00cGV+DBk5hLkg30Qi/vEP7CZ1XQ1PYo9AA2iw8dx33SZq9
	 d6OpKXc37bLYoJBXrgCwb1EyaxXE7TQRSj3LcKVh/zYF1Fev4SqqQdIuF9DlS2Ti4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232170;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=XlXd2VFy0Q3uqfFH1rGexNQTeP5PWp1hagCKXPtw+OR6GTlyWI04lvJQC8PVHfwXjmzd
	 f3Ri7Z+pyjUEQANEwn924koqDEQI84bTPnuGM6yGUHNmNJn9EviqnuW5cae0fvnWSJmQ+
	 VMV/6pgYjtPR+ly/P6gVXiHgXLPtJMz6gFytfmU5fu+3i90G7pgDBxmffoAnZFMDEKqp6
	 hvlUd1yDVw1DgfnizdThDhCoXJUaXKCnmXoyXgNG1kRaxuaRzcuoixoNiEJwKEyBvF+QC
	 lv+rqdA5kxFOqLaB0GvCnGeKBIbIg/MKP468D2C16gBks/2YTz8xUngQ2Cb2FE7eocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PdL2Yqy2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82887606A32C
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82887606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PdL2Yqy2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796232168;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
	b=PdL2Yqy2OeuqT6hNEag5WyDK/HPh0hRGw+uTbl1clJxk/0CpqQZWw+S+sB2X9iTFriGrb3
	zvWxzFRTQG/N36tfqigPRu/bgAZn7rtUG0ppmVxrqzOY1e8JF5vFdeVbARzAszA3cj6RJU
	1PEp0K/uROWf/BR+wUN2etzC7scQQTc=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-614-imod7_QfPnawP5zTm-phkg-1; Wed, 2 Dec 2026 17:22:46 +0000
X-MC-Unique: imod7_QfPnawP5zTm-phkg-1
X-Mimecast-MFC-AGG-ID: imod7_QfPnawP5zTm-phkg_1796232165
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso231435e9.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:22:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232165; x=1796836965;
        h=content-type:mime-version:user-agent:message-id:date:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=POn+ff0Tjgafu9Oh650dVaXeS9p6DAS//2DVI9WogNk=;
        b=chZNRbAWqL3GrEbZNlUIulv3sEo6++o/IKJ0ZJP5AZgac/Mk54EHEEYpl38PQlJ0to
         ezLjYKHPwDzOZuhbwqAonsh2YXws0huyh2s1hppKDiIga/d0dQYAXi0ha+ZMThng8I5v
         YgzTOTNTDOHLliqp7//BJOFb0OdcccsCk7VzByj/0ggH8SIjTOOL7fFBB/tUCNDaYfPI
         h4htV3pzVCG4V3Ej7fOZe5sw6OPGMhUgG/OL1A5KR3tm9LqNTvDPDP/KFj8iLSx3V+B3
         LkRDteOgjv7VOecWVBu0HusNpxB6sxXwhxtGGcRSYK88evqhY2ZMZDhM39HHJlxirK93
         hHog==
X-Gm-Message-State: APuU4Z8QbgOvkZ9pZUxYBumRdDZ0N0hHyo+vjQ3exsfEAiCSEbrqjZ0m
	FhoVqdmP5U0q4F+MvzsfwbSbYi8ohElxNIJZhtgb9x/vMI8KYWUKb1j6jaTZ9lUl/jV3h+0J/Nm
	FJ10KKFt67W+NpxMKGigvjXn+heh5/dHNX4hm6v8jYFz7wGbUBsbrKZp1W3n8YVjdef3Pl6mNSA
	==
X-Gm-Gg: AZFdTZcdeMEIw+q8vJzZ0gUUIiLxxmSEmoOoExvQBaDDWmaqHb/FKvQYVAuqtRtZ528
	o30PyYk+QDwtP1GkyLVoc36US9FnIslXje3HpEuVkpwkMLQfGpWwo4BemAPBRPSTTJWWvwjCo9v
	I7QN6RoLJ3W/yKDwh4d/ixw+qYleDDXWZHUQ+1dainR56FAS48HpJ5CqcHICyiUsDlKXmvwQ25v
	AiZ6LQLM7cMPtlRS3iTrQYl03WWY3kqkLQW3x8bBP9vcPdJzISlIOsHD9y4qzD0VeSf2R+r4tUB
	fV75VtccTRX84nxXQiG6JIU9RDUJrhV1tpaxuMNRc7xptVe64NbcZ4iIu1gxZmLl4MzRAnaRfrD
	fEEVsEmyFO2h6gSfo+MwKJrZoiqrvNprfBqbbUlEBtFSw/nF19MDD4hkcrQdk5H/Y7qv4+z/m53
	rouJc=
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645625e9.14.1796232164772;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr32645175e9.14.1796232164403;
        Wed, 02 Dec 2026 09:22:44 -0800 (PST)
Received: from aconole-thinkpadt14gen4.rmtusnh.csb ([216.212.39.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm1646865e9.13.2026.12.02.09.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:22:43 -0800 (PST)
From: Aaron Conole <aconole@redhat.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-trace-kernel@vger.kernel.org,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  Steven Rostedt <rostedt@goodmis.org>,  Masami
 Hiramatsu <mhiramat@kernel.org>,  Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>,  Ilya Maximets <i.maximets@ovn.org>,
  Matthieu Baerts <matttbe@kernel.org>,  Eelco Chaudron
 <echaudro@redhat.com>,  dev@openvswitch.org,  Adrian Moreno
 <amorenoz@redhat.com>,  Antoine Tenart <atenart@kernel.org>,  Johannes
 Berg <johannes.berg@intel.com>
Subject: Re: [PATCH v8 3/4] net: dropreason: use new __print_sym() in tracing
In-Reply-To: <20261119155133.355849-9-johannes@sipsolutions.net> (Johannes
	Berg's message of "Thu, 19 Nov 2026 16:48:43 +0100")
References: <20261119155133.355849-6-johannes@sipsolutions.net>
	<20261119155133.355849-9-johannes@sipsolutions.net>
Date: Wed, 02 Dec 2026 12:22:40 -0500
Message-ID: <f7to6b3y4v3.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ce1iU-EKNnB86ZU6Ey908fT8Sri-BTOFBaBBgvTUKKM_1796232165
X-Mimecast-Originator: redhat.com
Content-Type: text/plain

Johannes Berg <johannes@sipsolutions.net> writes:

> From: Johannes Berg <johannes.berg@intel.com>
>
> The __print_symbolic() could only ever print the core
> drop reasons, since that's the way the infrastructure
> works. Now that we have __print_sym() with all the
> advantages mentioned in that commit, convert to that
> and get all the drop reasons from all subsystems. As
> we already have a list of them, that's really easy.
>
> This is a little bit of .text (~100 bytes in my build)
> and saves a lot of .data (~17k).
>
> Signed-off-by: Johannes Berg <johannes.berg@intel.com>
> ---

For the OVS testsuite part:

Reviewed-by: Aaron Conole <aconole@redhat.com>
