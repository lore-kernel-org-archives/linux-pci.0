Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481028;
	b=KGxfgSBYuC9VYLwD7wsYb1AD4ex8HRoF6olpDRCnvJnWWN8nxtRRP41YMvvBke0wz9iI
	 3BZYdV0H6TP4LxJlhz/W/kMtkK7EqBxnYJG2cUlGhgOE8F1x3zR4r1tZk4qdkB2COYfB0
	 DyC+THpIwhUf25C+kK8R5Pgn6OeaUaSUJe7dF/R70Whj+ZqipQL7J7zoDtE+Bwb9RtPso
	 w8S/wNJxcuMBcNMPF1BCyCCXn8NVvSRocyxRJQ9Da32QZKgYgmi/yBfqKpGCZFmheQPgC
	 tEe6ilybHV50GIO++xl0QrRKBVGvDjn/lakQHn5v1oBTz6Fi43v5VGgTRMc0mJlgyug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481028;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qMPV39ReRWMEybxHCFZ5ca6dbHnlGO2PquFsjvAQUIg=;
	b=j8diu4ctvnNhbxxcJWQxZyIpX9gUcdvxc8Tzq8nqEdz30UJ3VNWILb/7H9NJsuazbapl
	 2Hnh6BCCwiego4D11jh2Pj19zkoDdBRs8k8grZp2rzUQiO6he3SgteNZ5+ByaAvNSOirI
	 8yNX9d8/doHmVG2G8Tg9GB2kl61Z+F6BMVntZpowc7H3+WM1lOlk9nvT3PUAMbeIXQhIG
	 JSWupaHGlI4d+3RSmwuKvcxPoN1diArAyOnLRjAfXIMcDUIs0AQkQChn8bXphV/i/6WGV
	 KcJQxyivNzlNpl6IT7ENw7lisKkQA3AXSyp6VF1AeIygPm0UAga4RDO5bG53FOXWrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUXopO9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD470606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 04:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUXopO9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD751F00936;
	Thu, 17 Dec 2026 04:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481028;
	bh=qMPV39ReRWMEybxHCFZ5ca6dbHnlGO2PquFsjvAQUIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QUXopO9zKdkBqI8+E+oB2GdpZ9ewbd9QF0sY72tiqcqC8jOYY0j639UBOUgT9A1yM
	 haPw+hmCtZgX+uONmrVBAMUfXKMOcsdI3E6bUDpeXWzAOAZjfX+DJrFNuqACyyP+7C
	 FH8hOO2oaZWZfnEYRTqaqlyUZOo+a8LEJvzTyMBpmjbEvC1/j3QMSMVYs1N+ybhPOl
	 aGA4hDzLfP9QO1a8VGGYvQwkQODcrBeFM/L0/zReJhCHBE8sUsqzeaGfOwRJWE18+4
	 FK1TRKT4vMlhnrTuWSFaQSL7GjZX/IKdAc2r5kFX67UTGunSiHO4zfuFPkVTbS0k9J
	 xlI2/0uFQUFxg==
Message-ID: <sashiko-outbox-274459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: dw-rockchip: Configure RC port BDF from root bus
 number
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
References: <20261217040639.1249723-1-shawn.lin@rock-chips.com>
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
Date: Thu, 17 Dec 2026 04:17:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] PCI: dw-rockchip: missing Fixes tag for RC port BDF bug fix
--

commit 1d0ccd39ae75b9a816a634d6b019292f6f94619e
Author: Shawn Lin <shawn.lin@rock-chips.com>

> PCI: dw-rockchip: Configure RC port BDF from root bus number
>
> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
> Device Number":
>
>   For Downstream Ports, you must configure the bus and device number
>   using the app_bus_num and app_dev_num input signals to set the bus
>   and device number respectively, in the Requester ID.  The
>   PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>   device number configured by your application.
>
> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
> is assigned a non-zero bus number, the port's Requester ID no longer
> matches the BDF of the root bus.
>
> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
> DT bus-range resource and device number 0 before starting the link.
> The register's upper 16 bits are per-bit write enables, handled by
> FIELD_PREP_WM16().
>
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

[Severity: Low]
This fixes a bug where rockchip_pcie_host_init() never programmed
PCIE_CLIENT_PORT_BDF for non-zero root bus numbers since the driver was
introduced.  Should this include:

  Fixes: 0e898eb8df4e ("PCI: rockchip-dwc: Add Rockchip RK356X host control=
ler driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217040639.1249=
723-1-shawn.lin@rock-chips.com?part=3D1
