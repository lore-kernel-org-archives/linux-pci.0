Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706587;
	b=RJ7db9lhg48OyERg9noGqUUnVOJSk6cKdaBpSuUcc1Z4ImwxrUDAXdyIknYAT/T0kG5T
	 9NUKVhlRPDYMvMIljxnimcPKftbvI4F7Eubd6+dJZmFyCO7z9rOEYh/JT4HLk0Zsy89nj
	 J3L/hDYwHmIWcoR6TPSx67SMqrdq8sxwBEBL2NqOwhrH65VrG5ebxCNVUs55NriaYUKlq
	 N5tfawdDjs7t2fvGDeMXm4UFvvAFbst2Ha1hQ8yMkyM2PHLP1+tQKbPTE2X78DVed1vq2
	 75XIdhqEQQBbN+43QUZfUCOXObrK7JnFuSnxANonTeKtNNqf0PwZ96GDxESJtkiD20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W7lyKcZoaVTIvYVXRDtcltql6pRRysQlrYxIo43xeBI=;
	b=yi6DhCyR+lyaKuErx3LPS5b1DJ3ryNfbJbT+jT2gHTfEfvpyAnmF90watIK9TV2W2FuE
	 6EN15VB7oGgBjPAJ9gAHI8jagQDBeSLI+7KPyRqzdw3jGFgm7p7S8Dmclp/IIZzT+f53a
	 Yq1HDLHuvyA3Jb0xwgMceddPj2z7zrtj0pO2bM7aBLVo/LhFPE1VWxXWlIPSTVTcf/G2j
	 7mV1g0DFpgg0NPPeXtaOmOFYuw+pfmztmKJ8OT/nheVRem4glJue+DEgx2hsduDBA1A2W
	 y+rZ7mvsrIpIMuLR1l2Z/gXENHEd/nHmqyB19r6drWHPzlzu031NVynOTlmiTbxa1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2mHVjmT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB8E606A31D;
	Tue,  8 Dec 2026 05:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2mHVjmT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2A1E1F0092B;
	Tue,  8 Dec 2026 05:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706587;
	bh=W7lyKcZoaVTIvYVXRDtcltql6pRRysQlrYxIo43xeBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2mHVjmTRBVCzmqSa/HM7uOpnz5VSPgvZ/avgbMbMahW6yPmfz+4Tt06QIxa/RnTy
	 2PzJHvfVfL+xHUfHwzYqpF+KMUYwBrxq1G/8HQnQvxVpTZTHUbx6ZMn58Exz5BtYhg
	 D20UtS+yjE2pLYyXwB00Kg7ilWzPVyCBvpuzTL+m1dHeUeB+5HIs43JaXg3SzX7oGJ
	 kxkri9wvoxaS/jIA5zUMB64eHaC94d8y89hhnD1d3dXZSEzDJMQ0eWgcHTXFqU7ihb
	 7kLYFeQI67S7sfeo2iR/45ijk1mHelqiVikdwtvC/Z3gEsMTbYVTrOjvmtkova8QuI
	 qZ02u4HijZigw==
Message-ID: <sashiko-outbox-255778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:09:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] clk: qcom: gcc-qcs615: gdsc hw_stay_on not reset on detach or
  reinit
--

commit eb216e358da1d7f5849ae0414e042ef7d7ccb3ec
Author: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PCIe GDSCs

This commit registers gdsc_set_hw_stay_on as the set_hwmode_dev callback
for the pcie_0_gdsc, usb20_sec_gdsc, and usb30_prim_gdsc power domains in
the QCS615 GCC driver.

> diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
> index 4c7d44187dae4..db0d8fa2555e2 100644
> --- a/drivers/clk/qcom/gcc-qcs615.c
> +++ b/drivers/clk/qcom/gcc-qcs615.c
> @@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc =3D {
>  	.clk_dis_wait_val =3D 0x2,
>  	.pd =3D {
>  		.name =3D "pcie_0_gdsc",
> +		.set_hwmode_dev =3D gdsc_set_hw_stay_on,
>  	},
>  	.pwrsts =3D PWRSTS_OFF_ON,
>  };

[Severity: Medium]
Can pcie_0_gdsc.hw_stay_on (and the same field on usb20_sec_gdsc and
usb30_prim_gdsc) get stuck set to true across unbind/rebind or detach?

During a non-D3cold suspend, qcom_pcie_suspend_noirq() calls
dev_pm_genpd_set_hwmode(dev, true), setting pcie_0_gdsc.hw_stay_on, and
qcom_pcie_resume_noirq() never clears it.  If gcc-qcs615 is unbound,
detach_dev is NULL and gdsc_unregister()/gdsc_init() do not reset it.

On reattach, genpd_add_device() initializes gpd_data->hw_mode to false
because get_hwmode_dev is NULL, out of sync with hw_stay_on.  A later
dev_pm_genpd_set_hwmode(dev, false) short-circuits on that cached state,
so gdsc_disable() returns early and the GDSC can no longer collapse.

Providing a get_hwmode_dev callback returning sc->hw_stay_on, clearing
sc->hw_stay_on in detach_dev, and resetting it in gdsc_init() and
gdsc_unregister() would avoid both the stale state and cache mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D3
