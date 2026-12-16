Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382683;
	b=rW641bsqIs1HfgS3EsYkos9MgGzjr22RlDfrtlfgge0WZiNSTvQ/1afnbNMxGUnSur0C
	 8EgCgh5ukU/NKeMNOlHhjyv4jkCx9opPYPACXEk1tjjFIMIHQ74D35Z6BjbIWPK7oX9zw
	 LIohHIqVB6D3A4D0A3kNi8QaNY3HgqNbE4yyS/D+pTGOg/Um7QEF7DYLPu/Rem+BRXWE2
	 kCOyRxpG+d1s4POg++RPtNYAtd/X5Hky+Gv2U1BxVFSYjGpFklxStIwkRuS2NW0x0l/UY
	 VOE+8mJ2i+WaWTg30pzo6rJ1QmeR1iq8dIHfU5RRI6qkxIH0zq/FxReP0qmKm7o8eJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9/Ym2c5p/BWMwBxKAGBUNQ8VhJJfdokbVhFGqShTUZA=;
	b=UUiui9XaksYC1fLE5SzAidws2hv09DBuARaZKAnWlZUwmK579pYtR/ilbeUOInaLTCRS
	 F7MoN5DikDU9lhwyxgs4AuTE40/bjNcZre7+hVqrk7GTrLLMIaOGEmn7oMvcmiBnjTuq+
	 DfKTR37Z6m31RaJf/PrIckm3iru02e1R5JnL59i72yFeQwdPOOCWefNxUqB58+bCyG+Mp
	 ZSl3I7ymBTBir9sRdgWvBtz1pvtb3Jg1FjHqUb5f0sarkMuAHBuX7kNnx7rMBYP9s7S9t
	 /sCtRhCtzjDr2sPCnAN4LDsyhGl6VXxDJf1xwsJtkAd9qPpEjU+YBXW6vPz4BLQSAGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYYYwon4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBA5606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYYYwon4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B8531F00936;
	Wed, 16 Dec 2026 00:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797382683;
	bh=9/Ym2c5p/BWMwBxKAGBUNQ8VhJJfdokbVhFGqShTUZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KYYYwon43wkHaxwpWpGvKXo1ZGLBjP/CpwLVLwXvWxENxSSymAQGF0reUW+Iases8
	 EpwG5PXgXEQnrMNA5ME8O7Wz7TWwXOsiy8jDL1Qa3dtS+gF+/NIl3CAQvlceAUAXk7
	 3uRf/yCc5SSzQGg4U1QK/WfdeHC8ApNwEpS/0W64mKuYAGp5cZa67bDOm3LR8EFBP0
	 1pkmIqAcnJmj1uLMuImRvfPIkEsy3cYdUw/D1TnfMo7IEUMay2rM6mpf/F+jr29p7Q
	 biOQ9ZR3ZLH6IbZewXhfrOm2iXs8OdKHPO9ZjTKxX6fYp/9MVz+Kbc57I9Q78icLoi
	 cvgwxl7TPWalQ==
Message-ID: <sashiko-outbox-271744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/18] platform/x86/intel/ifs: Add new sysfs
 interfaces {status, details, cpus_ran}_list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ehab Ababneh" <ehab.ababneh@intel.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261216004853.429364-14-ehab.ababneh@intel.com>
References: <20261216004853.429364-1-ehab.ababneh@intel.com>
 <20261216004853.429364-14-ehab.ababneh@intel.com>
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
Date: Wed, 16 Dec 2026 00:58:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86/intel/ifs: missing ifs_sem in *_list_show()
  causes data races
- [Medium] platform/x86/intel/ifs: status_show() can observe transient
  pass status
--

commit b8f2c0b3c3c9f7b63d1c76e2fdba7af2c2efa148
Author: Jithu Joseph <jithu.joseph@intel.com>

platform/x86/intel/ifs: Add new sysfs interfaces {status, details, cpus_ran=
}_list

This commit adds three read-only sysfs attributes (status_list,
details_list, and cpus_ran_list) to report per-CPU scan results and the
tested CPU group from Intel In-Field Scan.

> diff --git a/drivers/platform/x86/intel/ifs/sysfs.c b/drivers/platform/x8=
6/intel/ifs/sysfs.c
> index 287f96bb033ea..e600e325bf0c2 100644
> --- a/drivers/platform/x86/intel/ifs/sysfs.c
> +++ b/drivers/platform/x86/intel/ifs/sysfs.c

[ ... ]

> @@ -135,6 +138,61 @@ static ssize_t image_version_show(struct device *dev,
> =20
>  static DEVICE_ATTR_RO(image_version);
> =20
> +static ssize_t status_list_show(struct device *dev, struct device_attrib=
ute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len =3D 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state =3D per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len +=3D sysfs_emit_at(buf, len, "%s%s", (len > 0) ? " " : "",
> +				     status_msg[pcpu_state->test_result]);
> +	}
> +
> +	if (!len)
> +		return sysfs_emit(buf, "none\n");
> +
> +	len +=3D sysfs_emit_at(buf, len, "\n");
> +
> +	return len;
> +}
> +
> +static DEVICE_ATTR_RO(status_list);
> +
> +static ssize_t details_list_show(struct device *dev, struct device_attri=
bute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +	struct ifs_test_output *pcpu_state;
> +	int lcpu, len =3D 0;
> +
> +	for_each_cpu(lcpu, &ifsd->grp_cpumask) {
> +		pcpu_state =3D per_cpu_ptr(ifsd->result_ptr, lcpu);
> +		len +=3D sysfs_emit_at(buf, len, "%s%#llx", (len > 0) ? " " : "",
> +				     pcpu_state->test_details);
> +	}
> +
> +	if (!len)
> +		return sysfs_emit(buf, "none\n");
> +
> +	len +=3D sysfs_emit_at(buf, len, "\n");
> +
> +	return len;
> +}
> +
> +static DEVICE_ATTR_RO(details_list);
> +
> +static ssize_t cpus_ran_list_show(struct device *dev, struct device_attr=
ibute *attr, char *buf)
> +{
> +	struct ifs_data *ifsd =3D ifs_get_data(dev);
> +
> +	if (cpumask_empty(&ifsd->grp_cpumask))
> +		return sysfs_emit(buf, "none\n");
> +
> +	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(&ifsd->grp_cpumask));
> +}
> +
> +static DEVICE_ATTR_RO(cpus_ran_list);

[Severity: Medium]
Can status_list_show(), details_list_show(), and cpus_ran_list_show() race
with run_test_store() on ifsd->grp_cpumask and ifsd->result_ptr?

run_test_store() -> do_core_test() holds ifs_sem while build_cpugroup_mask()
clears and repopulates ifsd->grp_cpumask, ifs_test_core() zeroes the per-CPU
ifs_test_output entries and runs the scan, and update_test_result() fills in
each CPU's test_result.  None of the new *_list_show() handlers take
ifs_sem:

CPU0                              CPU1
run_test_store()
  down_interruptible(&ifs_sem)
  do_core_test()
    build_cpugroup_mask()
                                  cpus_ran_list_show()
                                    cpumask_empty(&ifsd->grp_cpumask)
                                      /* returns false (old mask) */
      cpumask_clear(&ifsd->grp_cpumask)
                                    sysfs_emit(buf, "%*pbl\n", ...)
                                      <-- emits bare "\n"

Because grp_cpumask and the per-CPU results are updated non-atomically while
the scan is in flight, concurrent readers of status_list, details_list, and
cpus_ran_list can also observe torn CPU lists, mismatched entry counts, or
transient in-progress results.  Acquiring ifs_sem in these three show
handlers would serialize them against do_core_test().

>  /* global scan sysfs attributes */
>  struct attribute *plat_ifs_attrs[] =3D {
>  	&dev_attr_details.attr,
> @@ -142,6 +200,9 @@ struct attribute *plat_ifs_attrs[] =3D {
>  	&dev_attr_run_test.attr,
>  	&dev_attr_current_batch.attr,
>  	&dev_attr_image_version.attr,
> +	&dev_attr_status_list.attr,

[Severity: Medium]
Can status_show() report a false "pass" while update_test_result() is
running?

Commit "platform/x86/intel/ifs: Track and report scan results on a per-CPU
basis" changed update_test_result() to initialize ifsd->status to
SCAN_TEST_PASS before checking each CPU and logging failures, while
status_show() still reads ifsd->status without ifs_sem:

CPU0                              CPU1
do_core_test() /* holds ifs_sem */
  update_test_result()
    ifsd->status =3D SCAN_TEST_PASS
    for_each_group_scan_status()
      message_fail(...)
                                  status_show()
                                    status_msg[ifsd->status]
                                      <-- reports "pass\n"
      ifsd->status =3D SCAN_TEST_FAIL

A concurrent reader of status can observe "pass" for a failing or incomplete
scan (or "untested" when a later CPU in the group failed).  Computing the
aggregate status in a local variable in update_test_result() and holding
ifs_sem in status_show() avoids exposing intermediate states.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216004853.4293=
64-1-ehab.ababneh@intel.com?part=3D13
