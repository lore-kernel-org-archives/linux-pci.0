Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762917;
	b=SZ+tOEcrP8wLwVYzBvS9k11YtpC/dzpzYUKkeyEMe0Ljpi3Mx+9MaK+kzFzVzQlWwN1W
	 k+p6rqsltQA8pLcgjw8dixmNmRImAMCxiRdGTYVD45kj0YTNqU0aEKEE3/DqvainK8Rba
	 gr0OduQATgnofnMTxRw8EQ2sbXuUybn2YFD8IxfDt9eVZXcfI+uZKqpXHhXBs/i1KVsZU
	 pXQ2XQKSqmGn+61SdA1L1JYDF5T9T3LdGtVCrUfTwazeWSJJjGpZcKpL1Mq+EmJvCX5rj
	 gFsudzgTu/iFn0g1K0edunAeWWHZ0xhSGS8MH3+zGqgLDFAILQudmGoEF5ejeHVn8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s+HxwcMLjUIIdmrtQy93K1k0pQGeWAfi9amfeiTxjw4=;
	b=djhwCN10IHxWquWxtGsvRkLqBF4//REC+t7s+uXjpItabqYXNyQgGGhZsrROPiWnsvpz
	 PglJHjuVMsrVCyUHoYZ3X7obWn/nYhPj4JrTtWrlapNwEmuQIeTuHTy3go/ccRGT7VdP8
	 vy9y6zU/rzuES3uZIrXmhPUbpgCR8cK8i1vqqsWAW7HYZSYTobTMayrDf6s7ircrznwXR
	 ysJAi2jwW8i5LJkAiJRxOiqlmnbqOO3zUGlvTUYaNOceMXsSFEaD5QLKs2mTCVYp3sbhC
	 Iwid+bu7b0Qb7jXrehEYzf/RcjeJtE2MQrImYuKREFYr6HrNxNvklLhVgqbrCzjIqeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeEpQ7NM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDDD606A31F
	for <linux-pci@vger.kernel.org>; Fri,  1 Jan 2027 00:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EeEpQ7NM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E88A1F000CA;
	Fri,  1 Jan 2027 00:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762917;
	bh=s+HxwcMLjUIIdmrtQy93K1k0pQGeWAfi9amfeiTxjw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EeEpQ7NMgzpDDuvZOfYvFmXOxANqSirePfl57gQpk5BOoSPNbs1mkDtdIutsiMXeZ
	 CFnWGzTgEqNxe6ttyXmFZODtcslGHjAO7bG4/Xl5lSNlmygnfbR56l2JpJ3uslL2Dt
	 UCSP2TpzNsl94ISm2MUVYHh4m6ugsvUHsDN/R0RXo5Irv78zXc2k0UmhrLC/mndKGz
	 ///ejAQyJ9CRxxUkFFxveeWn/I9gO2ZyFbO244XuiCUImwbNpUF12Bwjkz87MVePY+
	 +kvXvEgAygYn36QtjPW08yVc7uFX8xrlTUNjjrBxqrHZlKhH6heFT9jOQBFQbET9gn
	 ggJgw2vkeGWzQ==
Message-ID: <sashiko-outbox-294363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] PCI/ASPM: Update saved state of all functions
 when configuration changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-pci@vger.kernel.org
In-Reply-To: <20270101001008.28142-4-rosenp@gmail.com>
References: <20270101001008.28142-1-rosenp@gmail.com>
 <20270101001008.28142-4-rosenp@gmail.com>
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
Date: Fri, 01 Jan 2027 00:21:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PCI/ASPM: data race and stale LNKCTL overwrite with
  pci_restore_pcie_state()
--

commit dba53c65493464e96816e5d62ea6b26e03c55ef9
Author: Rosen Penev <rosenp@gmail.com>

PCI/ASPM: Update saved state of all functions when configuration changes

This commit updates the saved PCIe Link Control state for every downstream
function in pcie_config_aspm_link() instead of only function 0, and moves t=
he
saved-state updates next to each pcie_config_aspm_dev() call.

> diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
> index b9186f0cb9dae..3a4ee6016fdae 100644
> --- a/drivers/pci/pcie/aspm.c
> +++ b/drivers/pci/pcie/aspm.c
> @@ -1128,16 +1128,16 @@ static void pcie_config_aspm_link(struct pcie_lin=
k_state *link, u32 state)
>  	if (link->aspm_capable & PCIE_LINK_STATE_L1SS)
>  		pcie_config_aspm_l1ss(link, state);
> =20
> +	/* Also update latest ASPM configuration in saved context */
>  	pcie_config_aspm_dev(parent, upstream);
> -	list_for_each_entry(child, &linkbus->devices, bus_list)
> +	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
> +	list_for_each_entry(child, &linkbus->devices, bus_list) {
>  		pcie_config_aspm_dev(child, dwstream);
> +		pci_update_aspm_saved_state(child, PCI_EXP_LNKCTL_ASPMC,
> +					    dwstream);
> +	}
> =20
>  	link->aspm_enabled =3D state;
> -
> -	/* Update latest ASPM configuration in saved context */
> -	pci_update_aspm_saved_state(link->downstream, PCI_EXP_LNKCTL_ASPMC,
> -				    dwstream);
> -	pci_update_aspm_saved_state(parent, PCI_EXP_LNKCTL_ASPMC, upstream);
>  }

[Severity: Medium]
Can the split locking between pcie_config_aspm_dev() and
pci_update_aspm_saved_state() race with pci_restore_pcie_state() and leave
PCI_EXP_LNKCTL stale on a child function?

pcie_config_aspm_dev() releases dev->pcie_cap_lock after writing hardware
PCI_EXP_LNKCTL, before pci_update_aspm_saved_state() re-acquires it to upda=
te
cap[1].  Unlike pci_save_pcie_state(), pci_restore_pcie_state() reads cap[1]
and writes PCI_EXP_LNKCTL without dev->pcie_cap_lock:

CPU0                                  CPU1
pcie_config_aspm_link()               pci_pm_runtime_resume()
  pcie_config_aspm_dev(child, ...)      ...
    lock(&child->pcie_cap_lock)         pci_restore_pcie_state(child)
    write PCI_EXP_LNKCTL (new)
    unlock(&child->pcie_cap_lock)
                                          read cap[1] (stale) <-- data race
                                          write PCI_EXP_LNKCTL (old)
  pci_update_aspm_saved_state(child)
    lock(&child->pcie_cap_lock)
    cap[1] =3D new
    unlock(&child->pcie_cap_lock)
  link->aspm_enabled =3D state

This creates a data race on cap[1] and leaves hardware PCI_EXP_LNKCTL with
the old ASPM bits while link->aspm_enabled has the new state.  Later
pcie_config_aspm_link() calls return early when link->aspm_enabled matches,
leaving the function out of sync until another policy change or reset.

Holding dev->pcie_cap_lock across both the hardware write and the cap[1]
update, and taking it around the PCI_EXP_LNKCTL restore in
pci_restore_pcie_state(), would prevent both the data race and the stale
overwrite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101001008.2814=
2-1-rosenp@gmail.com?part=3D3
