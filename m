Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266941;
	b=hjPp/YClffk8bZJKlML0CW0ScLVtsODTMRIAwuGZjGN0g3R/d4fFTBNiP2MRjiiOS1Au
	 70D5+U3Pf5ZalXHd8Ip1dXiRkA7JqmtpsiLCV8lAGBYblrzavEdUgEQfHUviQREqZQLzS
	 5IQ2lkG+yXYMsFypZP59qOVdPqvSIz7T1JHqJQCAOwyLu5NHUvOkU5WEP0jAhXXiIFAVf
	 yBcnc43LXLbeF+V6zZG/9T+Id+aV34Lt1OF/F7Ezs5zj+kHu9X9VdHSuOk1q1aOTipTAK
	 Q1nmnuKeP/FNTDSPF/gy+h4D1/PwEDcaAbrCV47UKK/SfmN/DX3Mw1M7cyuUo3gBRRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266941;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DNppjrHMAx+fOXQn1nh65vVQjMpn2xg9fTvGQH/Bryk=;
	b=bUFu6gygLHm1ErHs1TtAc9DRjRRXcL+xGH53Skj6uTTcca6I2U92+x5vt0BHOGEiqekB
	 3O12jXVOD13dSSDDZjmV/RWnQkWIHSsIDHRGSB3FVNmFNh3OqPkd4PNTQxESLCBhmgp7X
	 tMubw3MJZu7ANls1QJwxUiUjauTbqiTXdArwx0vlEuXBfwTdCNaC49lc/XWoSrAt53OtS
	 2sbcgN6HOUbOT8/yVCmROoigJNL7nTiPKh0wQ2EFZKR/ypmI+D6FAueSg8+2tp49canSu
	 +hQkvE+x/MIN1hMSFLOQXXCRSJaj9O5zgUcEbHhlzvU+A0hbBMfkcAE6qPgETDKkpDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0veJsD+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0AB606A682
	for <linux-pci@vger.kernel.org>; Mon, 14 Dec 2026 16:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0veJsD+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353D61F00936;
	Mon, 14 Dec 2026 16:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266941;
	bh=DNppjrHMAx+fOXQn1nh65vVQjMpn2xg9fTvGQH/Bryk=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=Y0veJsD+4ar9/SIult9+wyXaUyEUD13Mj1ACQE5esrj5dJvz7tfdQlGLEw/uIdm2M
	 7RTTDyhCrhExwabUH1xAFj7bkPVPtxbwgSwv537wt3rAFBgLxml1QPFgKb+KK9hGVv
	 Rlthi7czhTIHUDN8WCiL2PowFEK/bBF3xt0BnI3cmKe+eG4ce6Hz+IO/DKyPFK4MRb
	 ejLGI3PbMMlodAqSYO1Jmd2FHz8PmpVK/OpTlFyg9dtZzm1+1aMX13qKGk+4HAxcMC
	 xCjyzkYTrWWA7GMb2msD/FWNr0P7x1o9YzTE5d8iLvkZ/51RSoYRmEcKLKZe7pXXcE
	 x1sU26ls94B8w==
Date: Mon, 14 Dec 2026 10:49:00 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Ja Mozart <zhangtao.ma@rock-chips.com>
Cc: Jingoo Han <jingoohan1@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] PCI: dwc: Fix uninitialized pre_pos in
 dw_pcie_remove_ext_capability()
Message-ID: <20261214164900.GA2461217@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214025212.1113825-1-zhangtao.ma@rock-chips.com>

On Mon, Dec 14, 2026 at 10:52:12AM +0800, Ja Mozart wrote:
> PCI_FIND_NEXT_EXT_CAP() stores the preceding capability position through a
> u16 pointer:
> 
> 	*(u16 *)prev_ptr = __prev_pos;
> 
> but dw_pcie_remove_ext_capability() declares pre_pos as int.  Only the low
> 16 bits get initialized, the upper 16 bits keep whatever was on the stack,
> and that garbage is later used as a DBI register offset:
> 
> 	pre_header = dw_pcie_readl_dbi(pci, pre_pos);
> 
> which can read from an unmapped address and crash:
> 
>   Unable to handle kernel paging request at virtual address ffff80009bd10148
>   ...
>   dw_pcie_read
>   dw_pcie_remove_ext_capability
>   rockchip_pcie_ep_init
>   dw_pcie_ep_init_registers
> 
> Declare pre_pos (and cap_pos) as u16 so the whole variable is initialized
> by the macro, as already done in dw_pcie_remove_capability() for the
> standard capability path.
> 
> Fixes: 0183562f1e82 ("PCI: dwc: Add new APIs to remove standard and extended Capability")
> Signed-off-by: Ja Mozart <zhangtao.ma@rock-chips.com>

Applied to pci/for-linus for v7.4, thank you!

> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 44f8125b9251..6099e29cadc0 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
>  
>  void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
>  {
> -	int cap_pos, next_pos, pre_pos;
> +	u16 cap_pos, pre_pos;
> +	int next_pos;
>  	u32 pre_header, header;
>  
>  	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
> -- 
> 2.34.1
> 
