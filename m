Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691960;
	b=k5FtCKXG5vvWry87Qj+cLpxrDbr+tEX/TaxJsV7k6Ai2SR3m7NlgzKkZaKnyTtETdURU
	 Zwx7rVknrTtHX5/HJvLK4A7O/ERfNOX8hdOS+GAWIb64nk49mTi3tyr3egIcF1Bc5j7q1
	 kjLubiVcwJXgKaJ8oI/3Nw+z8RcU7my1Qx3Uw4SJRZ8FGN0m5efvdwWEI9DNlid0XVRBN
	 5NIsxq+ljfO1KzAbrgHqEgOVoiO70dKPwqpj2FLHrCrezU2ZX5YfcSRx7P4Reo7AMl1rH
	 owYpK5iumKtj69hIVz9ui1Gjk3oXByOp6PqEYmEGDpmE1epwkB1RkOpUG7c9MjaXfpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6wgnSlKKMiHaH1rIbJ5IL+/Iq/5P8t5BIm1942/fsRI=;
	b=VzRob77aXlefZQzH5wsJdRCLmCdPRSZEUpLaZ5BN0a2JfceoFi1Ydclr9uqP+gy3FVzv
	 Rn/mhYSxEXAKqeiQADmk6OG6KY1sdQToZCxujGDFkSEqzBc5wdXvIvU+7y9xm+toYaJ28
	 +30qY+/aFh6nQKfI53mHcgwVgrK8HvyS6HxZzuFaHgtlCBmhlVN3bPuq32JJbywaDcN8d
	 S4I2hAlbiAt1cCN50LLPjBN+g4rGXfVDDk0RfuHaoHSq+XRCy5mMsgnB+mv+nYYwBmxJ6
	 2vnkyQyOqXwUKMs/5YbTSqYQ25a+EehCgoK7C0iEMEtZbV5laaKyr+zsH6zD9qOHxLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h6/bUTcw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D443606A31D;
	Tue,  8 Dec 2026 01:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6/bUTcw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892BF1F00A04;
	Tue,  8 Dec 2026 01:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691959;
	bh=6wgnSlKKMiHaH1rIbJ5IL+/Iq/5P8t5BIm1942/fsRI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=h6/bUTcw0DTyBv9t9Qn+A4L/sTAIbWEsGVkps4TEM3XYZTZPHWHvcNR8JU3cIf2pr
	 aXIR+0/MvKRGxc5tVDLikzrwQhB35uwvE+dWFzg2Agktg08LLFM+xmlFBmX7R0lDhp
	 gF5SAxDMWuSW8HnJR/Pf9yjbrrEbVmmToEm7C78jBkix4ek97zSlEptC+9/QCiTeEc
	 UBjCcKwjfM0lYK7+KzutIkya4DQ7N7VT1SP8MNsQt4+3rs19AxUezvTrryQJPRtm/D
	 y0pg1iouZNONWSSvx31TGLV8XUGb2oWjmXAdgnuU5Joiarovzzr1xagvxY+TcIjuAp
	 y+7sjjMfM0JVQ==
Date: Mon, 7 Dec 2026 19:05:58 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: xianhutan@asrmicro.com
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	lukas@wunner.de, "Rafael J. Wysocki" <rafael@kernel.org>
Subject: Re: [PATCH v3] PCI/PM: Reject invalid PMCSR when checking PME status
Message-ID: <20261208010558.GA1530394@bhelgaas>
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
In-Reply-To: <20261207064358.1565299-1-xianhutan@asrmicro.com>

On Mon, Dec 07, 2026 at 02:43:58PM +0800, xianhutan@asrmicro.com wrote:
> From: Xianhu Tan <xianhutan@asrmicro.com>
> 
> pci_check_pme_status() reads the PMCSR and checks the PME_STATUS
> bit without validating the value read from the device.
> 
> If the device or its upstream bridge is inaccessible, a
> configuration read may return all ones. Since bit 15 of 0xffff
> is set, the PCI core incorrectly interprets the value as an
> asserted PME_STATUS bit and reports a spurious PME event.
> 
> This can cause an unnecessary runtime resume of a suspended
> device.
> 
> The issue occurs in pci_pme_list_scan(), which scans devices
> on the PME list and calls pci_check_pme_status() to check
> their PME status.
> 
> Use PCI_POSSIBLE_ERROR() to reject an invalid PMCSR value
> before checking PME_STATUS.
> 
> This also prevents writing the invalid PMCSR value back to
> the device when clearing the PME status.
> 
> Tested on:
> - ARM32 platform with PCIe endpoint.
> 
> Test cases:
> - PMCSR read returns 0xffff: no false PME event is reported.
> - Normal PME status handling remains unchanged.
> 
> Signed-off-by: Xianhu Tan <xianhutan@asrmicro.com>

Applied to pci/pm for v7.5, thank you!

I trimmed the commit log a bit because a simple patch should have a
simple description when possible.

> ---
> v3: Drop the platform-specific D3hot/L1 description from the commit
>     log, which was misleading (Bjorn Helgaas).
> v2: Use PCI_POSSIBLE_ERROR() instead of open-coding the 0xffff check,
>     and drop the return value check of pci_read_config_word(), since the
>     PCI core already sets PCI_ERROR_RESPONSE on failed config reads.
>     (Lukas Wunner)
> 
>  drivers/pci/pci.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
> index 7c6f2aba8144..29ef31411dc8 100644
> --- a/drivers/pci/pci.c
> +++ b/drivers/pci/pci.c
> @@ -2331,6 +2331,9 @@ bool pci_check_pme_status(struct pci_dev *dev)
>  
>  	pmcsr_pos = dev->pm_cap + PCI_PM_CTRL;
>  	pci_read_config_word(dev, pmcsr_pos, &pmcsr);
> +	if (PCI_POSSIBLE_ERROR(pmcsr))
> +		return false;
> +
>  	if (!(pmcsr & PCI_PM_CTRL_PME_STATUS))
>  		return false;
>  
> -- 
> 2.34.1
