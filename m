Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507869;
	b=Dg70Ff9wQiHBaPFd2Mf+CrMnV0EM0xsKFwqhCL2Jw8Z5DdJSbs20Jqz41mCpbNtermZW
	 xpmmB2uMatS7tPRVVrKAijdo0mf5ZrK5i5Jkm7z+8UXVDiP6xeQJ3IlzL1xR7HJGNxrvV
	 JuuAEm54xyLwg5DbalapWqhn/V9BvwlBU0WzlfyF6NMAHNh/itmjUpPkGQMHOPBW79K7K
	 SWdjrT7OWUlHnpGTGi+UpcGV8E4NP46qpY+udDkGtDzF6Lk5FwFlRLf1gApS3rOs14IUA
	 yDWy4yNarJwo2H180HlSSPsF8RvbTpUvv8vvQXYmCUi7KiIOQptuYJtmhoZijzmxL5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uX5/ERIuWEEOYkne6WSZumYpVyEwbHA6aC2sbLHTbn4=;
	b=5f7nEih1DyDnPQAhmh//heajln2zUb1E1qnHzj20gaWAlEvUwYrthuv9V+eN2vUYH3dK
	 BmCYB6J/Gypr+R+3puFJg/3Wx1f9chSeyzj6/lrrN/TNRv4EEHWQMDA1zNSx+rel59we6
	 a6Te63oRyrYV+hp2I8l246KgK2PRukOn5xVWxFfs3rHGTnXqMHuBC/5MsMAfvWkd9YqyX
	 ZSPrzrwW3nm2yVv570AT6zZf56aeXJB4E7OLBCttCKzU3RBHxUaA6/4gqFOovLm3TH2Zh
	 5UAnFz8fbGpQo72qWRuOQPi/tJnP69ZflMUuUmr42qBmg46MqfAjDYVFQtntlGWWDgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpIGFQ+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9EB606A31D
	for <linux-pci@vger.kernel.org>; Thu, 17 Dec 2026 11:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpIGFQ+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5CE1F00936;
	Thu, 17 Dec 2026 11:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797507869;
	bh=uX5/ERIuWEEOYkne6WSZumYpVyEwbHA6aC2sbLHTbn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cpIGFQ+4cYgzkkq8ZF7wqFFGiO1GHNDDHfQGhI3wXlXpTS8SY76weTlzjOFBTFvd4
	 hbLIZTw5SvOELqp2H0P2p5+hzqAMpbMZhePDvYBzyUfpyrWCnMvQZ+GDqsDeSqU6/G
	 NiBo9r4h9AmYEm8mP8A8be/BmIMt/OE5GT0jQm8TeDR025F/pYAVnlxmYZUwjEratu
	 W/HNB7/FMBL1Q5svIGel2ueWRAMRqHCS2hF/M2WWPzLPfibNCLMttKfLXDSVLaQWF7
	 8WyXrHaqKrQ/MLJODLUFyeWjX6qKc/A8ER+DZm9LpFNDIXCcmK0rb+UpMzx0mwi0vo
	 vq8eQyi1ZaaSw==
Message-ID: <sashiko-outbox-275145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] PCI: dw-rockchip: Configure RC port BDF from root
 bus number
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
References: <20261217113402.2759678-1-shawn.lin@rock-chips.com>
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
Date: Thu, 17 Dec 2026 11:44:28 +0000

> According to the Synopsys DWC PCIe databook, section 3.1.1 "Bus and
> Device Number":
>=20
>   For Downstream Ports, you must configure the bus and device number
>   using the app_bus_num and app_dev_num input signals to set the bus
>   and device number respectively, in the Requester ID.  The
>   PL_APP_BUS_DEV_NUM_STATUS register reflects the value of the bus and
>   device number configured by your application.
>=20
> The RC port's Requester ID comes from PCIE_CLIENT_PORT_BDF (app_bus_dev
> and app_dev_num), which resets to bus 0 and device 0.  If the root bus
> is assigned a non-zero bus number, the port's Requester ID no longer
> matches the BDF of the root bus.
>=20
> Program PCIE_CLIENT_PORT_BDF with the root bus number taken from the
> DT bus-range resource before starting the link; the device number
> stays at its reset value 0.  The register's upper 16 bits are per-bit
> write enables, handled by FIELD_PREP_WM16().
>=20
> Fixes: 0e898eb8df4e ("PCI: rockchip-dwc: Add Rockchip RK356X host control=
ler driver")
> Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217113402.2759=
678-1-shawn.lin@rock-chips.com?part=3D1
