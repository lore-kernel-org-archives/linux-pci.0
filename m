Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463314;
	b=qjVF0HLgSGsK/mmSkLAfVc6jqAMWA5EZPgqTtr5w0MzC7N/oRcT8tuN7rLOgLuo9O059
	 J8pK/zL5yc9LMqXlHC96+40eonlghUPQzf71psF0p0NYo2k9duo74y8IhcGGhTH4HBgdv
	 +egHw/mn3/gj1P40oOmbSli279PqiFGtGDl/q8FvC5Gl48wbevluhZ9dDkR6F6r1HOSJu
	 y47orxvDktpqsxi3NXLQ1u4YRSG9dw6Rw77/2FtDgS4Q1qgeFFAN1Q0KLsKx0KIXoUHTU
	 Pok/5WoxxQoYEVAJI0vpCRAR8oS306X9YFM/AkSUEqYi1J3jLCFxWl1yH7twbNgXH0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463314;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gDbWjAca51+MGQY7VqhixvcAy9Jkr49WiVOi2INkhTI=;
	b=nPkwQdU/7Togvs8m2vu+dpW+9EKVLR47Sj8vZZBARShX7LA5HGNS4Q4aoPIybPQSynyi
	 mpqVPURoAZqGK3NGEp++NmZaLpAxmosGe6JQbtAgfnYuIvSQhUVwS6dSFw1KunA2iZpMb
	 UXH963I185sekxZnwVqAGIC9/UMsg2enVuVI6d7iqXLQc259vytbiwg0Xp2fTTo3uHg8a
	 Xh3HsmicU/IekaCoo4SAK/kCL5WjGycp1xQVy7rbavoW3XhlCkGHMmasmFMXG6/GWPTEG
	 4BJo9bWvgY+BtkEQtfsV/epM+hN5J2HOeBLFfwN7oxK+qJ73L63vmU7QjBCdg6W8iOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBhfABvZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C669A606A31D;
	Wed, 16 Dec 2026 23:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jBhfABvZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245731F00936;
	Wed, 16 Dec 2026 23:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463314;
	bh=gDbWjAca51+MGQY7VqhixvcAy9Jkr49WiVOi2INkhTI=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=jBhfABvZ9dazE66aKh7MpkBkfWXy0kcbWAIcqsS7sVhrCuLT/XX0E+VBbKhmJKufH
	 5sML5SZS7gScOs0zlpejunAV/6/K8vP00PrBZh19wMZpWU8pTKz/oIK63In6OXo+Qz
	 GdNo2/Gno3cSXoYInq9IGsRlJkRUD4gz2nop7ghNg/A0rTTshtZvxlRpEYIMz7lsjA
	 g2aAIi/j4ZhhaRC7c34LM5oNkhN9QGrxoMMSFBdGNqSzE76zwo9doudwyk168DV/v2
	 mNzHOW1Rxf01dwGTIDN/JgLsxJD2vhcQ0mVy2vRVum78krdcvRmu1LdGuNVkWrjPDZ
	 tS4f2lDskMqiQ==
Date: Wed, 16 Dec 2026 17:21:53 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
Message-ID: <20261216232153.GA2723569@bhelgaas>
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
In-Reply-To: <20261126-qcom-aspm-resume-v1-1-a34625656e92@oss.qualcomm.com>

On Thu, Nov 26, 2026 at 11:14:34AM +0530, Krishna Chaitanya Chundru wrote:
> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
> invokes on the resume path in addition to the initial host init.
> 
> On resume, the PCI core has not yet restored the downstream devices
> saved config space, so the config accesses performed by the walk fail.
> With a PCIe switch in the topology this is easily hit, producing errors
> such as:

"The PCI core hasn't done config writes yet, so our config accesses
fail."  This doesn't make sense to me.  Are there particular writes
done by the PCI core that make a difference?  Can you clarify?  Is
this really a timing issue, e.g., the accesses done by this walk
happen before the devices are ready?

Why does having a switch in the topology make a difference?

> pcieport 0000:02:01.0: Unable to change power state from D3hot to D0, device inaccessible
> ath12k_wifi7_pci 0000:03:00.0: Unable to change power state from D3hot to D0, device inaccessible
> pcieport 0000:02:02.0: Unable to change power state from D3hot to D0, device inaccessible
> pci 0000:05:00.0: Unable to change power state from unknown to D0, device inaccessible
> 
> The walk is also redundant on resume: the ASPM link state is restored by
> the PCI core as part of the config space save/restore. Skip the walk when
> the controller is resuming, which is the case while pci->suspended is
> still set at post_init() time.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/pci/controller/dwc/pcie-qcom.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> index a6a0e3ecd921..bd1ffbf5c21a 100644
> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> @@ -1174,6 +1174,9 @@ static void qcom_pcie_host_post_init_2_7_0(struct qcom_pcie *pcie)
>  {
>  	struct dw_pcie_rp *pp = &pcie->pci->pp;
>  
> +	if (pcie->pci->suspended)
> +		return;
> +
>  	pci_walk_bus(pp->bridge->bus, qcom_pcie_enable_aspm, NULL);
>  }
>  
> 
> ---
> base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
> change-id: 20261126-qcom-aspm-resume-881010149a0a
> 
> Best regards,
> --  
> Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> 
