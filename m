Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829905;
	b=s0QR7xTlua66p0ocHDub9h0pL/Aj9hcgLWEf96rwHApG4I1k+j7kwxoSKzXmtlQclXsA
	 8zrUeNvVIUStkFz3iAwwuQ65QTc+xYGQxbUCEiAGmBAqnRSfFHCIXjG+0gFToVm9t51/B
	 IR3wBh2iLMMox8SRmK+0/e/VHL3oclfey5zJ6fBijrOmXcshe9sPHG1S1aEmkZAhXjj0k
	 JvAA7JR5mpgRu+7r/wQSbQnPx6EDIPaU7Y3pce0SiWZ9CZryTP+JDCdHTSg09FCXB7k5J
	 Kve+WqucdvwHX9pOitwKqQgnya3wfSYS/J1/ZxqdIA1dy4CaSnh+rVyvD3fkQ2cigVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829905;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2mG/AP4BTkGLJJ7pZH2qzNphHPddnWceOayMoylVJ3o=;
	b=RsPhmGKat7d9HV83h6rm43/9o+2ssraPHiRwlGOWmo+r03FzTkJE9Baoo2n3a694+I2D
	 1VBgwTsWVlJp0TAYnB8tBMdEXgyEvT19uwWMWqgyIgGDjYGN2Ytnk+UN6LehnDK8Ne3AD
	 3WP5wva/IVxXNCWuRF6v4UrmVMaQTXCeFyRue60fHLyPk56QWivjgIjROtjXKNxgId7Bl
	 LxTf4/YucQ6qWYG8m2TeWH6w6J7S6+U6TBRzKBhz3Yfr96RaKqLha8oHSIEMmmadyrr5w
	 o10nb0bKesL7z4lAblhc7UTXLZ8ae/vxdqu4vg743QYhOHITuqMQyPqR5JRCDmgA++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DA3606A69F;
	Wed,  9 Dec 2026 15:25:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BED821F0092B;
	Wed,  9 Dec 2026 15:25:00 +0000 (UTC)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] PCI: rockchip-host: Support hibernation with endpoints
 in D0
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Igor Velkov <iav@iav.lv>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
 Heiko Stuebner <heiko@sntech.de>, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Rob Herring <robh@kernel.org>
In-Reply-To: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
References: <20261119-b4-rockchip-pcie-hib-v1-1-05df24cc77e6@iav.lv>
Date: Wed, 09 Dec 2026 20:54:56 +0530
Message-Id: <179682989692.82809.2778435780763816617.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2408;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=HZJR0zXJ0YP5OxUcNGLlt2qS7057rDFB2Cueq1FJrfg=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGXLL3sInnTMaI8jOW9sE9eIYJqWXL6epmyk2j
 yfBaJs1SpSJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxlyywAKCRBVnxHm/pHO
 9U/DB/9ZG2dgicZzEiCEKkdhFjdyKM64mGfI7d0jjc0HUQnYOAskCKBklnFEQJeDamez9TAfuEp
 5dD301RiXoUtd+SCv72IaodfsYZ8Ctif2/79dJ09vEN1zlOGSPupO4l0RT5CX7Vt7r9nsLCC3cw
 mw2P3wHhjs2hMogpDugOcpsR45tL5lkW3GhK3bUUbMLCtOCfJv8YGNRpJfa614AfmUqPM0GGZSa
 lQz6XN3b6kVo6xH88Dj86vaMMupYXjDgj9ZufR54crO1aJkgPANLnF0+tOB3/gZQ8NU4OieBvSF
 jbIymMMq2QqFb7eltyS0DEfnAcr6xXq2qqWV+BdiUwnQgAiz
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-19 01:12 +0000, Igor Velkov wrote:

Shouldn't the subject say 'Fix hibernation'?

> The driver runs its suspend callback on every system sleep transition,
> including hibernation freeze and the quiesce step of the kernel that
> loads the image. The PCI core leaves the endpoints in D0 there, the
> link does not enter L2 after PME_Turn_Off, and hibernation aborts:
> 
>   rockchip-pcie f8000000.pcie: PCIe link enter L2 timeout!
>   rockchip-pcie f8000000.pcie: PM: failed to freeze noirq: error -110
> 

The driver should use pci_host_common_d3cold_possible() to check if D3Cold is
allowed for the hierarchy and then only broadcast PME_Turn_Off in
suspend_noirq(). This will avoid the freeze failure.

> Keep the link up across freeze and thaw. On restore, power the port
> down and bring it up as on resume, because the kernel that loaded the
> image may have left it in any state. The port may already be down if
> poweroff_noirq ran, so track that state.
> 
> Signed-off-by: Igor Velkov <iav@iav.lv>

Fixes tag?

> ---
> Tested on v7.4-rc3 with this patch, ROCK Pi 4A with a WD SN770 NVMe:
> 5 of 5 hibernation cycles restored, the NVMe readable after each.
> ---
>  drivers/pci/controller/pcie-rockchip-host.c | 33 +++++++++++++++++++++++++++--
>  drivers/pci/controller/pcie-rockchip.h      |  1 +
>  2 files changed, 32 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pci/controller/pcie-rockchip-host.c b/drivers/pci/controller/pcie-rockchip-host.c
> index 1e1556e436b8..df4b9b3ec031 100644
> --- a/drivers/pci/controller/pcie-rockchip-host.c
> +++ b/drivers/pci/controller/pcie-rockchip-host.c

[...]

> +/*
> + * Freeze leaves the endpoints in D0 and the link does not reach L2 then,
> + * so keep the link up across freeze and thaw; restore re-inits the port.
> + */

This can be dropped.

>  static const struct dev_pm_ops rockchip_pcie_pm_ops = {
> -	NOIRQ_SYSTEM_SLEEP_PM_OPS(rockchip_pcie_suspend_noirq,
> -				  rockchip_pcie_resume_noirq)
> +	.suspend_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.resume_noirq = pm_sleep_ptr(rockchip_pcie_resume_noirq),
> +	.poweroff_noirq = pm_sleep_ptr(rockchip_pcie_suspend_noirq),
> +	.restore_noirq = pm_sleep_ptr(rockchip_pcie_restore_noirq),

With the above mentioned check, you can keep NOIRQ_SYSTEM_SLEEP_PM_OPS() and
just override .restore_noirq().

- Mani


