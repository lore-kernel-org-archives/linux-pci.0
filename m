Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534384;
	b=pbu7EkcL1Yz5+DCtbIRGrYQ1As/pbVhjagexUYDAWQMwZuM5OkEVmf3nQp/FUtr0DuOv
	 mPKXw9W9eOoOCnCUu+qi8oDZRrHE/CQRcru2MYvXaymAMIsBCDDN2yeEoIzVMGhxIONSW
	 lcxHjD5JqiJb10I+GgoWDlAT6rNkgf8yr5mLxNmolulSQye217UpcdV5i7Hlmd3AcY1g7
	 /Yzauj91ElIeho45ecozP9+K+x0V5sFq3R7X4yYcU8pteb6ZaPuYn+Rb/YL7FfYSErgbp
	 BmrjFf8zC7/OpgyUU81KB2gfkWQDws46mZgm5eY7BWsFxcZl/uGjE67FtXDRbmWl0Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KEJ8TBjC9hAnt4dDNC7kO16RpqnvKbGQ3bwtI81EVdw=;
	b=mdMB2juOUO0N+xemM7QGZkP9hQl9PzL9zcWN80fZdAF+YnecDg2FzmqCxCTcB2O++InL
	 rGcLvSOJREHsknegI0gPto40qT5XKFEwgWyNb2R+SDlQfOL5jnAy/vfxxVg9ErWmcpaDr
	 FaJ7m59hk90SBo3FmcKz2SE2r3LilU145ZnXvsqMYb+bEVcPs1PcaN8kwjBfhkvdYIPJm
	 hPjKWhlxy+DfTYBGkV3tzZpajJ//jIMhE025cYZh4E52aJdswd3kUv1ZRknb+CEKtvXsf
	 MgS8oyjtRxYd/soEbD6gFcwHBnDmtUNIoBSN5/fAKyjAd6VKaZmsVyZNfotPVzH8wGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDCm9wV1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CF1606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 19:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDCm9wV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 412391F000DA;
	Thu, 17 Dec 2026 19:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534384;
	bh=KEJ8TBjC9hAnt4dDNC7kO16RpqnvKbGQ3bwtI81EVdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lDCm9wV1MDcI0QBMdX6UiIFiYP4eyNshwzZlFVnaNheKPI8KPZgIto5eDSEreg9xX
	 Wdk2H3rLlTjA4mNA6xS1AWWGnY9tQbc8Yq2l8wiU3CrYeJ95Ok1qRicBMUe2m4R95o
	 ZWxvtVlhpTeOa5CRCJr2axYtV6D7pRhoRIksHsyQOyRO5hVvql3gIsk5J13YBslq+T
	 peYeARkfPuK5xnqN4pVLAMvw4giBw3iDAcnWrIZNZkUOcpuH25KBJv3lWhRb4z757u
	 GpNTb/gDskSiVee62DKdXcyyjHAekD1wHXwq+w5vLltHx0q3dJmK8Qd2mfnxuLQ+TC
	 mXMJz1/05iX6g==
Message-ID: <sashiko-outbox-275986@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
References: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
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
Date: Thu, 17 Dec 2026 19:06:23 +0000

> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>=20
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU.
>=20
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.
>=20
> Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit spec=
ifically")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-pci-dwc-ia=
tu-all-ones-v2-1-ad1fc5db1d0d@gmail.com?part=3D1
