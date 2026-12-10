Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861957;
	b=WHJg5lIldYllKP+Sv5Q+mXvQxG4UX/V+qFa0VN8ClYRxGjrVe9cUjlsKIk0C/CJJB6/U
	 oEzBxYhYQRjBgorysNVfATgeEvB30AdfQg1S2CHFUvRY7qi3qZQwV2EcdRKIy9n0GPLr9
	 Y1rzYJXTlITWGtsQ667UO0EPZSflr/2oWr/HjYiecD0Ijy6pP/G9V4MyEgkjV2+a5GGVV
	 BtPxGOipOcX3tmTap7poE5B+7kXHX6KsZ/H9HvTgfZVnjM5oP676if5eS9yOrhJwr7lqB
	 o8oqRa5mqUcZ3svDsVwff9cupncw8GyVxl4uD4qfDXfTOtqFcwPGNmq56sCJ4txSp5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861957;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1IodY3AWD50xnbHMTJyZD3FuASd7YwM+hJo7f8IEYKw=;
	b=EW7rzz7trsBjp9WYYWoMHSOTHUnU7tHAS8m2aLBvBYrXoLlKG0HqzweKgRUg7UrFXMJC
	 IfnNr0+6u51U7wkSO0zUNm7TZQFioqRxuJlJ5tK/Ta70v05rbVpCp/RfnY2jsjnNvopoi
	 byyh1KE+m/ono7q1GhiWy2AnzzpLzk+C6B3eezdEFusOVUYAPz4dXCUCCd8GbyCw+Nkcz
	 FYyaDOsPSdBZYVpilAMlocaYlbsZ9aEDgziy1tUiXirXhiJPHYPbea3EYZbydO6ml2Ahq
	 pYspugamOX3B4LzDAihbmecb7j5Pm7GemFUsbTxMLC7LPLobTorSNBIXZufkkqyKnAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO5tVudU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E82B606A31A;
	Thu, 10 Dec 2026 00:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CO5tVudU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4DE61F0092B;
	Thu, 10 Dec 2026 00:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861956;
	bh=1IodY3AWD50xnbHMTJyZD3FuASd7YwM+hJo7f8IEYKw=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=CO5tVudU9e5RY5UAafmNKilEVIerErFzjLErh3y4GnypTNHHJuzV/3AEmuTmn3Tah
	 Y3HFGmFPXMNIjtbmfswsGnKstpS7QS8l5nGWadkwz8OlDvMqHgniNhN23+gtDEh9bO
	 MDjmPUQBjcM6iRQWXNyzcoi1TSWqYyrkHFk7k3MESJd5TGAqJ3q29LAbtQnnIxyq6Q
	 RcOo9q0RMO/H6ZtEN7sZuz27hSKY45fjkeLHQniXtMz15lA+Tpc2dZNgGqc79OGh8/
	 R96BJ+h8oPt2VNb0n+KIhKawnroe91ap3njgmN4xJTc5u/mbWTEaCiLSdmDvSgLdM3
	 00ITHjlBz/bfg==
Date: Wed, 9 Dec 2026 18:19:15 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: =?utf-8?B?RnLDqWTDqXJpYyBNYWjDqQ==?= <frederic.mahe@cirad.fr>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Alex Elder <elder@riscstar.com>,
	Encrow Thorne <encrow.thorne@linux.spacemit.com>,
	Aurelien Jarno <aurelien@aurel32.net>, linux-pci@vger.kernel.org,
	spacemit@lists.linux.dev, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, Jingoo Han <jingoohan1@gmail.com>
Subject: Re: [PATCH] PCI: spacemit-k1: Request the Gen2 speed change once the
 link is up
Message-ID: <20261210001915.GA1695643@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261117085508.83388-1-frederic.mahe@cirad.fr>

[+cc Jingoo, another DWC core maintainer]

On Tue, Nov 17, 2026 at 09:55:06AM +0100, Frédéric Mahé wrote:
> On a Banana Pi BPI-F3, an NVMe SSD in the M.2 slot (pcie1) always comes
> up at 2.5 GT/s, although the root port and the drive both support
> 5 GT/s. The Directed Speed Change that dw_pcie_setup_rc() requests
> before the LTSSM is enabled has no effect on K1. Setting Retrain Link
> in the root port's Link Control from userspace brings the link to
> 5 GT/s, so the link itself is fine.
> 
> Once the link is up, request the speed change again, wait for the
> controller to clear SPEED_CHANGE (as pci-imx6 does), then briefly for
> Link Status to report the new speed. A port with nothing behind it is
> skipped after 100 ms.
> 
> With an SK hynix BC511, the link now trains at 5 GT/s x2 and fio
> sequential read goes from 397 to 575-640 MB/s. Data verified with fio
> crc32c. The empty pcie2 port behaves as before.
> 
> This change was developed with the help of Claude (Anthropic); I
> reviewed and tested it on hardware.
> 
> Signed-off-by: Frédéric Mahé <frederic.mahe@cirad.fr>
> ---
> The K1 PCIe cover letter says all ports run at 5 GT/s, so maybe this
> depends on the drive or the firmware; on this board the link always came
> up at 2.5 GT/s before this patch. Tested on top of v7.4-rc1 with "PCI:
> spacemit: Ignore PERST# input in RC mode on K1" (applies cleanly without
> it too).
> 
>  drivers/pci/controller/dwc/pcie-spacemit-k1.c | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-spacemit-k1.c b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> index 92a71ea90..4acc14efa 100644
> --- a/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> +++ b/drivers/pci/controller/dwc/pcie-spacemit-k1.c
> @@ -11,6 +11,7 @@
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/gfp.h>
> +#include <linux/iopoll.h>
>  #include <linux/mfd/syscon.h>
>  #include <linux/of.h>
>  #include <linux/phy/phy.h>
> @@ -209,6 +210,51 @@ static bool k1_pcie_link_up(struct dw_pcie *pci)
>  	return (val & RDLH_LINK_UP) && (val & SMLH_LINK_UP);
>  }
>  
> +/*
> + * The Directed Speed Change requested by dw_pcie_setup_rc() before the
> + * link is started does not take effect on K1, and the link stays at
> + * 2.5 GT/s.  Request it again once the link is up.
> + */
> +static void k1_pcie_speed_change(struct dw_pcie *pci)
> +{
> +	u8 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
> +	bool up;
> +	u16 sta;
> +	u32 val;
> +	int ret;
> +
> +	if (pci->max_link_speed < 2)
> +		return;
> +
> +	/* Nothing to do if there is no device behind the port */
> +	ret = read_poll_timeout(k1_pcie_link_up, up, up, 1000,
> +				100 * USEC_PER_MSEC, false, pci);
> +	if (ret)
> +		return;
> +
> +	val = dw_pcie_readl_dbi(pci, LINK_WIDTH_SPEED_CTRL);
> +	dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val & ~SPEED_CHANGE);
> +	dw_pcie_writel_dbi(pci, LINK_WIDTH_SPEED_CTRL, val | SPEED_CHANGE);

fu740_pcie_start_link(), imx_pcie_start_link(), and
rcar_gen4_pcie_start_link() have similar code.

It seems sort of weird that the DWC core does this in
dw_pcie_setup_rc(), which happens before dw_pcie_start_link().
I don't have any DWC internal knowledge, but I could believe that
whatever SPEED_CHANGE does, maybe it doesn't work before the link is
up.

> +	/* The controller clears SPEED_CHANGE when the speed change is done */
> +	ret = read_poll_timeout(dw_pcie_readl_dbi, val, !(val & SPEED_CHANGE),
> +				1000, 100 * USEC_PER_MSEC, false,
> +				pci, LINK_WIDTH_SPEED_CTRL);
> +	if (ret) {
> +		dev_warn(pci->dev, "link speed change timed out\n");
> +		return;
> +	}
> +
> +	/*
> +	 * LnkSta lags behind SPEED_CHANGE; wait a little for the new speed
> +	 * (stays at 2.5 GT/s if the device is Gen1 only).
> +	 */
> +	read_poll_timeout(dw_pcie_readw_dbi, sta,
> +			  FIELD_GET(PCI_EXP_LNKSTA_CLS, sta) > 1,
> +			  1000, 20 * USEC_PER_MSEC, false,
> +			  pci, offset + PCI_EXP_LNKSTA);
> +}
> +
>  static int k1_pcie_start_link(struct dw_pcie *pci)
>  {
>  	struct k1_pcie *k1 = to_k1_pcie(pci);
> @@ -226,6 +272,8 @@ static int k1_pcie_start_link(struct dw_pcie *pci)
>  	val |= PCIE_INTERRUPT_EN;
>  	writel_relaxed(val, k1->link + K1_PHY_AHB_IRQ_EN);
>  
> +	k1_pcie_speed_change(pci);
> +
>  	return 0;
>  }
>  
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3
> 
