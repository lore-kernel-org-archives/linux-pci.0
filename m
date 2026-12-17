Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496353;
	b=MlIfU3QMLcEwXmyjujMawMZIlJDeUjB76c2xHrs24I2EPhvrOPgH8l9lxBR7jZGdGU5v
	 OItUSyBVdLDbwQV7I1ISnNk59gqS0DBo46GdsjjeCxDfzOlYdul6wzb/St+VOKaYIKJOa
	 ddEnMk9s9E7TXZOS5XN8nIhjZuxlbEclf2lz/RYVlwOI+MiQcgn2qfKjVMdfvPsPNFour
	 zF0FJcijdV2Atd8lVDmmweM+Ckq+OM6wUyzL0n/NPhD9KIve3zdQ4RuyDkmZGzUUeY+b2
	 MQs6Apxdvb+835K2wVwGjhnbf2faPCgaajuAsSTksTcR1I/AG1ECVod7y3i8VAl40AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7luGQVUeUJW8GDPfV4TtNgsGO5ezsNZBxwsmLabbeNM=;
	b=adpd2u/5rxkfaYeAeP6KaUGVYw4PN6acO+0PJ8nmN1RC/M5RZegGbnB4uNypf+oIoPvP
	 ZzztZ1/YzCCsHuPXUNGOk/TRShJGL1q1Lg7OZA8EzMd90JlDLGbpRvrM5B2Fo+iykvbMr
	 Qdi/sPJVY+UsRFdPhXSUC9IZMSQQIIN4s42GJ5T2WUighrGdmPgMLTrXcpAMplLN9w9Qe
	 U6CMQkQ/YPUBOAiViJ4ZrboZXPXV3nkD7vE8XZsMa1peM9eqWeZENCmq+GW6yrMQlQ02A
	 tpABLb8xISzjU17ElcVowizpFmLrbB0d9VBfhzEthU+rV7LQB8HgavHbIowE6uyNeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM4vW5ly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270B9606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 08:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM4vW5ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF861F00936;
	Thu, 17 Dec 2026 08:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496352;
	bh=7luGQVUeUJW8GDPfV4TtNgsGO5ezsNZBxwsmLabbeNM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KM4vW5lyVdVI5QEepK2061ToAzFBSd0ZEjzf+Taw8an/JfkRryA+lgczMdq0Gfmcv
	 SBgNqxIz4zGoIKzTSgA6k/MJEPBm9OP459i7WGS73nEa2KuFgObRpnvCZMcMvjN2Gm
	 hckHTCj89JHjoR/I0zxieojSh3/0l4PbuxSqXpFHLtMBtShW/SM6lpf67+SuIkxQEm
	 +Xw0Bol5Z4yV12LRtUrJUA+EPTIxrTYiN0wv9RNAWzIM9u0npq8rGXKDBUuSo5T/T4
	 GuGkDxAx5LO9DTW3vMevdNe5R22NCQoq8XIzfsi5fJgR3tHmuBuxDfVtEHdcjp8Voo
	 cehPubpxybUVQ==
Message-ID: <sashiko-outbox-274782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: shpchp: Fix poll timer teardown and cleanup
 ordering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
References: <20261214055035.643728-1-runyu.xiao@seu.edu.cn>
 <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:32:32 +0000

> When shpchp is loaded with shpchp_poll_mode=3D1, int_poll_timeout()
> calls shpc_isr(0, ctrl) and unconditionally rearms ctrl->poll_timer via
> start_int_poll_timer() -> add_timer(). However, shpchp_release_ctlr()
> cancels the timer with asynchronous timer_delete(), which neither waits
> for an in-flight callback on another CPU nor prevents rearming before
> iounmap(ctrl->creg) and kfree(ctrl) in shpc_remove() and shpc_probe()
> error paths.
>=20
> In addition, shpchp_release_ctlr() calls cleanup_slots(ctrl) before
> stopping the poll timer or quiescing slot event handling (and
> shpc_probe() also calls cleanup_slots(ctrl) before shpchp_release_ctlr()
> on the sysfs creation error path). A concurrent poll callback or
> interrupt can therefore traverse ctrl->slot_list and access freed slots
> or destroyed workqueues. At the same time, freeing the IRQ before
> cleanup_slots(ctrl) in default interrupt mode would break
> [ ... ]
> Link: https://lore.kernel.org/r/c7d31a4.1b587.1a18b257651.Coremail.xuhx@h=
ust.edu.cn
> Assisted-by: LLM
> Co-developed-by: Ziwen Wang <ziwenwang@seu.edu.cn>
> Signed-off-by: Ziwen Wang <ziwenwang@seu.edu.cn>
> Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217082106.2056=
676-1-runyu.xiao@seu.edu.cn?part=3D1
