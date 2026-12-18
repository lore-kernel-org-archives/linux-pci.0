Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597770;
	b=GL1ghc73irXWaEo+fS2251aEBz5Hbt7mvr6gzlGM+WRtxgL60mfcKHKKtxfOb/QokBF0
	 nz+i9DseXsAoPbCPa+wSwpQAISn3neHQ4go1jlrD14Vy06cR+gG1KDoru9CysvH9XrvAp
	 JxcXa0+DEFPL6fXoJ8yeRs/OfKT8NrHKvRlpT6PNPwGIr8GxrxaAzilsHJlvRN8q93eMA
	 vDDlz4Li7Xvv9eCN1G7nRRFtOV4RtEUd0wCMv15mEQn3MtiIrFVmDfsJ3VUIdZ2XILx1R
	 rmW59jjx3HSndKK4Zue+tA94pbL1lFKabMqrOyaYYjQCTSSQ4wb+SUz7B06JFaTFEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SzYTm7N7I/liu8mr6XL+usFmu29I3jZ3HRIutTjBMD4=;
	b=Mm6iBzRVVkK9otImjrEMplPZ/JqZcqYKpFTX5fe+TEiDU0ZkoBUYpWT/kr1lhNCaTHvs
	 ZXl2GyXQi4rbV0H4HctIZ8AbduO3nxtc7ViZ0+won/UbcxFo+Q4D5suWbBR3jNYeXVr8S
	 v4aeccx2p38lU/qmDXWPqDhBM/uzzOhE3AHSNGusK9U08DU95f1p3i3pB9oCTHMt1xEf4
	 b7avooLxbjR2PtKJnJGREaH9XDutGG+fIRq67ncJ+mS6qgL+XCEAO703SGKiZFpr11U2o
	 X8ZWPfICFVbDfIXPBH/NE7pc8W/nt2buWZtEelSFVcXaqPYtsZ/Kj6aF4MiYwnG9ukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6r++R0H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169FA606A681
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 12:42:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R6r++R0H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E651F000D9;
	Fri, 18 Dec 2026 12:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597769;
	bh=SzYTm7N7I/liu8mr6XL+usFmu29I3jZ3HRIutTjBMD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R6r++R0H9vAwDfRRHzq7fRwZAqwLw2FVqAFdvPaWvtmaMtpbJS1hmhXmSpl669RJL
	 LpFDQbMpWySqbr94MWm/W97Sj2F8GzZti/901KpRvfwnagrJl2buE9UZg83Et4sNGc
	 36Y8l3j4Z4nh/21hwXpULkELOE+l8oUpsY6X8ZRQL6wbtdWRPqjvf1pbVcxQuicPT6
	 xSZioKxeVKtwtBec4MyShZ6XeJ1APKeb0IjUMbd3nxIvdxvEgBVx8Jr/c4RXB2b2oP
	 Vu95JhzQsUfgjuPgwBxNGX03G71KU3qUINywkj10d3WcdAKVIw8A1gxFXEVsG6913b
	 mhkLOJwB7LSrQ==
Message-ID: <sashiko-outbox-277648@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] PCI: dwc: Do not treat all-ones read as enabled iATU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
References: <20261218-pci-dwc-iatu-all-ones-v3-1-25fb839144da@gmail.com>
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
Date: Fri, 18 Dec 2026 12:42:49 +0000

> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>=20
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU. Without this
> check, downstream config accesses may not fail immediately and instead
> stall until a controller completion timeout occurs (microseconds to
> milliseconds depending on the controller).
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-pci-dwc-ia=
tu-all-ones-v3-1-25fb839144da@gmail.com?part=3D1
