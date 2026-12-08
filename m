Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704921;
	b=VlH0hmwBTDYEtB1YsjlCa7YATOEF7QvzB169C280eQhMouS4bWOBiXH4k7jTxdlYN3Cg
	 smyRXmn3d9sP0J4tlhUW4vJN1FC8tcV6zFeSvucx6Wwd1UMEIUjSNCSvYnrIru57AjCTY
	 KeskhdZV1zYa1Tjf+pfgu2yBWfbIyF0OS+32jDCHeEvVsYQpuvcKJ0N1ihNzVc5tNg9co
	 +L6+oOwQ+oOh7Y5PIBTAqUD2j5MCA889VPqQ+voaliTW0KcYu9AG1vezKdh6EsrvKHpr0
	 x7yHBO0OCEMGl2/+TXbkmC2SGEqQ/itiWVdN1FmASrYhbZd/1cdD/INrQYYuNJRtjdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704921;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o97RjKgUXwtZAirYTmX2UFzZcrdakhksqA/dW3j/VMI=;
	b=3Sq2EfUB1jcONaeMAXLXYtB27QVLuJvh9u9MMB6d3cabVCLkGSAj8yKXai2sA87LRjgT
	 3Y8Z+UJtwbizO/ZHAavRj2Vu/Hd38CTX1Zqysq8TKO5ecnWS0dTrtt1p/xXx5P8IoK8zt
	 oUCGmEWMX/B6QZlSLIbgbXfU7A6ifSf48ZSpx5a6q3xXzfj8mCQa6dxvExGQ2dw5LIGlD
	 +PXEn/SW5ySHETraneBVwKYCNrJFrpJh8SdtiWOj7e5TX1jWVHvemAsyXZvhNvMz3mzId
	 t0j7wbWicsQWqY8+qXDyufbiX2irbMs3M+5gIlP8FIEJ9gcHbv3YAv1TcWjm2XMW5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faMSPvWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8113D606A31D;
	Tue,  8 Dec 2026 04:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faMSPvWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCDD1F0092B;
	Tue,  8 Dec 2026 04:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796704921;
	bh=o97RjKgUXwtZAirYTmX2UFzZcrdakhksqA/dW3j/VMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=faMSPvWZC5nw1sqWx3VTW8xl1FePZ+FYAJREiHQOJO4ur+NcfNXzZqjPDba9LV0SI
	 lrssry3MMv3YQViTG55UdXAuUAv5R9w4dSl7y8d1DQw9bet6N8hYGsRri/sY/dWgoU
	 ERuWWAfNaiJCIZucn91xzZ2xgIPspd9ImTpmyKNrOYzfzDItc+nnxeRKOT6ZZq6xSj
	 SfZ1b8EVG+2jfdgHMWPlKzos9QqP6qbfHnMrSR1OsZk1K92mSZKkm3tcFZKWcNTnJQ
	 7br5VpbKq9KL/ujd+zXUCUFloTFDxY6q81RjY/CWm2xNSWmB3BHyBQgaEDCicaQox7
	 VSKBwap3+6dBA==
Message-ID: <sashiko-outbox-255757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 04:42:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] clk: qcom: gcc-glymur: dropping PWRSTS_RET_ON before USB/PHY
  hwmode support
- [Medium] clk: qcom: gcc-glymur: missing get_hwmode_dev/detach_dev
  desyncs hw_stay_on
--

commit 12398207b725c80bbb1c77d19b36c0cbef75e3d3
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PCIe GDSCs

This commit registers gdsc_set_hw_stay_on as the set_hwmode_dev callback
for the Glymur PCIe and USB GDSCs and switches ten USB controller and PHY
GDSCs from PWRSTS_RET_ON to PWRSTS_OFF_ON.

> diff --git a/drivers/clk/qcom/gcc-glymur.c b/drivers/clk/qcom/gcc-glymur.c
> index 186c779e30846..4ef6d1a43d6e2 100644
> --- a/drivers/clk/qcom/gcc-glymur.c
> +++ b/drivers/clk/qcom/gcc-glymur.c
> @@ -7485,6 +7485,7 @@ static struct gdsc gcc_pcie_0_tunnel_gdsc =3D {
>  	.collapse_mask =3D BIT(2),
>  	.pd =3D {
>  		.name =3D "gcc_pcie_0_tunnel_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_OFF_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE | VOTABLE,

[Severity: Medium]
Can registering set_hwmode_dev =3D gdsc_set_hw_stay_on without
get_hwmode_dev or detach_dev across these PCIe and USB GDSCs leave
sc->hw_stay_on stuck true after a consumer unbinds and rebinds?

When a Glymur QMP USB or combo PHY suspends while initialized, it sets
sc->hw_stay_on =3D true and does not clear it on resume.  Unbinding the PHY
frees gpd_data in genpd_remove_device() without clearing sc->hw_stay_on,
so gdsc_disable() leaves the GDSC powered on with no consumers.

On rebind, genpd_add_device() initializes gpd_data->hw_mode to false
because get_hwmode_dev is NULL.  A later dev_pm_genpd_set_hwmode(dev,
false) short-circuits on dev_gpd_data(dev)->hw_mode =3D=3D enable, keeping
the GDSC powered on when idle while genpd reports software mode.

gdsc_init() also does not reset sc->hw_stay_on on the static struct gdsc
globals if gcc-glymur itself is unbound and rebound.  Wiring
get_hwmode_dev and clearing sc->hw_stay_on on detach and in gdsc_init()
would keep genpd and the GDSC state in sync.

[ ... ]

> @@ -7677,8 +7690,9 @@ static struct gdsc gcc_usb20_prim_gdsc =3D {
>  	.clk_dis_wait_val =3D 0xf,
>  	.pd =3D {
>  		.name =3D "gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
> -	.pwrsts =3D PWRSTS_RET_ON,
> +	.pwrsts =3D PWRSTS_OFF_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
>  };

[Severity: High]
Does dropping PWRSTS_RET_ON on these ten USB controller and PHY GDSCs
before any USB or PHY consumer calls dev_pm_genpd_set_hwmode()
reintroduce the USB resume regression fixed by commit 39477c344da4
("clk: qcom: gcc-glymur: Use PWRSTS_RET_ON flag for USB GDSCs")?

At this commit, neither dwc3-qcom nor the QMP PHY drivers call
dev_pm_genpd_set_hwmode(), so sc->hw_stay_on stays false.  During USB
host-mode runtime or system suspend, gdsc_disable() now collapses all ten
USB GDSCs, dropping hardware state that resume does not reinitialize.

Later patches in this series (commit "usb: dwc3: qcom: Add support to
keep GDSC On during host mode bus suspend" and the QMP combo/USB PHY
hwmode patches) add the consumer calls, but switching here breaks
bisectability and regresses if clk merges ahead of usb and phy.

Keeping PWRSTS_RET_ON here and switching the Glymur USB GDSCs to
PWRSTS_OFF_ON in a separate patch after the USB and PHY consumer patches
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D2
