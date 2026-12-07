Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621901;
	b=RexButR8Xje4FH31FTph5GFLYUszGDcdofFNosm2vzkjmLG4sxABU4sVNnn9tNg69WhN
	 G6soJ/5nTG7/itxLxbfZpra/ydkozThaWbLQ2V5ZwgysxLS8DCd96pYTU8wfo2ZNmjzf1
	 JGT12/Gnqo2I+hNBQw9IIFClQ25WcfbV5kxE1sVkN4+j5SZs3qTqSG8N8qYe+Bm9teBoH
	 INaEv+j1qk7PJiyQtVz9kWv5Hn6UkbxyQluY9qjC1UMF0hGbr4+IB2cW77b6QmGUU15Q+
	 pwj8bgdj9sQb3uCdL1lyKXpIS4soZx4qLOl4MZMUG+3IOvCH0yLV0l328XnHwhcfeAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sZPoSBI/x00c+7cIMFrN/g/UseDVk2XEeQamCIni9w4=;
	b=NgLQbKL5mwZVsT9jRnShCrSZ00Djkiok9s3l+hXbJ+uppW9KelbxwN7QN81uc2M7Y5Aw
	 K8p8yp6pB2OOfsTN3ovZDdkit8GvyfYsOlRYfhA+31dE0arMdXreRcyiTODLHK3bJ65o+
	 u/CG1kQGqt7AylDMmfrDneyUWeRms009XPSCiTnSIXKcvnrFJ2lVzWQToyKCuvxB2ZiYK
	 2b6ZmUjuzwpZxebkB6GqaqGawH2evhRpuEWOyCnyo/J4wB/YopnES298H09MREz4TLCSS
	 Cykrwy2CpK1CEdb8YbitETOcOBGxZ0l0I37NUS+6SDEbBpJrGYkbLLlxdK5iZUeRsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxlTp5oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2AD606A31D
	for <linux-pci@vger.kernel.org>; Mon,  7 Dec 2026 05:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxlTp5oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08B381F0093B;
	Mon,  7 Dec 2026 05:38:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621901;
	bh=sZPoSBI/x00c+7cIMFrN/g/UseDVk2XEeQamCIni9w4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MxlTp5oVO7eamLqCkCH3MqUzZiOmkUe+y9COYuA5xzU7dU3iMr9F/nDR5irFOyxne
	 J+s4CVEOBnL5r1jvvS2vuKRQ+UU2g/Ex60sv32fVsZHc0SgraE+JE35BUCjtvoyps8
	 m+7EbLjJF2mwW86nocL34jLDAFcQ2Bgb8mADtd6/chEMPRKX/fWwIL1J2aSL4EBP/4
	 LwTSuolmi5k2WmnxZ9fMJsZxb9xqQyGVgnlGvVY1ClPS93ArWl6hsSVeFOichMz6e2
	 nVL00xYmVX0cDG0KhMrwtgWBRZv7+soCCX9uOSgKJVP6K+bVsLwF7cU3QAsOOjfhmQ
	 OkE/gRj4CCaEA==
Message-ID: <sashiko-outbox-253370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Riana Tauro" <riana.tauro@intel.com>, linux-pci@vger.kernel.org
In-Reply-To: <20261207053236.250114-2-riana.tauro@intel.com>
References: <20261207053236.250114-2-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:38:20 +0000
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list

> Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
> pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
> driver could check whether the operating system owns AER.
>=20
> After the rework in [1], the helper is a trivial wrapper around the
> native_aer flag of the host bridge. There is now a use case outside of
> CXL: Xe driver needs to check whether the OS owns AER before programming
> the AER registers of a device directly [2].  Requiring such drivers to
> import the CXL symbol namespace for a generic PCI check is not
> appropriate.
>=20
> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
> static inline bool function so that any driver can use it without a
> namespaced export.
>=20
> [1] https://lore.kernel.org/r/6a21637111397810d75679d1ca597766f3bf5605.17=
90531238.git.lukas@wunner.de/
> [2] https://lore.kernel.org/intel-xe/20261203174452.1398280-5-soham.purka=
it@intel.com/
>=20
> Suggested-by: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207053236.2501=
14-2-riana.tauro@intel.com?part=3D1
