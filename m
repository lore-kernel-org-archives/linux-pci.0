Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862677;
	b=RdyDlPOsuv8c5g2dUfVROiwtATCc5PZrKpynWPwpwiE14yY0dVCa9UcbUJdxRcCtBdf7
	 DrMGV7iDWcu3rk/s50TLP/eSOAGO5XYxJFeAVc4J3WXo6ks3x+iF8gOegepEYjJweSXjD
	 B/3WwmAWD1Vq09/yLA+WxTGEY/d0GEVQEezkRSZeQExEHBM/op+hwmEfUWrDexlP8iL7w
	 S1lbJiFxmwnaXczh0gwBnJwnWGMHqkuw5XbXskPVH2gLSUx0xEEDrX5i8yoPewc3iSHHq
	 yZX+mvTKaJQzlriNqNfOr6M6l7pK964qwvoIgJMfzNleT07S+NKXxrAN6p53KOKC0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862677;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=L2CEfNIFOVOrh4X9Wq85lyOHPOQefDXVCvD07QGvwOU=;
	b=W+kXurqVrbZDdNUKhQwtbEboeXoT2gkaZnezVcVObAqd9KW7meKtGMnIbY4Z46/tQrcx
	 MDha8+dc+fBkXf6Eg78K/QzTj8UQCs/87HNojzhAASEZU7g1EuvuSAyyyfTbkMLyM4nrM
	 88p06Aw60jUqcFM0LIndX6pMKzruZtVB1DMvSjfoerfQXss18XcNNx84298eoLxjNtKhe
	 AAff/8GO+T/QDAjFlC0W3E/EiR2nfGbSkHWpFMljRM0/RmVMWvVqvr6+Hijih6bDwaooV
	 17DMWKme6UA1DtzBckIJeQo7tJPiEtIvvaSeS6KK5ZeE3IuR63qtj8EoxpZgq35xVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpgGknNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A10606A335;
	Mon, 21 Dec 2026 14:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZpgGknNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70E81F000DA;
	Mon, 21 Dec 2026 14:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862676;
	bh=L2CEfNIFOVOrh4X9Wq85lyOHPOQefDXVCvD07QGvwOU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZpgGknNwJk5mhwo4ELIHmvyAtTwQy6ClMolE4BuudapETYRaZRhCpuvAJG2Qls8WG
	 mlxfs6dGUWIE9hCBNGwL/1p/fxZNsTLQhHsjPb1TYxNzUJYUA6CmgWVm2vMSE9wpCN
	 w+eJMgfjZ2uau9k7Solvl4PBpx1pOtkEKH1r1OzH5667l+HDxOQPMPsuvLVZedloEK
	 VZb67OJU12HKspW8ZZ/UbhOykh4CWru73gjXSwemOjiV5ZiscSsQ/W/SVP2aI14m3U
	 UTAwG3LysFe1BY2hhs3ycVHINozlMyThjA2hLVuYfsnGUi8l3TdNjE+Xh3FugGREv3
	 PJBQYvx+7XL1w==
Date: Mon, 21 Dec 2026 19:47:49 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: jingoohan1@gmail.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	bhelgaas@google.com, robh@kernel.org, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound
 iATU
Message-ID: <ayk0bObjAZKmP6rB@debian>
References: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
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
In-Reply-To: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>

On Thu, Dec 17, 2026 at 11:24:53AM -0500, Jiang Tianyou wrote:
> dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
> soon as (val & ATU_ENABLE) is non-zero.
> 
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true.
> dw_pcie_prog_outbound_atu() then returns 0 immediately, and callers
> proceed with downstream accesses through an unconfigured ATU.
> 
> Detect an all-ones readback and fail with -EIO instead of reporting
> success.
> 
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c
> b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..fb2ded6 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -587,6 +587,10 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  	 */
>  	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
>  		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {

I'm wondering on which platform you observed this issue and tested the fix.
AFAIK, almost all DWC integrated ARM platforms do not report all 1's if the DBI
region is inaccessible, instead, they will throw all sorts of aborts which will
cause the SoC to hang.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
