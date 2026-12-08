Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706116;
	b=MOaP59FCtaahPKQt530a2W8BrQXuEf3+rN8alRDilGfuUIe++bFQwHof99V2Mi8Xp+Cf
	 7k8lyG3GsZVx6s4+7V/emDPxJ8k5dhxGmvIeDe7C0KVPtZzoA0vhDR6oT7urFkK5Pc2IR
	 RIdpSWg8wqqUtD4fhCXQ1URLlVdouTiu1xxV0j8d8Myi4XYvGTpaPAvGtdoRu4LZ/M5LQ
	 4yE5xuMoq9weOcA+soCRnxZ2+z/4xdqAkhGIQlXM4zcyeq+0rK/bgAPifORJ/M2wzx3O4
	 OCJhX3OVdv+POuKjmKTlg78AHmCF2C7rKUj9vDb+D0o56U9qX6guHT+rRHSGREsF68g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706116;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uPbjkRIMXYMkcnMHKktCdcYwyIv6SWOrP0uTrXVo9kg=;
	b=HQzKp1dDF/Qei+pP+NITcf5NI6uqNJpEWniWQOnRNDZszdQBeIKdkCKYrSXORtCMD4Ny
	 arVpIDq4VG0TtdL8oyy47YB59NTmWCYaVxbwcTjid42mBi8532mzEuvUBfCU1f5U97iS9
	 2rQG/GjMQ438OxqsVPkXFC7+X/RKbkL+D8tnaTUl4f8Z+dhuG2RBGMs3kTkqVyanqG+Ci
	 GXMIsXM19FJAR7sFNvnsOXRUiQ2L39Mk/iCOuejSM9pKjkyfH2/6V4oQzU21XaACW8biW
	 TZ3k1COveNCMpeoLhc/3tLh4IU8V6gRqmXJ3JlTZsHB/wLpvDPU71JyvQR0Uv6MY96g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5JgcZA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DD1606A31D;
	Tue,  8 Dec 2026 05:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5JgcZA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7606C1F00936;
	Tue,  8 Dec 2026 05:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706115;
	bh=uPbjkRIMXYMkcnMHKktCdcYwyIv6SWOrP0uTrXVo9kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5JgcZA5lQvfzOc155tDTG1EsViANMxn01JBFFsGV2c9GeY/2CuEFw7kg2nWgfJzP
	 86Tctjx6O1leVbbfoKIbE0cVJJzaIpeSxI4iGNe3Wz0+5SYQDqcVASakkab0Vxvuzv
	 tHFrfIv4Wf1G5jMEX++6mK7YcBhRMfRg0gmseUrPpQjq4Tr+tKPvBsyh+r4u8oxUWZ
	 xWI09o+5zJNzC2Tz3NMmwagEAuLkT9n0N029gwTkcSrQJuHAJmmo1LhZxem3Sxmm+w
	 VW4tJ5LgIWj2yO+Uhmked5LHu52u6X5gCm025R5Hcf1vgXgPpNgsZUBQxHlvhpGz56
	 9V7CrykJWZbUw==
Message-ID: <sashiko-outbox-255764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:01:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: gcc-shikra: PWRSTS_RET_ON makes USB
  gdsc_set_hw_stay_on() a no-op
--

commit 3ccee0430a9247cca5d678b8c29ce952eb794d35
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PCIe GDSCs

This commit registers gdsc_set_hw_stay_on as the set_hwmode_dev callback
for the PCIe and USB GDSCs in gcc-shikra so consumer drivers can keep
them powered on when needed.

> diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
> index 5f717b0c9c395..4a58dd107b604 100644
> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c

[ ... ]

> @@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc =3D {
>  	.clk_dis_wait_val =3D 0xf,
>  	.pd =3D {
>  		.name =3D "gcc_usb20_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_RET_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc =3D {
>  	.clk_dis_wait_val =3D 0x2,
>  	.pd =3D {
>  		.name =3D "gcc_usb30_prim_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_RET_ON,
>  	.flags =3D POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

[Severity: Medium]
Does keeping PWRSTS_RET_ON make gdsc_set_hw_stay_on() a no-op for
gcc_usb20_gdsc and gcc_usb30_prim_gdsc?

In gdsc_disable(), PWRSTS_RET_ON skips gdsc_clear_mem_on() and returns 0
before reaching gdsc_toggle_logic(sc, GDSC_OFF, ...) regardless of
sc->hw_stay_on.  Once enabled, neither USB GDSC can power off even when
USB is idle or suspended without wakeup, wasting power.

Switching both GDSCs to PWRSTS_OFF_ON, as done in commit "clk: qcom:
gcc-glymur: Register set_hwmode_dev callback for USB, PCIe GDSCs", would
allow them to power off when hw_stay_on is not set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D4
