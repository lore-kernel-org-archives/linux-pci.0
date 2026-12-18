Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797557485;
	b=c3Rbd6rwhsUhBk4JkHbJzQWamEQY7z9BXeqSPwREyZJ2HAHDnSloIXC/bto5lPr9eO3l
	 HOaNgBAeiPMmWgz2gREtPjlFJl4CkNP3NnIrxMbvkSNPxykiGbhcvLZpWS2zetfrw2A6L
	 QG34bDyhJKb7CaGBpB7XQmOr2m/w3lAeOwzNYZyqTfLUoiR8aTiz2EYyy3M793DbpA7A5
	 In7wQJH+dK7RySFDfGtpTcwB7yyD4WKaiothQQW7w9ZgJpcIzqDNeAfB/j/nKqnd2OR46
	 +sNPKZmTKR6z57EKXWExK1voYMkFz/h1zae+EY4DbB/7T1Z8cOScijSbvnityOKtivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797557485;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YO7bINKHuMaFjdZB+Xy0D8HR3u+wRvt9TQLo6xFKbB8=;
	b=yq2QvjXkSppyCGgqRaqm+6DCqAU/C//Y4GzrFl/YrbiEiSHae7t+xTYtnOmlui3S6T6s
	 5yX962DYvsbJcE4ltfA5hRtlY/3ElXguPQ1PxYsyTLSE9l3WMxIOY/po9deDzMECr1nO3
	 eEvENtjRHK2xRRZdGJ7pYMZSGlQggM2AA5ggdG5cEdcVtkqutiXzw9S4PQ9WT/XfrTJE7
	 /ee/zTEgCUrdBs64mo1p/R5+TeJpCiTQrqh8M4GWib3qgP3M6fjLa+oCXPOy/k9+R77vy
	 sqR8lb8KSZsIF08fuE3BhA9HryRR/JXnj1GT6IUen82e5+H0bkDNwi52tvN2Qs94Kbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avGdyGIc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 872DA606A31D;
	Fri, 18 Dec 2026 01:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avGdyGIc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17121F000DB;
	Fri, 18 Dec 2026 01:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797557485;
	bh=YO7bINKHuMaFjdZB+Xy0D8HR3u+wRvt9TQLo6xFKbB8=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=avGdyGIcgpXS8sFmTm2RYmStff1ko8N6GmgiK4bHZ4FOiuX6sFzbTNfadzeSd/VNm
	 krxQHI/Js48K/KfIy8E/tjajEo1aWOxFel3NBLT4nEqSJ9Rxpn+c3ucfjHa8v2mXkk
	 Z6ZpCRrSQIegaD7GJRf28MXXRWyKMv8wJpAec+DHI0BNHaxlIRD4NIp1aVG9LXe703
	 TgN/8lPs2HA6+GTUCES9mg9kAbb0yhe1zx8XDU0tbqpXSQK0pBQB39HBfIo0wfi2Jc
	 ZECfpfGfWeU1tB6DAF7qtSUjty2xN3WNRWxc0bDyxHsvNYtC3ZV+7rih+XdsSr8R76
	 ubQ25DP9LQSyw==
Date: Thu, 17 Dec 2026 19:31:23 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
Message-ID: <20261218013123.GA2854262@bhelgaas>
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
In-Reply-To: <f8d06873-0144-41ab-a283-831c936a2157@oss.qualcomm.com>

On Thu, Dec 17, 2026 at 10:40:43AM +0530, Krishna Chaitanya Chundru wrote:
> On 12/17/2026 4:51 AM, Bjorn Helgaas wrote:
> > On Thu, Nov 26, 2026 at 11:14:34AM +0530, Krishna Chaitanya Chundru wrote:
> >> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
> >> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
> >> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
> >> invokes on the resume path in addition to the initial host init.
> >>
> >> On resume, the PCI core has not yet restored the downstream devices
> >> saved config space, so the config accesses performed by the walk fail.
> >> With a PCIe switch in the topology this is easily hit, producing errors
> >> such as:
> > "The PCI core hasn't done config writes yet, so our config accesses
> > fail."  This doesn't make sense to me.  Are there particular writes
> > done by the PCI core that make a difference?  Can you clarify?  Is
> > this really a timing issue, e.g., the accesses done by this walk
> > happen before the devices are ready?
>
> As part of system suspend pci core will save the config space and
> when device goes to d3cold and comes back to D0, all its config
> space contents will be reset,  so in case of switch when we want to
> access particular endpoint config space, the DSP's, & USP's config
> space should be updated with subordinate bus number etc, with out
> that config request will not reach the endpoint. Since in this case
> restoring of config space is not yet done, we are seeing this issue.

OK, that makes sense.  Also, I don't think it's legal for
dw_pcie_resume_noirq() to touch any PCI devices *below* the DWC
controller because they may not have been powered up yet.  I think the
PCI core is responsible for powering them up, observing any required
delays after power transitions, and restoring their config space.

> In case of direct attach, this bus numbers logic might not any
> impact since it always TYPE0 request and it will be terminated at
> the endpoint itself no routing is required there.

Even for directly attached devices where there's no switch, I think
it's illegal to touch the PCI device because pcie-qcom.c doesn't 
take care of power transition delays.  If dw_pcie_resume_noirq()
writes to config space, pci_pm_resume_noirq() is going to come along
later and overwrite that when it restores config space.

> - Krishna Chaitanya.
> > Why does having a switch in the topology make a difference?
> >
> >> pcieport 0000:02:01.0: Unable to change power state from D3hot to D0, device inaccessible
> >> ath12k_wifi7_pci 0000:03:00.0: Unable to change power state from D3hot to D0, device inaccessible
> >> pcieport 0000:02:02.0: Unable to change power state from D3hot to D0, device inaccessible
> >> pci 0000:05:00.0: Unable to change power state from unknown to D0, device inaccessible
> >>
> >> The walk is also redundant on resume: the ASPM link state is restored by
> >> the PCI core as part of the config space save/restore. Skip the walk when
> >> the controller is resuming, which is the case while pci->suspended is
> >> still set at post_init() time.
> >>
> >> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> >> ---
> >>  drivers/pci/controller/dwc/pcie-qcom.c | 3 +++
> >>  1 file changed, 3 insertions(+)
> >>
> >> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
> >> index a6a0e3ecd921..bd1ffbf5c21a 100644
> >> --- a/drivers/pci/controller/dwc/pcie-qcom.c
> >> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
> >> @@ -1174,6 +1174,9 @@ static void qcom_pcie_host_post_init_2_7_0(struct qcom_pcie *pcie)
> >>  {
> >>  	struct dw_pcie_rp *pp = &pcie->pci->pp;
> >>  
> >> +	if (pcie->pci->suspended)
> >> +		return;
> >> +
> >>  	pci_walk_bus(pp->bridge->bus, qcom_pcie_enable_aspm, NULL);
> >>  }
> >>  
> >>
> >> ---
> >> base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
> >> change-id: 20261126-qcom-aspm-resume-881010149a0a
> >>
> >> Best regards,
> >> --  
> >> Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> >>
> 
