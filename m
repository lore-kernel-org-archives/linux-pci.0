Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706520;
	b=egSk6uevUZlTrB+EUzYuvac8Jt7GS/rEmHX/JoNp8GYB0AaPJWwuNH1qnylfrJUTOd7U
	 6k4KT12lDdKE9fGl5RRmNVTDp4dFDFfqQjhtqkmz8jggcZkRdOEPx+ty2tghmtHAd52+W
	 8/pd+bsmbh1wxstbuZeEZhIHcH7g4PpEN9VqKDnKYJDMFpM3iNmwNglvGBxOZOSCRyu3B
	 11usICVb1zotx52ita5PfN6OYeMiDuFhaPiwxrw3n5o24ZAM38lJx2tVF68xkqsFDrfjc
	 tuWNbqdDHI5eU7k3qU5LtY1M1he8Dwh2+2IQptyCgsBahopyKecj8p23pSxge306bqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ml7o0Wxt5fDG5qgHpEEpwouHI20d3iR8+4PnVLGO42c=;
	b=Xx+LbtpHoAGPq3omSAK2+EXHbMFJLw6yBfsRam0lVWIjGk9DVegx86Qwehx4d9jLTbO5
	 YnTuJ51iPQr2jOYMiraMCrFj0EH6vPfTPiMtuo2GT+rW5wtBueFBhNm5xQSV76zj24Zhk
	 ByUy5j3FsxvZJvkLde0juiiiyF0fNmFGxJk/hm6anSiz+lP1nR3KJtL73aQZPNOkwgFFg
	 ocFn0YkiUP4PFL6uqEIOIHlCoRH/fVjZD6mXtC+TZvNnOQjhfJ08FkRV2iFBSZLf0/Y9M
	 GsDeXGi/SdzzCBnb0m5Hv+6susAwPape3LWT25Te0iw3kEet9/qLbSb2X4TnuZyVz8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhFoUOCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB68606A31D;
	Tue,  8 Dec 2026 05:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhFoUOCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6871F0092B;
	Tue,  8 Dec 2026 05:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796706519;
	bh=ml7o0Wxt5fDG5qgHpEEpwouHI20d3iR8+4PnVLGO42c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QhFoUOCABbBmkLegk3CNd7DWReqnLly68ECUW+Ozm3A45EE5wRCm4RSn7cHxnERSI
	 YfYlltYwhofMV0X934s6eA+Z3oCRBTSeSEF4kevVKRyjGtzlQ8qHOpBditJCu9iBv0
	 01VWNEv6WycQOIeWhvVyV6KLF/0BdpnXkQpNQrcdbixDe//7XdDly51Jqy6FvWjDJP
	 QybYIsRqZ3AeRQrhig+OYumGHOeCUSLeXtcYg2OoAexYKrieh2Nl+X8QFXZu8zLJdN
	 XLFJ2VcKRQawmr6Tyo1zcT0gH+CDvVuOfrKgvVzVArnwg1y5vumx+keksPta0dsrLg
	 V7VRpTjxI28fw==
Message-ID: <sashiko-outbox-255777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jagadeesh Kona" <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, linux-pci@vger.kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 05:08:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] PCI: qcom: hwmode not cleared in qcom_pcie_resume_noirq() or
  shutdown
- [Medium] PCI: qcom: missing hwmode rollback on error in
  qcom_pcie_suspend_noirq()
--

commit a89251fd61aaf22fc563f0ddf9ed5392748fbf9e
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

PCI: qcom: Keep GDSC enabled during non-D3cold suspend

This commit toggles GenPD hwmode in qcom_pcie_suspend_noirq(), disabling it
on the D3cold path and enabling it on the non-D3cold path to keep the PCIe
GDSC powered on during suspend.

> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/control=
ler/dwc/pcie-qcom.c
> index a890acd3ddb19..8fba93c91ba65 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c

[ ... ]

> @@ -2527,7 +2528,12 @@ static int qcom_pcie_suspend_noirq(struct device *=
dev)
> =20
>  		if (pcie->use_pm_opp)
>  			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
> +
> +		dev_pm_genpd_set_hwmode(dev, false);
>  	} else {
> +		/* Keep the GDSC ON in non-D3 cold usecase. */
> +		dev_pm_genpd_set_hwmode(dev, true);
> +
>  		/*
>  		 * Set minimum bandwidth required to keep data path
>  		 * functional during suspend.

[Severity: Medium]
Should qcom_pcie_resume_noirq() clear hwmode with
dev_pm_genpd_set_hwmode(dev, false)?

After a non-D3cold suspend and resume, sc->hw_stay_on remains set during
runtime.  On a later shutdown or reboot, qcom_pcie_shutdown() drops runtime
PM via pm_runtime_put_sync() without clearing hwmode, so gdsc_disable()
returns early and leaves the PCIe GDSC powered on.

Clearing hwmode in qcom_pcie_resume_noirq() and before pm_runtime_put_sync()
in qcom_pcie_shutdown() avoids leaving the GDSC on across shutdown.

[Severity: Medium]
Can an interconnect error here leave hwmode enabled after suspend aborts?

In the non-D3cold branch, dev_pm_genpd_set_hwmode(dev, true) runs before
icc_set_bw() and icc_disable().  If either fails, qcom_pcie_suspend_noirq()
returns without rolling back hwmode, and device_resume_noirq() skips
qcom_pcie_resume_noirq() because is_noirq_suspended is not set.

That leaves sc->hw_stay_on latched to true even if resume clears hwmode, so
later gdsc_disable() calls skip powering off the GDSC.  Moving
dev_pm_genpd_set_hwmode(dev, true) after the interconnect calls succeed, as
in the D3cold branch, avoids leaking hwmode on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-pcie-g=
dsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com?part=3D9
